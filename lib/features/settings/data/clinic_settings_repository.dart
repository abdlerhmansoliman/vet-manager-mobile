import '../../../core/network/api_client.dart';
import '../../../core/storage/secure_storage_service.dart';

class ClinicSettingsData {
  final String lowStockThreshold;
  final bool notifyOnLowStock;

  const ClinicSettingsData({
    required this.lowStockThreshold,
    this.notifyOnLowStock = true,
  });

  factory ClinicSettingsData.fromJson(Map<String, dynamic> json) {
    final rawThreshold = json['low_stock_threshold'] ??
        json['default_low_stock_threshold'] ??
        '5.0000';
    return ClinicSettingsData(
      lowStockThreshold: rawThreshold.toString(),
      notifyOnLowStock: json['notify_on_low_stock'] as bool? ?? true,
    );
  }
}

abstract class IClinicSettingsRepository {
  Future<ClinicSettingsData> getSettings();
  Future<ClinicSettingsData> updateLowStockThreshold(String threshold);
}

class ClinicSettingsRepository implements IClinicSettingsRepository {
  static const String _kCachedThresholdKey = 'clinic_low_stock_threshold';

  final ApiClient _apiClient;
  final ISecureStorageService _storageService;

  ClinicSettingsRepository({
    required ApiClient apiClient,
    required ISecureStorageService storageService,
  })  : _apiClient = apiClient,
        _storageService = storageService;

  @override
  Future<ClinicSettingsData> getSettings() async {
    try {
      final response = await _apiClient.get<Map<String, dynamic>>('/clinic/settings');
      final rawData = response.data?['data'];
      if (rawData is Map) {
        final settings = ClinicSettingsData.fromJson(Map<String, dynamic>.from(rawData));
        await _storageService.write(_kCachedThresholdKey, settings.lowStockThreshold);
        return settings;
      }
    } catch (_) {
      // Fallback to cached setting when offline
    }

    final cached = await _storageService.read(_kCachedThresholdKey);
    return ClinicSettingsData(
      lowStockThreshold: (cached != null && cached.isNotEmpty) ? cached : '5.0000',
    );
  }

  @override
  Future<ClinicSettingsData> updateLowStockThreshold(String threshold) async {
    final response = await _apiClient.patch<Map<String, dynamic>>(
      '/clinic/settings',
      data: {'low_stock_threshold': threshold},
    );

    final rawData = response.data?['data'];
    if (rawData is Map) {
      final settings = ClinicSettingsData.fromJson(Map<String, dynamic>.from(rawData));
      await _storageService.write(_kCachedThresholdKey, settings.lowStockThreshold);
      return settings;
    }

    await _storageService.write(_kCachedThresholdKey, threshold);
    return ClinicSettingsData(lowStockThreshold: threshold);
  }
}
