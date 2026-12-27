import 'dart:convert';
import '../../../core/network/api_client.dart';
import '../../../core/storage/secure_storage_service.dart';

class ClinicSettingsData {
  final String currency;
  final String lowStockThreshold;
  final bool notifyOnLowStock;
  final bool notifyOnMedicationDue;
  final bool notifyOnCarePlanDue;
  final int medicationReminderLeadMinutes;
  final List<String> medicationReminderTimes;

  const ClinicSettingsData({
    this.currency = 'USD',
    required this.lowStockThreshold,
    this.notifyOnLowStock = true,
    this.notifyOnMedicationDue = true,
    this.notifyOnCarePlanDue = true,
    this.medicationReminderLeadMinutes = 5,
    this.medicationReminderTimes = const ['08:00', '18:00'],
  });

  factory ClinicSettingsData.fromJson(Map<String, dynamic> json) {
    final rawCurrency = json['currency']?.toString().trim();
    final rawThreshold = json['low_stock_threshold'] ??
        json['default_low_stock_threshold'] ??
        '5.0000';
    final rawTimes = json['medication_reminder_times'];
    final times = rawTimes is List
        ? rawTimes.map((e) => e.toString()).where((e) => e.isNotEmpty).toList()
        : const ['08:00', '18:00'];

    return ClinicSettingsData(
      currency: (rawCurrency != null && rawCurrency.isNotEmpty) ? rawCurrency : 'USD',
      lowStockThreshold: rawThreshold.toString(),
      notifyOnLowStock: json['notify_on_low_stock'] as bool? ?? true,
      notifyOnMedicationDue: json['notify_on_medication_due'] as bool? ?? true,
      notifyOnCarePlanDue: json['notify_on_care_plan_due'] as bool? ?? true,
      medicationReminderLeadMinutes:
          int.tryParse(json['medication_reminder_lead_minutes']?.toString() ?? '') ?? 5,
      medicationReminderTimes: times,
    );
  }
}

abstract class IClinicSettingsRepository {
  Future<ClinicSettingsData> getSettings();
  Future<ClinicSettingsData> updateLowStockThreshold(String threshold);
  Future<ClinicSettingsData> updateMedicationReminderSettings({
    required bool notifyOnMedicationDue,
    required int leadMinutes,
    required List<String> reminderTimes,
  });
  Future<ClinicSettingsData> updateCarePlanReminderSettings({
    required bool notifyOnCarePlanDue,
  });
}

class ClinicSettingsRepository implements IClinicSettingsRepository {
  static const String kCachedCurrencyKey = 'clinic_currency';
  static const String kCachedThresholdKey = 'clinic_low_stock_threshold';
  static const String kCachedMedNotifyKey = 'clinic_notify_on_medication_due';
  static const String kCachedCarePlanNotifyKey = 'clinic_notify_on_care_plan_due';
  static const String kCachedMedLeadKey = 'clinic_medication_reminder_lead_minutes';
  static const String kCachedMedTimesKey = 'clinic_medication_reminder_times';

  final ApiClient _apiClient;
  final ISecureStorageService _storageService;

  ClinicSettingsRepository({
    required ApiClient apiClient,
    required ISecureStorageService storageService,
  })  : _apiClient = apiClient,
        _storageService = storageService;

  static Future<void> cacheFromJson(
    ISecureStorageService storage,
    Map<String, dynamic> json,
  ) async {
    final parsed = ClinicSettingsData.fromJson(json);
    await storage.write(kCachedCurrencyKey, parsed.currency);
    await storage.write(kCachedThresholdKey, parsed.lowStockThreshold);
    await storage.write(kCachedMedNotifyKey, parsed.notifyOnMedicationDue.toString());
    await storage.write(kCachedCarePlanNotifyKey, parsed.notifyOnCarePlanDue.toString());
    await storage.write(kCachedMedLeadKey, parsed.medicationReminderLeadMinutes.toString());
    await storage.write(kCachedMedTimesKey, jsonEncode(parsed.medicationReminderTimes));
  }

