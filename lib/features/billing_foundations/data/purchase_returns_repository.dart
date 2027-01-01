import '../../../core/network/api_client.dart';
import 'purchase_invoices_repository.dart';

double _toDouble(dynamic value) {
  if (value is num) return value.toDouble();
  return double.tryParse(value?.toString() ?? '') ?? 0.0;
}

int _toInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? 0;
}

class ReturnableInvoiceItemModel {
  final String purchaseInvoiceItemId;
  final String productId;
  final String productName;
  final String? productSku;
  final String baseUnit;
  final String? inventoryBatchId;
  final String? batchNumber;
  final String? expirationDate;
  final bool isExpired;
  final int purchasedContainers;
  final int previouslyReturnedContainers;
  final int remainingInvoiceContainers;
  final int availableSealedContainers;
  final int maxReturnableContainers;
  final double unitPrice;
  final String? taxId;
  final String? taxName;
  final String taxType;
  final double taxRate;
  final double origLineDiscount;

  const ReturnableInvoiceItemModel({
    required this.purchaseInvoiceItemId,
    required this.productId,
    required this.productName,
    this.productSku,
    required this.baseUnit,
    this.inventoryBatchId,
    this.batchNumber,
    this.expirationDate,
    this.isExpired = false,
    required this.purchasedContainers,
    required this.previouslyReturnedContainers,
    required this.remainingInvoiceContainers,
    required this.availableSealedContainers,
    required this.maxReturnableContainers,
    required this.unitPrice,
    this.taxId,
    this.taxName,
    this.taxType = 'percentage',
    this.taxRate = 0.0,
    this.origLineDiscount = 0.0,
  });

  factory ReturnableInvoiceItemModel.fromJson(Map<String, dynamic> json) {
    return ReturnableInvoiceItemModel(
      purchaseInvoiceItemId: (json['purchase_invoice_item_id'] ?? '').toString(),
      productId: (json['product_id'] ?? '').toString(),
      productName: (json['product_name'] ?? '').toString(),
      productSku: json['product_sku']?.toString(),
      baseUnit: (json['base_unit'] ?? 'ml').toString(),
      inventoryBatchId: json['inventory_batch_id']?.toString(),
      batchNumber: json['batch_number']?.toString(),
      expirationDate: json['expiration_date']?.toString(),
      isExpired: json['is_expired'] == true,
      purchasedContainers: _toInt(json['purchased_containers']),
      previouslyReturnedContainers: _toInt(json['previously_returned_containers']),
      remainingInvoiceContainers: _toInt(json['remaining_invoice_containers']),
      availableSealedContainers: _toInt(json['available_sealed_containers']),
      maxReturnableContainers: _toInt(json['max_returnable_containers']),
      unitPrice: _toDouble(json['raw_unit_price'] ?? json['unit_price']),
      taxId: json['tax_id']?.toString(),
      taxName: json['tax_name']?.toString(),
      taxType: (json['tax_type'] ?? 'percentage').toString(),
      taxRate: _toDouble(json['tax_rate']),
      origLineDiscount: _toDouble(json['orig_line_discount']),
    );
  }
}

class ReturnableInvoiceData {
  final String purchaseInvoiceId;
  final String invoiceNumber;
  final String supplierId;
  final String supplierName;
  final double remainingAmount;
  final List<ReturnableInvoiceItemModel> items;

  const ReturnableInvoiceData({
    required this.purchaseInvoiceId,
    required this.invoiceNumber,
    required this.supplierId,
    required this.supplierName,
    required this.remainingAmount,
    required this.items,
  });

  factory ReturnableInvoiceData.fromJson(Map<String, dynamic> json) {
    final rawItems = (json['items'] as List?) ?? const [];
    return ReturnableInvoiceData(
      purchaseInvoiceId: (json['purchase_invoice_id'] ?? '').toString(),
      invoiceNumber: (json['invoice_number'] ?? '').toString(),
      supplierId: (json['supplier_id'] ?? '').toString(),
      supplierName: (json['supplier_name'] ?? '').toString(),
      remainingAmount: _toDouble(json['remaining_amount']),
      items: rawItems
          .whereType<Map<String, dynamic>>()
          .map(ReturnableInvoiceItemModel.fromJson)
          .toList(),
    );
  }
}

