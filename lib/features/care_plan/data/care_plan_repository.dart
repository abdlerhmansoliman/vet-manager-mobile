import 'dart:async';
import 'dart:convert';
import '../../../core/storage/secure_storage_service.dart';
import '../../../database/app_database.dart';
import '../../../database/daos/care_plan_dao.dart';
import '../../../sync/sync_manager.dart';
import '../../notifications/data/services/care_plan_reminder_service.dart';
import '../../settings/data/clinic_settings_repository.dart';

abstract class ICarePlanRepository {
  Stream<List<ClinicServiceData>> watchActiveServices();
  Future<List<ClinicServiceData>> getActiveServices();
  Stream<List<ClinicalCareTaskData>> watchTasksForCase(String caseId);
  Stream<ClinicalPlanDayBundle> watchDayPlan({
    required String dateStr,
    String scope = 'all',
  });
  Stream<List<WeeklyDayCount>> watchWeeklySummary({
    required String weekStartDateStr,
    String scope = 'all',
  });
  Future<List<ClinicalCareTaskData>> createTasks({
    required String caseId,
    required String patientId,
    required String title,
    String? clinicServiceId,
    String? assignedToUserId,
    String category = 'other',
    required String dueDate,
    String? dueTime,
    double? unitPrice,
    String recurrence = 'once',
    int occurrences = 1,
    String? notes,
  });
  Future<ClinicalCareTaskData> completeTask({
    required String taskId,
    double? unitPrice,
    String? completionNotes,
    String? linkedVisitId,
  });
  Future<ClinicalCareTaskData> rescheduleTask({
    required String taskId,
    required String dueDate,
    String? dueTime,
  });
  Future<ClinicalCareTaskData> skipTask({
    required String taskId,
    required String reason,
  });
  Future<int> cancelSeries(String recurrenceGroupId);
  Future<ClinicServiceData> createService({
    required String name,
    String? code,
    String category = 'other',
    double defaultPrice = 0.0,
    String? description,
  });
  Future<void> reconcileReminders({String? localeCode});
}

class CarePlanRepositoryImpl implements ICarePlanRepository {
  final CarePlanDao dao;
  final ISecureStorageService storageService;
  final CarePlanReminderService? reminderService;
  final SyncManager? syncManager;

  CarePlanRepositoryImpl({
    required this.dao,
    required this.storageService,
    this.reminderService,
    this.syncManager,
  });

