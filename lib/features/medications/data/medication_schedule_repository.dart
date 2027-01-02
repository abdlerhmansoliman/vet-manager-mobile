import 'dart:async';
import 'dart:convert';
import '../../../core/storage/secure_storage_service.dart';
import '../../../database/app_database.dart';
import '../../../database/daos/medication_schedule_dao.dart';
import '../../../sync/sync_manager.dart';
import '../../notifications/data/services/medication_reminder_service.dart';
import '../../settings/data/clinic_settings_repository.dart';

abstract class IMedicationScheduleRepository {
  Stream<List<MedicationOrderWithDoses>> watchOrdersForCase(String caseId);
  Stream<List<MedicationOrderWithDoses>> watchAllClinicOrders();
  Future<List<MedicationOrderWithDoses>> getActiveOrdersForPatient(String patientId);
  Future<List<InventoryProductData>> getAvailableProducts();
  Future<MedicationOrderWithDoses> createCourse({
    required String caseId,
    required String patientId,
    required String productId,
    required String productName,
    required String baseUnit,
    required String doseAmountBaseUnits,
    required String frequency,
    required int durationDays,
    String? route,
    String? visitId,
    String? instructions,
    String localeCode = 'en',
  });
  Future<void> administerDose({
    required String doseId,
    String? visitId,
    String? clinicalNotes,
  });
  Future<void> skipDose({
    required String doseId,
    required String reason,
  });
  Future<void> discontinueOrder({
    required String orderId,
    required String reason,
  });
  Future<void> reconcileReminders({String? localeCode});
}

class MedicationScheduleRepositoryImpl implements IMedicationScheduleRepository {
  final MedicationScheduleDao dao;
  final ISecureStorageService storageService;
  final MedicationReminderService? reminderService;
  final SyncManager? syncManager;

  MedicationScheduleRepositoryImpl({
    required this.dao,
    required this.storageService,
    this.reminderService,
    this.syncManager,
  });

