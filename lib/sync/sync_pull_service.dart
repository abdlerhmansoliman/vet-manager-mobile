import 'dart:convert';
import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../core/storage/secure_storage_service.dart';
import '../database/app_database.dart';
import '../features/notifications/data/services/medication_reminder_service.dart';
import '../features/notifications/data/services/care_plan_reminder_service.dart';
import '../features/settings/data/clinic_settings_repository.dart';
import 'conflict_resolver.dart';

/// Result summary of an inbound delta pull operation.
class SyncPullResult {
  final DateTime serverTimestamp;
  final int totalDeltasApplied;
  final bool isSuccess;
  final String? errorMessage;

  const SyncPullResult({
    required this.serverTimestamp,
    required this.totalDeltasApplied,
    required this.isSuccess,
    this.errorMessage,
  });
}

/// Service that queries the backend sync endpoint and ingests delta updates into Drift.
class SyncPullService {
  final ApiClient apiClient;
  final AppDatabase db;
  final ConflictResolver conflictResolver;
  final ISecureStorageService storageService;
  final MedicationReminderService? medicationReminderService;
  final CarePlanReminderService? carePlanReminderService;

  SyncPullService({
    required this.apiClient,
    required this.db,
    required this.conflictResolver,
    required this.storageService,
    this.medicationReminderService,
    this.carePlanReminderService,
  });

  /// Storage key template for tracking last pulled timestamp per tenant.
  static String cursorStorageKey(String tenantId) => 'sync_pull_cursor_$tenantId';

  /// Pulls delta updates from `GET /api/v1/sync/pull` and applies them locally.
  Future<SyncPullResult> pull({required String tenantId}) async {
    try {
      final cursorKey = cursorStorageKey(tenantId);
      final lastPulledAt = await storageService.read(cursorKey);

      // Only use incremental cursor if local database already contains patients
      final existingPatients = await (db.select(db.patientsTable)..limit(1)).get();
      String? currentSince =
          (existingPatients.isNotEmpty && lastPulledAt != null && lastPulledAt.isNotEmpty)
              ? lastPulledAt
              : null;

      DateTime serverTimestamp = DateTime.now().toUtc();
      int count = 0;
      bool hasMore = true;
      int pages = 0;
      const maxPages = 50;

      while (hasMore && pages < maxPages) {
        pages++;
        final queryParams = <String, dynamic>{
          'tenant_id': tenantId,
        };
        if (currentSince != null && currentSince.isNotEmpty) {
          queryParams['since'] = currentSince;
        }

        final response = await apiClient.dio.get<Map<String, dynamic>>(
          '/sync/pull',
          queryParameters: queryParams,
        );

        final data = response.data ?? {};
        final serverTimestampStr = data['timestamp']?.toString();
        serverTimestamp =
            DateTime.tryParse(serverTimestampStr ?? '') ?? DateTime.now().toUtc();
        final rawDeltas = data['deltas'];
        final deltas = rawDeltas is Map
            ? Map<String, dynamic>.from(rawDeltas)
            : <String, dynamic>{};

        for (final list in deltas.values) {
          if (list is List) count += list.length;
        }

        // Apply deltas through the conflict resolver
        await conflictResolver.applyServerDeltas(
          tenantId: tenantId,
          deltas: deltas,
        );

        final rawSettings = data['clinic_settings'];
        if (rawSettings is Map) {
          await ClinicSettingsRepository.cacheFromJson(
            storageService,
            Map<String, dynamic>.from(rawSettings),
          );
        }

        hasMore = data['has_more'] == true;
        final nextSince = data['next_since']?.toString();
        if (hasMore && nextSince != null && nextSince.isNotEmpty && nextSince != currentSince) {
          currentSince = nextSince;
        } else {
          hasMore = false;
        }
      }

      // Advance the local synchronization cursor
      await storageService.write(cursorKey, serverTimestamp.toUtc().toIso8601String());

      // Reconcile offline local medication dose reminders after pulling latest schedules & settings
      if (medicationReminderService != null) {
        try {
          final enabledStr =
              await storageService.read(ClinicSettingsRepository.kCachedMedNotifyKey);
          final leadStr =
              await storageService.read(ClinicSettingsRepository.kCachedMedLeadKey);
          final localeCode = (await storageService.read('app_locale')) ?? 'en';
          await medicationReminderService!.reconcilePendingDoses(
            db: db,
            tenantId: tenantId,
            leadMinutes: int.tryParse(leadStr ?? '') ?? 5,
            enabled: enabledStr == null ? true : enabledStr == 'true',
            localeCode: localeCode,
          );
        } catch (_) {
          // Local notification scheduling errors must never fail sync pull
        }
      }

      if (carePlanReminderService != null) {
        try {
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
          final localeCode = (await storageService.read('app_locale')) ?? 'en';
          await carePlanReminderService!.reconcileCarePlanReminders(
            db: db,
            tenantId: tenantId,
            reminderTimes: times,
            enabled: careEnabledStr == null ? true : careEnabledStr == 'true',
            localeCode: localeCode,
          );
        } catch (_) {
          // Local notification scheduling errors must never fail sync pull
        }
      }

      return SyncPullResult(
        serverTimestamp: serverTimestamp,
        totalDeltasApplied: count,
        isSuccess: true,
      );
    } on DioException catch (e) {
      return SyncPullResult(
        serverTimestamp: DateTime.now().toUtc(),
        totalDeltasApplied: 0,
        isSuccess: false,
        errorMessage: e.message ?? 'Network error pulling sync deltas',
      );
    } catch (e) {
      return SyncPullResult(
        serverTimestamp: DateTime.now().toUtc(),
        totalDeltasApplied: 0,
        isSuccess: false,
        errorMessage: e.toString(),
      );
    }
  }
}