class ReturnableBatchOption {
  final String id;
  final String productId;
  final String productName;
  final String? productSku;
  final String baseUnit;
  final String batchNumber;
  final String? expirationDate;
  final bool isExpired;
  final int sealedContainersCount;
  final double unitCostPerContainer;
  final String? taxId;

  const ReturnableBatchOption({
    required this.id,
    required this.productId,
    required this.productName,
    this.productSku,
    required this.baseUnit,
    required this.batchNumber,
    this.expirationDate,
    this.isExpired = false,
    required this.sealedContainersCount,
    required this.unitCostPerContainer,
    this.taxId,
  });

  factory ReturnableBatchOption.fromJson(Map<String, dynamic> json) {
    return ReturnableBatchOption(
      id: (json['id'] ?? '').toString(),
      productId: (json['product_id'] ?? '').toString(),
      productName: (json['product_name'] ?? '').toString(),
      productSku: json['product_sku']?.toString(),
      baseUnit: (json['base_unit'] ?? 'ml').toString(),
      batchNumber: (json['batch_number'] ?? '').toString(),
      expirationDate: json['expiration_date']?.toString(),
      isExpired: json['is_expired'] == true,
      sealedContainersCount: _toInt(json['sealed_containers_count']),
      unitCostPerContainer: _toDouble(json['unit_cost_per_container']),
      taxId: json['tax_id']?.toString(),
    );
  }
}

class PurchaseReturnItemModel {
  final String id;
  final String? purchaseInvoiceItemId;
  final String? productId;
  final String productName;
  final String? productSku;
  final String? inventoryBatchId;
  final String? batchNumber;
  final String? expirationDate;
  final int containersCount;
  final double unitPrice;
  final String? taxId;
  final String? taxName;
  final String taxType;
  final double taxRate;
  final double taxAmount;
  final double lineSubtotal;
  final double lineTotal;

  const PurchaseReturnItemModel({
    required this.id,
    this.purchaseInvoiceItemId,
    this.productId,
    required this.productName,
    this.productSku,
    this.inventoryBatchId,
    this.batchNumber,
    this.expirationDate,
    required this.containersCount,
    required this.unitPrice,
    this.taxId,
    this.taxName,
    this.taxType = 'percentage',
    this.taxRate = 0.0,
    this.taxAmount = 0.0,
    required this.lineSubtotal,
    required this.lineTotal,
  });

  factory PurchaseReturnItemModel.fromJson(Map<String, dynamic> json) {
    return PurchaseReturnItemModel(
      id: (json['id'] ?? '').toString(),
      purchaseInvoiceItemId: json['purchase_invoice_item_id']?.toString(),
      productId: json['product_id']?.toString(),
      productName: (json['product_name'] ?? json['description'] ?? '').toString(),
      productSku: json['product_sku']?.toString(),
      inventoryBatchId: json['inventory_batch_id']?.toString(),
      batchNumber: json['batch_number']?.toString(),
      expirationDate: json['expiration_date']?.toString(),
      containersCount: _toInt(json['containers_count'] ?? json['quantity']),
      unitPrice: _toDouble(json['unit_price']),
      taxId: json['tax_id']?.toString(),
      taxName: json['tax_name']?.toString(),
      taxType: (json['tax_type'] ?? 'percentage').toString(),
      taxRate: _toDouble(json['tax_rate']),
      taxAmount: _toDouble(json['tax_amount']),
      lineSubtotal: _toDouble(json['line_subtotal']),
      lineTotal: _toDouble(json['line_total']),
    );
  }
}

class PurchaseReturnModel {
  final String id;
  final String returnNumber;
  final String returnType;
  final String returnMode;
  final String? purchaseInvoiceId;
  final String? purchaseInvoiceNumber;
  final String? supplierId;
  final String supplierName;
  final String returnDate;
  final String status;
  final double subtotal;
  final String? discountType;
  final double discountValue;
  final double discountAmount;
  final double taxAmount;
  final double totalAmount;
  final double creditAppliedAmount;
  final double refundableAmount;
  final double paidAmount;
  final double remainingAmount;
  final String paymentStatus;
  final String? reason;
  final String? notes;
  final int itemsCount;
  final List<PurchaseReturnItemModel> items;
  final List<PurchasePaymentModel> payments;

