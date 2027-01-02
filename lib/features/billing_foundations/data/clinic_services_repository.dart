import '../../../core/network/api_client.dart';

enum ClinicServiceCategory {
  woundCare('wound_care'),
  clinicalCheck('clinical_check'),
  followUp('follow_up'),
  surgery('surgery'),
  sutureRemoval('suture_removal'),
  labSample('lab_sample'),
  imaging('imaging'),
  vaccination('vaccination'),
  other('other');

  final String value;

  const ClinicServiceCategory(this.value);

  static ClinicServiceCategory fromValue(String? raw) {
    final normalized = raw?.trim();
    if (normalized == null || normalized.isEmpty) {
      return ClinicServiceCategory.other;
    }
    for (final cat in ClinicServiceCategory.values) {
      if (cat.value == normalized) return cat;
    }
    return ClinicServiceCategory.other;
  }
}

class ClinicServiceInput {
  final String name;
  final String? code;
  final ClinicServiceCategory category;
  final double defaultPrice;
  final String? taxId;
  final bool isActive;
  final String? description;

  const ClinicServiceInput({
    required this.name,
    this.code,
    this.category = ClinicServiceCategory.other,
    required this.defaultPrice,
    this.taxId,
    this.isActive = true,
    this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name.trim(),
      'code': _nonEmptyOrNull(code),
      'category': category.value,
      'default_price': defaultPrice,
      'tax_id': _nonEmptyOrNull(taxId),
      'is_active': isActive,
      'description': _nonEmptyOrNull(description),
    };
  }
}

class ClinicServiceItem {
  final String id;
  final String name;
  final String? code;
  final ClinicServiceCategory category;
  final double defaultPrice;
  final String? taxId;
  final String? taxName;
  final String? taxType;
  final double? taxRate;
  final bool isActive;
  final String? description;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ClinicServiceItem({
    required this.id,
    required this.name,
    this.code,
    this.category = ClinicServiceCategory.other,
    required this.defaultPrice,
    this.taxId,
    this.taxName,
    this.taxType,
    this.taxRate,
    this.isActive = true,
    this.description,
    this.createdAt,
    this.updatedAt,
  });

  factory ClinicServiceItem.fromJson(Map<String, dynamic> json) {
    return ClinicServiceItem(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      code: _nonEmptyOrNull(json['code']?.toString()),
      category: ClinicServiceCategory.fromValue(json['category']?.toString()),
      defaultPrice: double.tryParse(json['default_price']?.toString() ?? '') ?? 0.0,
      taxId: _nonEmptyOrNull(json['tax_id']?.toString()),
      taxName: _nonEmptyOrNull(json['tax_name']?.toString()),
      taxType: _nonEmptyOrNull(json['tax_type']?.toString()),
      taxRate: json['tax_rate'] != null
          ? double.tryParse(json['tax_rate'].toString())
          : null,
      isActive: _parseBool(json['is_active'], fallback: true),
      description: _nonEmptyOrNull(json['description']?.toString()),
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'].toString())
          : null,
    );
  }
}

String? _nonEmptyOrNull(String? value) {
  if (value == null) return null;
  final trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

bool _parseBool(dynamic value, {required bool fallback}) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  if (value is String) {
    final normalized = value.trim().toLowerCase();
    if (normalized == '1' || normalized == 'true') return true;
    if (normalized == '0' || normalized == 'false') return false;
  }
  return fallback;
}

abstract class IClinicServicesRepository {
  Future<List<ClinicServiceItem>> fetchServices({bool activeOnly = false});

  Future<ClinicServiceItem> createService(ClinicServiceInput input);

  Future<ClinicServiceItem> updateService(String id, ClinicServiceInput input);

  Future<void> archiveService(String id);
}

class ClinicServicesRepository implements IClinicServicesRepository {
  final ApiClient _apiClient;

  ClinicServicesRepository({required ApiClient apiClient})
      : _apiClient = apiClient;

  @override
  Future<List<ClinicServiceItem>> fetchServices({bool activeOnly = false}) async {
    final res = await _apiClient.get<Map<String, dynamic>>(
      '/clinic-services',
      queryParameters: {
        'active_only': activeOnly ? '1' : '0',
      },
    );
    final list = (res.data?['data'] as List?) ?? const [];
    return list
        .whereType<Map<dynamic, dynamic>>()
        .map((m) => ClinicServiceItem.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  @override
  Future<ClinicServiceItem> createService(ClinicServiceInput input) async {
    final res = await _apiClient.post<Map<String, dynamic>>(
      '/clinic-services',
      data: input.toJson(),
    );
    return ClinicServiceItem.fromJson(
      Map<String, dynamic>.from(res.data?['data'] as Map? ?? {}),
    );
  }

  @override
  Future<ClinicServiceItem> updateService(
    String id,
    ClinicServiceInput input,
  ) async {
    final res = await _apiClient.put<Map<String, dynamic>>(
      '/clinic-services/$id',
      data: input.toJson(),
    );
    return ClinicServiceItem.fromJson(
      Map<String, dynamic>.from(res.data?['data'] as Map? ?? {}),
    );
  }

  @override
  Future<void> archiveService(String id) async {
    await _apiClient.delete<Map<String, dynamic>>('/clinic-services/$id');
  }
}