  Future<({String tenantId, String userId, String userName})> _readContext() async {
    var tenantId = (await storageService.getTenantId()) ?? (await storageService.read('tenant_id')) ?? '';
    var userId = (await storageService.read('user_id')) ?? '';
    var userName = (await storageService.read('user_name')) ?? '';

    final rawSession = await storageService.read('auth_session');
    if (rawSession != null && rawSession.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawSession);
        if (decoded is Map) {
          if (tenantId.isEmpty && decoded['tenant'] is Map && decoded['tenant']['id'] != null) {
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

    return (
      tenantId: tenantId,
      userId: userId,
      userName: userName.isNotEmpty ? userName : 'Doctor',
    );
  }

  @override
  Stream<List<MedicationOrderWithDoses>> watchOrdersForCase(String caseId) async* {
    final ctx = await _readContext();
    if (ctx.tenantId.isEmpty) {
      yield const [];
      return;
    }
    yield* dao.watchOrdersForCase(tenantId: ctx.tenantId, caseId: caseId);
  }

  @override
  Stream<List<MedicationOrderWithDoses>> watchAllClinicOrders() async* {
    final ctx = await _readContext();
    if (ctx.tenantId.isEmpty) {
      yield const [];
      return;
    }
    yield* dao.watchAllClinicOrders(tenantId: ctx.tenantId);
  }

  @override
  Future<List<MedicationOrderWithDoses>> getActiveOrdersForPatient(String patientId) async {
    final ctx = await _readContext();
    if (ctx.tenantId.isEmpty) return const [];
    return dao.getActiveOrdersForPatient(tenantId: ctx.tenantId, patientId: patientId);
  }

  @override
  Future<List<InventoryProductData>> getAvailableProducts() async {
    final ctx = await _readContext();
    if (ctx.tenantId.isEmpty) return const [];
    return dao.getAvailableProducts(tenantId: ctx.tenantId);
  }

  @override
  Future<MedicationOrderWithDoses> createCourse({
    required String caseId,
    required String patientId,
    required String productId,
    required String productName,
    required String baseUnit,
    required String doseAmountBaseUnits,
    required String frequency,
    required int durationDays,
    String? route,
    String? visitId,
    String? instructions,
    String localeCode = 'en',
  }) async {
    final ctx = await _readContext();
    final bundle = await dao.createCourseOffline(
      tenantId: ctx.tenantId,
      caseId: caseId,
      patientId: patientId,
      productId: productId,
      productName: productName,
      baseUnit: baseUnit,
      userId: ctx.userId,
      userName: ctx.userName,
      doseAmountBaseUnits: doseAmountBaseUnits,
      frequency: frequency,
      durationDays: durationDays,
      route: route,
      visitId: visitId,
      instructions: instructions,
    );

    if (reminderService != null) {
      final enabledStr =
          await storageService.read(ClinicSettingsRepository.kCachedMedNotifyKey);
      final leadStr =
          await storageService.read(ClinicSettingsRepository.kCachedMedLeadKey);
      final enabled = enabledStr == null ? true : enabledStr == 'true';
      final leadMinutes = int.tryParse(leadStr ?? '') ?? 5;

      if (enabled) {
        for (final dose in bundle.doses.where((d) => d.status == 'pending')) {
          await reminderService!.scheduleForPendingDose(
            scheduledDoseId: dose.id,
            caseId: caseId,
            patientName: bundle.patientName ?? 'Patient',
            productName: productName,
            doseLabel: '$doseAmountBaseUnits $baseUnit'.trim(),
            scheduledAt: dose.scheduledAt,
            leadMinutes: leadMinutes,
            localeCode: localeCode,
          );
        }
      }
    }

    if (syncManager != null) {
      unawaited(syncManager!.syncNow());
    }
    return bundle;
  }

  @override
  Future<void> administerDose({
    required String doseId,
    String? visitId,
    String? clinicalNotes,
  }) async {
    final ctx = await _readContext();
    await dao.administerDoseOffline(
      tenantId: ctx.tenantId,
      doseId: doseId,
      userId: ctx.userId,
      userName: ctx.userName,
      visitId: visitId,
      clinicalNotes: clinicalNotes,
    );
    await reminderService?.cancelForDose(doseId);
    if (syncManager != null) {
      unawaited(syncManager!.syncNow());
    }
  }

  @override
  Future<void> skipDose({
    required String doseId,
    required String reason,
  }) async {
    final ctx = await _readContext();
    await dao.skipDoseOffline(
      tenantId: ctx.tenantId,
      doseId: doseId,
      userId: ctx.userId,
      userName: ctx.userName,
      reason: reason,
    );
    await reminderService?.cancelForDose(doseId);
    if (syncManager != null) {
      unawaited(syncManager!.syncNow());
    }
  }

  @override
  Future<void> discontinueOrder({
    required String orderId,
    required String reason,
  }) async {
    final ctx = await _readContext();
    final cancelledDoseIds = await dao.discontinueOrderOffline(
      tenantId: ctx.tenantId,
      orderId: orderId,
      userId: ctx.userId,
      reason: reason,
    );
    for (final doseId in cancelledDoseIds) {
      await reminderService?.cancelForDose(doseId);
    }
    if (syncManager != null) {
      unawaited(syncManager!.syncNow());
    }
  }

  @override
  Future<void> reconcileReminders({String? localeCode}) async {
    if (reminderService == null) return;
    final ctx = await _readContext();
    if (ctx.tenantId.isEmpty) return;

    final enabledStr =
        await storageService.read(ClinicSettingsRepository.kCachedMedNotifyKey);
    final leadStr =
        await storageService.read(ClinicSettingsRepository.kCachedMedLeadKey);
    final storedLocale = localeCode ?? (await storageService.read('app_locale')) ?? 'en';

    await reminderService!.reconcilePendingDoses(
      db: dao.attachedDatabase,
      tenantId: ctx.tenantId,
      leadMinutes: int.tryParse(leadStr ?? '') ?? 5,
      enabled: enabledStr == null ? true : enabledStr == 'true',
      localeCode: storedLocale,
    );
  }
}