  Future<({String tenantId, String userId, String userName})> _readContext() async {
    var tenantId = (await storageService.getTenantId()) ??
        (await storageService.read('tenant_id')) ??
        '';
    var userId = (await storageService.read('user_id')) ?? '';
    var userName = (await storageService.read('user_name')) ?? '';

    final rawSession = await storageService.read('auth_session');
    if (rawSession != null && rawSession.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawSession);
        if (decoded is Map) {
          if (tenantId.isEmpty &&
              decoded['tenant'] is Map &&
              decoded['tenant']['id'] != null) {
            tenantId = decoded['tenant']['id'].toString();
          }
          if (decoded['user'] is Map) {
            final userMap = decoded['user'] as Map;
            if (userId.isEmpty && userMap['id'] != null) {
              userId = userMap['id'].toString();
            }
            if (userName.isEmpty && userMap['name'] != null) {
              userName = userMap['name'].toString();
            }
          } else {
            if (userId.isEmpty && decoded['id'] != null) {
              userId = decoded['id'].toString();
            }
            if (userName.isEmpty && decoded['name'] != null) {
              userName = decoded['name'].toString();
            }
          }
        }
      } catch (_) {}
    }

    return (tenantId: tenantId, userId: userId, userName: userName);
  }

  @override
  Stream<List<ClinicServiceData>> watchActiveServices() {
    return Stream.fromFuture(_readContext()).asyncExpand(
      (ctx) => dao.watchActiveServices(ctx.tenantId),
    );
  }

  @override
  Future<List<ClinicServiceData>> getActiveServices() async {
    final ctx = await _readContext();
    return (await dao.getAllServices(ctx.tenantId))
        .where((s) => s.isActive)
        .toList();
  }

  @override
  Stream<List<ClinicalCareTaskData>> watchTasksForCase(String caseId) {
    return Stream.fromFuture(_readContext()).asyncExpand(
      (ctx) => dao.watchTasksForCase(ctx.tenantId, caseId),
    );
  }

  @override
  Stream<ClinicalPlanDayBundle> watchDayPlan({
    required String dateStr,
    String scope = 'all',
  }) {
    return Stream.fromFuture(_readContext()).asyncExpand(
      (ctx) => dao.watchDayPlan(
        tenantId: ctx.tenantId,
        dateStr: dateStr,
        scope: scope,
        currentUserId: ctx.userId,
      ),
    );
  }

  @override
  Stream<List<WeeklyDayCount>> watchWeeklySummary({
    required String weekStartDateStr,
    String scope = 'all',
  }) {
    return Stream.fromFuture(_readContext()).asyncExpand(
      (ctx) => dao.watchWeeklySummary(
        tenantId: ctx.tenantId,
        weekStartDateStr: weekStartDateStr,
        scope: scope,
        currentUserId: ctx.userId,
      ),
    );
  }

  @override
  Future<List<ClinicalCareTaskData>> createTasks({
    required String caseId,
    required String patientId,
    required String title,
    String? clinicServiceId,
    String? assignedToUserId,
    String category = 'other',
    required String dueDate,
    String? dueTime,
    double? unitPrice,
    String recurrence = 'once',
    int occurrences = 1,
    String? notes,
  }) async {
    final ctx = await _readContext();
    final created = await dao.createTasks(
      tenantId: ctx.tenantId,
      caseId: caseId,
      patientId: patientId,
      title: title,
      clinicServiceId: clinicServiceId,
      assignedToUserId: assignedToUserId ?? (ctx.userId.isNotEmpty ? ctx.userId : null),
      createdByUserId: ctx.userId.isNotEmpty ? ctx.userId : null,
      category: category,
      dueDate: dueDate,
      dueTime: dueTime,
      unitPrice: unitPrice,
      recurrence: recurrence,
      occurrences: occurrences,
      notes: notes,
    );

    await reconcileReminders();
    unawaited(syncManager?.syncNow(tenantId: ctx.tenantId) ?? Future<void>.value());
    return created;
  }

  @override
  Future<ClinicalCareTaskData> completeTask({
    required String taskId,
    double? unitPrice,
    String? completionNotes,
    String? linkedVisitId,
  }) async {
    final ctx = await _readContext();
    final updated = await dao.completeTask(
      tenantId: ctx.tenantId,
      taskId: taskId,
      userId: ctx.userId,
      unitPrice: unitPrice,
      completionNotes: completionNotes,
      linkedVisitId: linkedVisitId,
    );
    await reconcileReminders();
    unawaited(syncManager?.syncNow(tenantId: ctx.tenantId) ?? Future<void>.value());
    return updated;
  }

  @override
  Future<ClinicalCareTaskData> rescheduleTask({
    required String taskId,
    required String dueDate,
    String? dueTime,
  }) async {
    final ctx = await _readContext();
    final updated = await dao.rescheduleTask(
      tenantId: ctx.tenantId,
      taskId: taskId,
      dueDate: dueDate,
      dueTime: dueTime,
    );
    await reconcileReminders();
    unawaited(syncManager?.syncNow(tenantId: ctx.tenantId) ?? Future<void>.value());
    return updated;
  }

  @override
  Future<ClinicalCareTaskData> skipTask({
    required String taskId,
    required String reason,
  }) async {
    final ctx = await _readContext();
    final updated = await dao.skipTask(
      tenantId: ctx.tenantId,
      taskId: taskId,
      userId: ctx.userId,
      reason: reason,
    );
    await reconcileReminders();
    unawaited(syncManager?.syncNow(tenantId: ctx.tenantId) ?? Future<void>.value());
    return updated;
  }

  @override
  Future<int> cancelSeries(String recurrenceGroupId) async {
    final ctx = await _readContext();
    final count = await dao.cancelSeries(
      tenantId: ctx.tenantId,
      recurrenceGroupId: recurrenceGroupId,
    );
    await reconcileReminders();
    unawaited(syncManager?.syncNow(tenantId: ctx.tenantId) ?? Future<void>.value());
    return count;
  }

  @override
  Future<ClinicServiceData> createService({
    required String name,
    String? code,
    String category = 'other',
    double defaultPrice = 0.0,
    String? description,
  }) async {
    final ctx = await _readContext();
    final svc = await dao.createService(
      tenantId: ctx.tenantId,
      name: name,
      code: code,
      category: category,
      defaultPrice: defaultPrice,
      description: description,
    );
    unawaited(syncManager?.syncNow(tenantId: ctx.tenantId) ?? Future<void>.value());
    return svc;
  }

  @override
  Future<void> reconcileReminders({String? localeCode}) async {
    if (reminderService == null) return;
    final ctx = await _readContext();
    if (ctx.tenantId.isEmpty) return;

    final careEnabledStr = await storageService
        .read(ClinicSettingsRepository.kCachedCarePlanNotifyKey);
    final cachedTimesRaw =
        await storageService.read(ClinicSettingsRepository.kCachedMedTimesKey);
    List<String> times = const ['08:00', '18:00'];
    if (cachedTimesRaw != null && cachedTimesRaw.isNotEmpty) {
      try {
        final decoded = jsonDecode(cachedTimesRaw);
        if (decoded is List) {
          times = decoded.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
        }
      } catch (_) {}
    }

    final loc = localeCode ?? (await storageService.read('app_locale')) ?? 'en';
    await reminderService!.reconcileCarePlanReminders(
      db: dao.attachedDatabase,
      tenantId: ctx.tenantId,
      reminderTimes: times,
      enabled: careEnabledStr == null ? true : careEnabledStr == 'true',
      localeCode: loc,
    );
  }
}