  Future<ClinicSettingsData> _readCached() async {
    final cachedCurrency = await _storageService.read(kCachedCurrencyKey);
    final cachedThreshold = await _storageService.read(kCachedThresholdKey);
    final cachedNotify = await _storageService.read(kCachedMedNotifyKey);
    final cachedCarePlanNotify = await _storageService.read(kCachedCarePlanNotifyKey);
    final cachedLead = await _storageService.read(kCachedMedLeadKey);
    final cachedTimesRaw = await _storageService.read(kCachedMedTimesKey);

    List<String> times = const ['08:00', '18:00'];
    if (cachedTimesRaw != null && cachedTimesRaw.isNotEmpty) {
      try {
        final decoded = jsonDecode(cachedTimesRaw);
        if (decoded is List) {
          times = decoded.map((e) => e.toString()).toList();
        }
      } catch (_) {}
    }

    return ClinicSettingsData(
      currency:
          (cachedCurrency != null && cachedCurrency.isNotEmpty) ? cachedCurrency : 'USD',
      lowStockThreshold:
          (cachedThreshold != null && cachedThreshold.isNotEmpty) ? cachedThreshold : '5.0000',
      notifyOnMedicationDue: cachedNotify == null ? true : cachedNotify == 'true',
      notifyOnCarePlanDue:
          cachedCarePlanNotify == null ? true : cachedCarePlanNotify == 'true',
      medicationReminderLeadMinutes: int.tryParse(cachedLead ?? '') ?? 5,
      medicationReminderTimes: times,
    );
  }

  @override
  Future<ClinicSettingsData> getSettings() async {
    try {
      final response = await _apiClient.get<Map<String, dynamic>>('/clinic/settings');
      final rawData = response.data?['data'];
      if (rawData is Map) {
        final map = Map<String, dynamic>.from(rawData);
        await cacheFromJson(_storageService, map);
        return ClinicSettingsData.fromJson(map);
      }
    } catch (_) {
      // Fallback to cached setting when offline
    }

    return _readCached();
  }

  @override
  Future<ClinicSettingsData> updateLowStockThreshold(String threshold) async {
    final response = await _apiClient.patch<Map<String, dynamic>>(
      '/clinic/settings',
      data: {'low_stock_threshold': threshold},
    );

    final rawData = response.data?['data'];
    if (rawData is Map) {
      final map = Map<String, dynamic>.from(rawData);
      await cacheFromJson(_storageService, map);
      return ClinicSettingsData.fromJson(map);
    }

    await _storageService.write(kCachedThresholdKey, threshold);
    return (await _readCached());
  }

  @override
  Future<ClinicSettingsData> updateMedicationReminderSettings({
    required bool notifyOnMedicationDue,
    required int leadMinutes,
    required List<String> reminderTimes,
  }) async {
    final response = await _apiClient.patch<Map<String, dynamic>>(
      '/clinic/settings',
      data: {
        'notify_on_medication_due': notifyOnMedicationDue,
        'medication_reminder_lead_minutes': leadMinutes,
        'medication_reminder_times': reminderTimes,
      },
    );

    final rawData = response.data?['data'];
    if (rawData is Map) {
      final map = Map<String, dynamic>.from(rawData);
      await cacheFromJson(_storageService, map);
      return ClinicSettingsData.fromJson(map);
    }

    await _storageService.write(kCachedMedNotifyKey, notifyOnMedicationDue.toString());
    await _storageService.write(kCachedMedLeadKey, leadMinutes.toString());
    await _storageService.write(kCachedMedTimesKey, jsonEncode(reminderTimes));
    return _readCached();
  }

  @override
  Future<ClinicSettingsData> updateCarePlanReminderSettings({
    required bool notifyOnCarePlanDue,
  }) async {
    final response = await _apiClient.patch<Map<String, dynamic>>(
      '/clinic/settings',
      data: {
        'notify_on_care_plan_due': notifyOnCarePlanDue,
      },
    );

    final rawData = response.data?['data'];
    if (rawData is Map) {
      final map = Map<String, dynamic>.from(rawData);
      await cacheFromJson(_storageService, map);
      return ClinicSettingsData.fromJson(map);
    }

    await _storageService.write(
      kCachedCarePlanNotifyKey,
      notifyOnCarePlanDue.toString(),
    );
    return _readCached();
  }
}