  const PurchaseReturnModel({
    required this.id,
    required this.returnNumber,
    required this.returnType,
    required this.returnMode,
    this.purchaseInvoiceId,
    this.purchaseInvoiceNumber,
    this.supplierId,
    required this.supplierName,
    required this.returnDate,
    required this.status,
    required this.subtotal,
    this.discountType,
    this.discountValue = 0.0,
    required this.discountAmount,
    required this.taxAmount,
    required this.totalAmount,
    required this.creditAppliedAmount,
    required this.refundableAmount,
    required this.paidAmount,
    required this.remainingAmount,
    required this.paymentStatus,
    this.reason,
    this.notes,
    required this.itemsCount,
    this.items = const [],
    this.payments = const [],
  });

  bool get isDraft => status == 'draft';
  bool get isPosted => status == 'posted';
  bool get isInvoiceLinked => returnMode == 'invoice_linked';

  factory PurchaseReturnModel.fromJson(Map<String, dynamic> json) {
    final rawItems = (json['items'] as List?) ?? const [];
    final rawPayments = (json['payments'] as List?) ?? const [];
    return PurchaseReturnModel(
      id: (json['id'] ?? '').toString(),
      returnNumber: (json['return_number'] ?? '').toString(),
      returnType: (json['return_type'] ?? 'purchase').toString(),
      returnMode: (json['return_mode'] ?? 'invoice_linked').toString(),
      purchaseInvoiceId: json['purchase_invoice_id']?.toString(),
      purchaseInvoiceNumber: json['purchase_invoice_number']?.toString(),
      supplierId: json['supplier_id']?.toString(),
      supplierName: (json['supplier_name'] ?? '').toString(),
      returnDate: (json['return_date'] ?? '').toString(),
      status: (json['status'] ?? 'draft').toString(),
      subtotal: _toDouble(json['subtotal']),
      discountType: json['discount_type']?.toString(),
      discountValue: _toDouble(json['discount_value']),
      discountAmount: _toDouble(json['discount_amount']),
      taxAmount: _toDouble(json['tax_amount']),
      totalAmount: _toDouble(json['total_amount']),
      creditAppliedAmount: _toDouble(json['credit_applied_amount']),
      refundableAmount: _toDouble(json['refundable_amount']),
      paidAmount: _toDouble(json['paid_amount']),
      remainingAmount: _toDouble(json['remaining_amount']),
      paymentStatus: (json['payment_status'] ?? 'unpaid').toString(),
      reason: json['reason']?.toString(),
      notes: json['notes']?.toString(),
      itemsCount: _toInt(json['items_count'] ?? rawItems.length),
      items: rawItems
          .whereType<Map<String, dynamic>>()
          .map(PurchaseReturnItemModel.fromJson)
          .toList(),
      payments: rawPayments
          .whereType<Map<String, dynamic>>()
          .map(PurchasePaymentModel.fromJson)
          .toList(),
    );
  }
}

abstract class IPurchaseReturnsRepository {
  Future<List<PurchaseReturnModel>> listReturns({
    String search = '',
    String? supplierId,
    String? returnMode,
    String? status,
    String? paymentStatus,
    String? purchaseInvoiceId,
  });

  Future<PurchaseReturnModel> getReturn(String id);

  Future<ReturnableInvoiceData> getReturnableInvoiceItems(String purchaseInvoiceId);

  Future<List<ReturnableBatchOption>> listReturnableBatches({String? productId});

  Future<PurchaseReturnModel> createReturn(Map<String, dynamic> payload);

  Future<PurchaseReturnModel> updateReturn(String id, Map<String, dynamic> payload);

  Future<void> deleteReturn(String id);

  Future<PurchaseReturnModel> postReturn(
    String id, {
    Map<String, dynamic>? paymentOptions,
  });

  Future<PurchaseReturnModel> recordRefund(String id, Map<String, dynamic> payload);
}

class PurchaseReturnsRepository implements IPurchaseReturnsRepository {
  final ApiClient apiClient;

