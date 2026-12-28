import '../../../core/network/api_client.dart';

class SupplierItem {
  final String id;
  final String name;
  final String? contactPerson;
  final String? phone;
  final String? email;
  final String? address;
  final String? taxNumber;
  final String? notes;

  const SupplierItem({
    required this.id,
    required this.name,
    this.contactPerson,
    this.phone,
    this.email,
    this.address,
    this.taxNumber,
    this.notes,
  });

  factory SupplierItem.fromJson(Map<String, dynamic> json) {
    return SupplierItem(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      contactPerson: json['contact_person']?.toString(),
      phone: json['phone']?.toString(),
      email: json['email']?.toString(),
      address: json['address']?.toString(),
      taxNumber: json['tax_number']?.toString(),
      notes: json['notes']?.toString(),
    );
  }
}

class TaxItem {
  final String id;
  final String name;
  final String type;
  final double rate;
  final String scope;
  final bool isActive;

  const TaxItem({
    required this.id,
    required this.name,
    this.type = 'percentage',
    required this.rate,
    required this.scope,
    required this.isActive,
  });

  factory TaxItem.fromJson(Map<String, dynamic> json) {
    return TaxItem(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      type: json['type']?.toString() ?? 'percentage',
      rate: double.tryParse(json['rate']?.toString() ?? '') ?? 0.0,
      scope: json['scope']?.toString() ?? 'both',
      isActive: _parseBool(json['is_active'], fallback: true),
    );
  }
}

class DiscountItem {
  final String id;
  final String name;
  final String type;
  final double value;
  final String scope;
  final bool isActive;

  const DiscountItem({
    required this.id,
    required this.name,
    required this.type,
    required this.value,
    required this.scope,
    required this.isActive,
  });

  factory DiscountItem.fromJson(Map<String, dynamic> json) {
    return DiscountItem(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      type: json['type']?.toString() ?? 'percentage',
      value: double.tryParse(json['value']?.toString() ?? '') ?? 0.0,
      scope: json['scope']?.toString() ?? 'both',
      isActive: _parseBool(json['is_active'], fallback: true),
    );
  }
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

abstract class IBillingFoundationsRepository {
  Future<List<SupplierItem>> fetchSuppliers({String? search});
  Future<SupplierItem> createSupplier({
    required String name,
    String? contactPerson,
    String? phone,
    String? email,
    String? address,
    String? taxNumber,
    String? notes,
  });
  Future<SupplierItem> updateSupplier({
    required String id,
    required String name,
    String? contactPerson,
    String? phone,
    String? email,
    String? address,
    String? taxNumber,
    String? notes,
  });
  Future<void> archiveSupplier(String id);

  Future<List<TaxItem>> fetchTaxes({String? scope, bool? activeOnly});
  Future<TaxItem> createTax({
    required String name,
    String type = 'percentage',
    required double rate,
    String scope = 'both',
    bool isActive = true,
  });
  Future<TaxItem> updateTax({
    required String id,
    required String name,
    String type = 'percentage',
    required double rate,
    required String scope,
    required bool isActive,
  });
  Future<void> archiveTax(String id);

  Future<List<DiscountItem>> fetchDiscounts({String? scope, bool? activeOnly});
  Future<DiscountItem> createDiscount({
    required String name,
    String type = 'percentage',
    required double value,
    String scope = 'both',
    bool isActive = true,
  });
  Future<DiscountItem> updateDiscount({
    required String id,
    required String name,
    required String type,
    required double value,
    required String scope,
    required bool isActive,
  });
  Future<void> archiveDiscount(String id);
}

class BillingFoundationsRepository implements IBillingFoundationsRepository {
  final ApiClient _apiClient;

  BillingFoundationsRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<List<SupplierItem>> fetchSuppliers({String? search}) async {
    final trimmed = search?.trim() ?? '';
    final res = await _apiClient.get<Map<String, dynamic>>(
      '/api/v1/suppliers',
      queryParameters: trimmed.isNotEmpty ? {'search': trimmed} : null,
    );
    final list = (res.data?['data'] as List?) ?? const [];
    return list
        .whereType<Map<dynamic, dynamic>>()
        .map((m) => SupplierItem.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  @override
  Future<SupplierItem> createSupplier({
    required String name,
    String? contactPerson,
    String? phone,
    String? email,
    String? address,
    String? taxNumber,
    String? notes,
  }) async {
    final res = await _apiClient.post<Map<String, dynamic>>(
      '/api/v1/suppliers',
      data: _supplierPayload(
        name: name,
        contactPerson: contactPerson,
        phone: phone,
        email: email,
        address: address,
        taxNumber: taxNumber,
        notes: notes,
      ),
    );
    return SupplierItem.fromJson(Map<String, dynamic>.from(res.data?['data'] as Map? ?? {}));
  }

  @override
  Future<SupplierItem> updateSupplier({
    required String id,
    required String name,
    String? contactPerson,
    String? phone,
    String? email,
    String? address,
    String? taxNumber,
    String? notes,
  }) async {
    final res = await _apiClient.put<Map<String, dynamic>>(
      '/api/v1/suppliers/$id',
      data: _supplierPayload(
        name: name,
        contactPerson: contactPerson,
        phone: phone,
        email: email,
        address: address,
        taxNumber: taxNumber,
        notes: notes,
      ),
    );
    return SupplierItem.fromJson(Map<String, dynamic>.from(res.data?['data'] as Map? ?? {}));
  }

  @override
  Future<void> archiveSupplier(String id) async {
    await _apiClient.delete<Map<String, dynamic>>('/api/v1/suppliers/$id');
  }

  @override
  Future<List<TaxItem>> fetchTaxes({String? scope, bool? activeOnly}) async {
    final query = <String, dynamic>{};
    if (scope != null && scope.isNotEmpty && scope != 'all') {
      query['scope'] = scope;
    }
    if (activeOnly != null) {
      query['active_only'] = activeOnly ? '1' : '0';
    }
    final res = await _apiClient.get<Map<String, dynamic>>(
      '/api/v1/taxes',
      queryParameters: query.isEmpty ? null : query,
    );
    final list = (res.data?['data'] as List?) ?? const [];
    return list
        .whereType<Map<dynamic, dynamic>>()
        .map((m) => TaxItem.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  @override
  Future<TaxItem> createTax({
    required String name,
    String type = 'percentage',
    required double rate,
    String scope = 'both',
    bool isActive = true,
  }) async {
    final res = await _apiClient.post<Map<String, dynamic>>(
      '/api/v1/taxes',
      data: {
        'name': name.trim(),
        'type': type,
        'rate': rate,
        'scope': scope,
        'is_active': isActive,
      },
    );
    return TaxItem.fromJson(Map<String, dynamic>.from(res.data?['data'] as Map? ?? {}));
  }

  @override
  Future<TaxItem> updateTax({
    required String id,
    required String name,
    String type = 'percentage',
    required double rate,
    required String scope,
    required bool isActive,
  }) async {
    final res = await _apiClient.put<Map<String, dynamic>>(
      '/api/v1/taxes/$id',
      data: {
        'name': name.trim(),
        'type': type,
        'rate': rate,
        'scope': scope,
        'is_active': isActive,
      },
    );
    return TaxItem.fromJson(Map<String, dynamic>.from(res.data?['data'] as Map? ?? {}));
  }

  @override
  Future<void> archiveTax(String id) async {
    await _apiClient.delete<Map<String, dynamic>>('/api/v1/taxes/$id');
  }

  @override
  Future<List<DiscountItem>> fetchDiscounts({String? scope, bool? activeOnly}) async {
    final query = <String, dynamic>{};
    if (scope != null && scope.isNotEmpty && scope != 'all') {
      query['scope'] = scope;
    }
    if (activeOnly != null) {
      query['active_only'] = activeOnly ? '1' : '0';
    }
    final res = await _apiClient.get<Map<String, dynamic>>(
      '/api/v1/discounts',
      queryParameters: query.isEmpty ? null : query,
    );
    final list = (res.data?['data'] as List?) ?? const [];
    return list
        .whereType<Map<dynamic, dynamic>>()
        .map((m) => DiscountItem.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  @override
  Future<DiscountItem> createDiscount({
    required String name,
    String type = 'percentage',
    required double value,
    String scope = 'both',
    bool isActive = true,
  }) async {
    final res = await _apiClient.post<Map<String, dynamic>>(
      '/api/v1/discounts',
      data: {
        'name': name.trim(),
        'type': type,
        'value': value,
        'scope': scope,
        'is_active': isActive,
      },
    );
    return DiscountItem.fromJson(Map<String, dynamic>.from(res.data?['data'] as Map? ?? {}));
  }

  @override
  Future<DiscountItem> updateDiscount({
    required String id,
    required String name,
    required String type,
    required double value,
    required String scope,
    required bool isActive,
  }) async {
    final res = await _apiClient.put<Map<String, dynamic>>(
      '/api/v1/discounts/$id',
      data: {
        'name': name.trim(),
        'type': type,
        'value': value,
        'scope': scope,
        'is_active': isActive,
      },
    );
    return DiscountItem.fromJson(Map<String, dynamic>.from(res.data?['data'] as Map? ?? {}));
  }

  @override
  Future<void> archiveDiscount(String id) async {
    await _apiClient.delete<Map<String, dynamic>>('/api/v1/discounts/$id');
  }

  Map<String, dynamic> _supplierPayload({
    required String name,
    String? contactPerson,
    String? phone,
    String? email,
    String? address,
    String? taxNumber,
    String? notes,
  }) {
    return {
      'name': name.trim(),
      'contact_person': _trimOrNull(contactPerson),
      'phone': _trimOrNull(phone),
      'email': _trimOrNull(email),
      'address': _trimOrNull(address),
      'tax_number': _trimOrNull(taxNumber),
      'notes': _trimOrNull(notes),
    };
  }

  String? _trimOrNull(String? val) {
    if (val == null) return null;
    final t = val.trim();
    return t.isEmpty ? null : t;
  }
}
