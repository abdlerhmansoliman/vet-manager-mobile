import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;
import '../../../../database/app_database.dart';

/// Platform abstraction for scheduling & cancelling local notifications (testable without native channels).
abstract class ILocalNotificationDriver {
  Future<void> initialize({
    void Function(String? payload)? onNotificationTap,
  });

  Future<void> scheduleAt({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
    String? payload,
  });

  Future<void> cancel(int id);
}

/// Production driver backed by [FlutterLocalNotificationsPlugin] & [tz].
class FlutterLocalNotificationDriver implements ILocalNotificationDriver {
  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  FlutterLocalNotificationDriver([FlutterLocalNotificationsPlugin? plugin])
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  @override
  Future<void> initialize({
    void Function(String? payload)? onNotificationTap,
  }) async {
    if (_initialized) return;

    try {
      tz_data.initializeTimeZones();
    } catch (_) {}

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
      macOS: darwinSettings,
    );

    try {
      await _plugin.initialize(
        settings,
        onDidReceiveNotificationResponse: (details) {
          onNotificationTap?.call(details.payload);
        },
      );

      final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await androidPlugin?.requestNotificationsPermission();

      _initialized = true;
    } catch (_) {
      // Safely ignore in headless/unit test environments without native platform channels
    }
  }

  @override
  Future<void> scheduleAt({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
    String? payload,
  }) async {
    await initialize();
    if (!_initialized) return;

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'vetmanager_unsigned_visits',
        'Unsigned Visit Reminders',
        channelDescription: 'Reminds clinicians when a visit remains unsigned after 24 hours.',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    final tzDate = tz.TZDateTime.from(scheduledAt.toUtc(), tz.UTC);

    try {
      await _plugin.zonedSchedule(
        id,
        title,
        body,
        tzDate,
        details,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: payload,
      );
    } catch (_) {
      // Ignore if platform rejects scheduling
    }
  }

  @override
  Future<void> cancel(int id) async {
    try {
      await _plugin.cancel(id);
    } catch (_) {}
  }
}

/// Offline 24-hour reminder orchestrator for unsigned clinical visits stored in Drift.
class UnsignedVisitReminderService {
  final ILocalNotificationDriver _driver;

  UnsignedVisitReminderService({ILocalNotificationDriver? driver})
      : _driver = driver ?? FlutterLocalNotificationDriver();

  /// Deterministic positive 31-bit notification ID derived from [visitId].
  static int notificationIdForVisit(String visitId) {
    var hash = 0x811c9dc5;
    for (final codeUnit in visitId.codeUnits) {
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

  /// Schedule a local reminder 24 hours after [visitDate] (if future) or [createdAt].
  Future<void> scheduleForUnsignedVisit({
    required String visitId,
    required String caseId,
    required String visitTitle,
    required DateTime createdAt,
    DateTime? visitDate,
    String localeCode = 'en',
  }) async {
    final anchor = (visitDate != null && visitDate.isAfter(createdAt))
        ? visitDate
        : createdAt;
    final dueAt = anchor.toLocal().add(const Duration(hours: 24));
    if (!dueAt.isAfter(DateTime.now())) {
      return;
    }

    final isArabic = localeCode == 'ar';
    final title = isArabic
        ? 'تذكير: زيارة سريرية غير موقّعة'
        : 'Reminder: Unsigned Clinical Visit';
    final body = isArabic
        ? 'الزيارة "$visitTitle" ما زالت مفتوحة دون توقيع منذ ٢٤ ساعة.'
        : 'Visit "$visitTitle" has remained unsigned for 24 hours.';

    await _driver.scheduleAt(
      id: notificationIdForVisit(visitId),
      title: title,
      body: body,
      scheduledAt: dueAt,
      payload: jsonEncode({
        'type': 'unsigned_visit_reminder',
        'case_id': caseId,
        'visit_id': visitId,
      }),
    );
  }

  /// Cancel any pending reminder for [visitId] (called immediately when signed).
  Future<void> cancelForVisit(String visitId) {
    return _driver.cancel(notificationIdForVisit(visitId));
  }

  /// Scan local Drift visits for the current clinician and reconcile 24h reminders offline.
  Future<void> reconcileUnsignedVisits({
    required AppDatabase db,
    required String tenantId,
    required String userId,
    String localeCode = 'en',
  }) async {
    final visits = await (db.select(db.visitsTable)
          ..where(
            (v) =>
                v.tenantId.equals(tenantId) &
                v.veterinarianId.equals(userId) &
                v.deletedAt.isNull(),
          ))
        .get();

    for (final visit in visits) {
      if (visit.isSigned) {
        await cancelForVisit(visit.id);
      } else {
        await scheduleForUnsignedVisit(
          visitId: visit.id,
          caseId: visit.caseId,
          visitTitle: visit.title,
          createdAt: visit.createdAt,
          visitDate: visit.visitDate,
          localeCode: localeCode,
        );
      }
    }
  }
}
