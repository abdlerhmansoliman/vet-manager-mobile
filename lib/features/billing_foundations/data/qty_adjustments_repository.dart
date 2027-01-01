import '../../../core/network/api_client.dart';

double _toDouble(dynamic value) {
  if (value is num) return value.toDouble();
  return double.tryParse(value?.toString() ?? '') ?? 0.0;
}

int _toInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? 0;
}

class QtyAdjustmentModel {
  final String id;
  final String productId;
  final String productName;
  final String? productSku;
  final String baseUnit;
  final String? inventoryBatchId;
  final String adjustmentType;
  final String batchNumber;
  final String? expirationDate;
  final int containersCount;
  final double totalBaseQuantity;
  final double? unitCost;
  final String reason;
  final String? recordedByName;
  final String? createdAtFormatted;

  const QtyAdjustmentModel({
    required this.id,
    required this.productId,
    required this.productName,
    this.productSku,
    required this.baseUnit,
    this.inventoryBatchId,
    required this.adjustmentType,
    required this.batchNumber,
    this.expirationDate,
    required this.containersCount,
    required this.totalBaseQuantity,
    this.unitCost,
    required this.reason,
    this.recordedByName,
    this.createdAtFormatted,
  });

  bool get isDecrease => adjustmentType == 'decrease';

  factory QtyAdjustmentModel.fromJson(Map<String, dynamic> json) {
    return QtyAdjustmentModel(
      id: (json['id'] ?? '').toString(),
      productId: (json['product_id'] ?? '').toString(),
      productName: (json['product_name'] ?? '').toString(),
      productSku: json['product_sku']?.toString(),
      baseUnit: (json['base_unit'] ?? 'ml').toString(),
      inventoryBatchId: json['inventory_batch_id']?.toString(),
      adjustmentType: (json['adjustment_type'] ?? 'opening_stock').toString(),
      batchNumber: (json['batch_number'] ?? '').toString(),
      expirationDate: json['expiration_date']?.toString(),
      containersCount: _toInt(json['containers_count']),
      totalBaseQuantity: _toDouble(json['total_base_quantity']),
      unitCost: json['unit_cost'] != null ? _toDouble(json['unit_cost']) : null,
      reason: (json['reason'] ?? '').toString(),
      recordedByName: json['recorded_by_name']?.toString(),
      createdAtFormatted: json['created_at_formatted']?.toString(),
    );
  }
}

abstract class IQtyAdjustmentsRepository {
  Future<List<QtyAdjustmentModel>> listAdjustments({
    String search = '',
    String? productId,
    String? adjustmentType,
  });

  Future<QtyAdjustmentModel> createAdjustment(Map<String, dynamic> payload);
}

class QtyAdjustmentsRepository implements IQtyAdjustmentsRepository {
  final ApiClient apiClient;

  QtyAdjustmentsRepository({required this.apiClient});

  List<Map<String, dynamic>> _extractList(dynamic data) {
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List).whereType<Map<String, dynamic>>().toList();
    }
    if (data is List) {
      return data.whereType<Map<String, dynamic>>().toList();
    }
    return const [];
  }

  Map<String, dynamic> _extractObject(dynamic data) {
    if (data is Map<String, dynamic> && data['data'] is Map<String, dynamic>) {
      return data['data'] as Map<String, dynamic>;
    }
    if (data is Map<String, dynamic>) return data;
    return const {};
  }

  @override
  Future<List<QtyAdjustmentModel>> listAdjustments({
    String search = '',
    String? productId,
    String? adjustmentType,
  }) async {
    final query = <String, dynamic>{};
    if (search.trim().isNotEmpty) query['search'] = search.trim();
    if (productId != null && productId.isNotEmpty) query['product_id'] = productId;
    if (adjustmentType != null && adjustmentType.isNotEmpty) {
      query['adjustment_type'] = adjustmentType;
    }

    final response = await apiClient.get<dynamic>(
      '/qty-adjustments',
      queryParameters: query.isEmpty ? null : query,
    );
    return _extractList(response.data).map(QtyAdjustmentModel.fromJson).toList();
  }

  @override
  Future<QtyAdjustmentModel> createAdjustment(Map<String, dynamic> payload) async {
    final response = await apiClient.post<dynamic>(
      '/qty-adjustments',
      data: payload,
    );
    return QtyAdjustmentModel.fromJson(_extractObject(response.data));
  }
}