  PurchaseReturnsRepository({required this.apiClient});

  List<Map<String, dynamic>> _extractList(dynamic data) {
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List).whereType<Map<String, dynamic>>().toList();
    }
    if (data is List) {
      return data.whereType<Map<String, dynamic>>().toList();
    }
    return const [];
  }

  Map<String, dynamic> _extractObject(dynamic data, [String key = 'data']) {
    if (data is Map<String, dynamic> && data[key] is Map<String, dynamic>) {
      return data[key] as Map<String, dynamic>;
    }
    if (data is Map<String, dynamic>) return data;
    return const {};
  }

  @override
  Future<List<PurchaseReturnModel>> listReturns({
    String search = '',
    String? supplierId,
    String? returnMode,
    String? status,
    String? paymentStatus,
    String? purchaseInvoiceId,
  }) async {
    final query = <String, dynamic>{};
    if (search.trim().isNotEmpty) query['search'] = search.trim();
    if (supplierId != null && supplierId.isNotEmpty) query['supplier_id'] = supplierId;
    if (returnMode != null && returnMode.isNotEmpty) query['return_mode'] = returnMode;
    if (status != null && status.isNotEmpty) query['status'] = status;
    if (paymentStatus != null && paymentStatus.isNotEmpty) query['payment_status'] = paymentStatus;
    if (purchaseInvoiceId != null && purchaseInvoiceId.isNotEmpty) {
      query['purchase_invoice_id'] = purchaseInvoiceId;
    }

    final response = await apiClient.get<dynamic>(
      '/api/v1/purchase-returns',
      queryParameters: query.isEmpty ? null : query,
    );
    return _extractList(response.data).map(PurchaseReturnModel.fromJson).toList();
  }

  @override
  Future<PurchaseReturnModel> getReturn(String id) async {
    final response = await apiClient.get<dynamic>('/api/v1/purchase-returns/$id');
    return PurchaseReturnModel.fromJson(_extractObject(response.data));
  }

  @override
  Future<ReturnableInvoiceData> getReturnableInvoiceItems(String purchaseInvoiceId) async {
    final response = await apiClient.get<dynamic>(
      '/api/v1/purchase-returns/invoices/$purchaseInvoiceId/returnable-items',
    );
    return ReturnableInvoiceData.fromJson(_extractObject(response.data));
  }

  @override
  Future<List<ReturnableBatchOption>> listReturnableBatches({String? productId}) async {
    final response = await apiClient.get<dynamic>(
      '/api/v1/purchase-returns/batches',
      queryParameters: productId != null && productId.isNotEmpty ? {'product_id': productId} : null,
    );
    return _extractList(response.data).map(ReturnableBatchOption.fromJson).toList();
  }

  @override
  Future<PurchaseReturnModel> createReturn(Map<String, dynamic> payload) async {
    final response = await apiClient.post<dynamic>(
      '/api/v1/purchase-returns',
      data: payload,
    );
    return PurchaseReturnModel.fromJson(_extractObject(response.data));
  }

  @override
  Future<PurchaseReturnModel> updateReturn(String id, Map<String, dynamic> payload) async {
    final response = await apiClient.put<dynamic>(
      '/api/v1/purchase-returns/$id',
      data: payload,
    );
    return PurchaseReturnModel.fromJson(_extractObject(response.data));
  }

  @override
  Future<void> deleteReturn(String id) async {
    await apiClient.delete<dynamic>('/api/v1/purchase-returns/$id');
  }

  @override
  Future<PurchaseReturnModel> postReturn(
    String id, {
    Map<String, dynamic>? paymentOptions,
  }) async {
    final response = await apiClient.post<dynamic>(
      '/api/v1/purchase-returns/$id/post',
      data: paymentOptions,
    );
    return PurchaseReturnModel.fromJson(_extractObject(response.data));
  }

  @override
  Future<PurchaseReturnModel> recordRefund(String id, Map<String, dynamic> payload) async {
    final response = await apiClient.post<dynamic>(
      '/api/v1/purchase-returns/$id/payments',
      data: payload,
    );
    return PurchaseReturnModel.fromJson(_extractObject(response.data, 'invoice_return'));
  }
}
