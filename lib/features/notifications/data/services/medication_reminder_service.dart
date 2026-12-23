import 'dart:convert';
import 'package:drift/drift.dart';
import '../../../../database/app_database.dart';
import 'unsigned_visit_reminder_service.dart';

/// Offline local notification scheduler for upcoming scheduled medication doses.
class MedicationReminderService {
  final ILocalNotificationDriver _driver;

  MedicationReminderService({ILocalNotificationDriver? driver})
      : _driver = driver ?? FlutterLocalNotificationDriver();

  /// Deterministic positive 31-bit notification ID derived from [scheduledDoseId].
  static int notificationIdForDose(String scheduledDoseId) {
    final key = 'med_dose:$scheduledDoseId';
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

  /// Schedule a local reminder [leadMinutes] before [scheduledAt] if still in the future.
  Future<void> scheduleForPendingDose({
    required String scheduledDoseId,
    required String caseId,
    required String patientName,
    required String productName,
    required String doseLabel,
    required DateTime scheduledAt,
    int leadMinutes = 5,
    String localeCode = 'en',
  }) async {
    final remindAt = scheduledAt.toLocal().subtract(Duration(minutes: leadMinutes));
    if (!remindAt.isAfter(DateTime.now())) {
      return;
    }

    final isArabic = localeCode == 'ar';
    final title = isArabic
        ? 'تنبيه موعد جرعة دواء'
        : 'Medication Dose Due Soon';
    final body = isArabic
        ? 'موعد جرعة $productName ($doseLabel) للمريض $patientName بعد $leadMinutes دقائق.'
        : '$productName ($doseLabel) for $patientName is due in $leadMinutes minutes.';

    await _driver.scheduleAt(
      id: notificationIdForDose(scheduledDoseId),
      title: title,
      body: body,
      scheduledAt: remindAt,
      payload: jsonEncode({
        'type': 'medication_dose_due',
        'case_id': caseId,
        'scheduled_dose_id': scheduledDoseId,
      }),
    );
  }

  Future<void> cancelForDose(String scheduledDoseId) {
    return _driver.cancel(notificationIdForDose(scheduledDoseId));
  }

  /// Reconcile local Drift scheduled doses so administered/skipped/cancelled doses are cancelled
  /// and future pending doses on active orders are scheduled offline.
  Future<void> reconcilePendingDoses({
    required AppDatabase db,
    required String tenantId,
    int leadMinutes = 5,
    bool enabled = true,
    String localeCode = 'en',
  }) async {
    final orders = await (db.select(db.medicationOrdersTable)
          ..where((o) => o.tenantId.equals(tenantId) & o.deletedAt.isNull()))
        .get();
    final ordersById = {for (final o in orders) o.id: o};

    final patients = await (db.select(db.patientsTable)
          ..where((p) => p.tenantId.equals(tenantId)))
        .get();
    final patientNames = {for (final p in patients) p.id: p.nameOrTag};

    final doses = await (db.select(db.scheduledDosesTable)
          ..where((d) => d.tenantId.equals(tenantId)))
        .get();

    for (final dose in doses) {
      final order = ordersById[dose.medicationOrderId];
      final isEligible = enabled &&
          dose.status == 'pending' &&
          order != null &&
          order.status == 'active';

      if (!isEligible) {
        await cancelForDose(dose.id);
        continue;
      }

      final productName = order.productName ?? 'Medication';
      final doseLabel = '${order.doseAmountBaseUnits} ${order.baseUnit ?? ''}'.trim();
      final patientName = patientNames[dose.patientId] ?? 'Patient';

      await scheduleForPendingDose(
        scheduledDoseId: dose.id,
        caseId: dose.caseId,
        patientName: patientName,
        productName: productName,
        doseLabel: doseLabel,
        scheduledAt: dose.scheduledAt,
        leadMinutes: leadMinutes,
        localeCode: localeCode,
      );
    }
  }
}
