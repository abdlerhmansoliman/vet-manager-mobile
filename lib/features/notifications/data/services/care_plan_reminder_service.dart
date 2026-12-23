import 'dart:convert';
import '../../../../database/app_database.dart';
import '../../../../database/daos/care_plan_dao.dart';
import 'unsigned_visit_reminder_service.dart';

/// Offline local notification scheduler for daily clinical care plan digests & timed tasks.
class CarePlanReminderService {
  final ILocalNotificationDriver _driver;

  CarePlanReminderService({ILocalNotificationDriver? driver})
      : _driver = driver ?? FlutterLocalNotificationDriver();

  static int notificationIdForSlot(String dateStr, String slotTime) {
    final key = 'care_plan_digest:$dateStr:$slotTime';
    return _fnv1a31(key);
  }

  static int notificationIdForTask(String taskId) {
    return _fnv1a31('care_plan_task:$taskId');
  }

  static int _fnv1a31(String key) {
    var hash = 0x811c9dc5;
    for (final codeUnit in key.codeUnits) {
      hash ^= codeUnit;
      hash = (hash * 0x01000193) & 0x7fffffff;
    }
    return hash == 0 ? 1 : hash;
  }

  Future<void> initialize({
    void Function(String? payload)? onNotificationTap,
  }) {
    return _driver.initialize(onNotificationTap: onNotificationTap);
  }

  Future<void> reconcileCarePlanReminders({
    required AppDatabase db,
    required String tenantId,
    required List<String> reminderTimes,
    bool enabled = true,
    String localeCode = 'en',
  }) async {
    final todayStr = CarePlanDao.formatDateYmd(DateTime.now());
    final tomorrowStr =
        CarePlanDao.formatDateYmd(DateTime.now().add(const Duration(days: 1)));

    if (!enabled) {
      for (final d in [todayStr, tomorrowStr]) {
        for (final slot in reminderTimes) {
          await _driver.cancel(notificationIdForSlot(d, slot));
        }
      }
      return;
    }

    final isArabic = localeCode == 'ar';

    for (final dateStr in [todayStr, tomorrowStr]) {
      final pendingTasks =
          await db.carePlanDao.getPendingTasksDueOnDate(tenantId, dateStr);
      if (pendingTasks.isEmpty) {
        for (final slot in reminderTimes) {
          await _driver.cancel(notificationIdForSlot(dateStr, slot));
        }
        continue;
      }

      final dateParts = dateStr.split('-');
      final y = int.parse(dateParts[0]);
      final m = int.parse(dateParts[1]);
      final d = int.parse(dateParts[2]);

      for (final slot in reminderTimes) {
        final parts = slot.split(':');
        if (parts.length != 2) continue;
        final hour = int.tryParse(parts[0]);
        final minute = int.tryParse(parts[1]);
        if (hour == null || minute == null) continue;

        final scheduledAt = DateTime(y, m, d, hour, minute);
        if (!scheduledAt.isAfter(DateTime.now())) {
          continue;
        }

        final count = pendingTasks.length;
        final title = isArabic
            ? 'خطة الرعاية السريرية ($dateStr)'
            : 'Clinical Care Plan ($dateStr)';
        final body = isArabic
            ? 'لديك $count مهام رعاية معلّقة مستحقة في خطة اليوم.'
            : 'You have $count pending clinical care tasks scheduled.';

        await _driver.scheduleAt(
          id: notificationIdForSlot(dateStr, slot),
          title: title,
          body: body,
          scheduledAt: scheduledAt,
          payload: jsonEncode({
            'type': 'clinical_plan_digest',
            'date': dateStr,
          }),
        );
      }

      // Also schedule individual reminders for tasks with an explicit dueTime
      for (final task in pendingTasks) {
        if (task.dueTime == null || !task.dueTime!.contains(':')) continue;
        final tParts = task.dueTime!.split(':');
        final h = int.tryParse(tParts[0]);
        final min = int.tryParse(tParts[1]);
        if (h == null || min == null) continue;
        final dueAt = DateTime(y, m, d, h, min);
        if (!dueAt.isAfter(DateTime.now())) continue;

        final title = isArabic
            ? 'موعد مهمة رعاية: ${task.title}'
            : 'Care Task Due: ${task.title}';
        final body = isArabic
            ? 'مهمة الرعاية مجدولة الآن (${task.dueTime}).'
            : 'Scheduled clinical care task is due at ${task.dueTime}.';

        await _driver.scheduleAt(
          id: notificationIdForTask(task.id),
          title: title,
          body: body,
          scheduledAt: dueAt,
          payload: jsonEncode({
            'type': 'clinical_plan_task',
            'case_id': task.caseId,
            'task_id': task.id,
            'date': dateStr,
          }),
        );
      }
    }
  }
}
