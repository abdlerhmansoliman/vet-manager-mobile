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

class PurchaseProductOption {
  final String id;
  final String name;
  final String? sku;
  final String baseUnit;
  final double defaultBaseQuantity;
  final double reorderThreshold;
  final String? packageDescription;
  final bool isControlled;
  final String? controlledSchedule;
  final double defaultPurchasePrice;
  final double sellingPrice;
  final String? taxId;
  final String? taxName;
  final String taxType;
  final double taxRate;
  final double totalStock;

  const PurchaseProductOption({
    required this.id,
    required this.name,
    this.sku,
    required this.baseUnit,
    required this.defaultBaseQuantity,
    this.reorderThreshold = 0.0,
    this.packageDescription,
    this.isControlled = false,
    this.controlledSchedule,
    required this.defaultPurchasePrice,
    required this.sellingPrice,
    this.taxId,
    this.taxName,
    this.taxType = 'percentage',
    required this.taxRate,
    this.totalStock = 0.0,
  });

  factory PurchaseProductOption.fromJson(Map<String, dynamic> json) {
    final pkgFactor = _toDouble(json['packaging_factor']);
    final fallbackQty = _toDouble(json['default_base_quantity']);
    final resolvedContent =
        pkgFactor > 0 ? pkgFactor : (fallbackQty > 0 ? fallbackQty : 1.0);

    return PurchaseProductOption(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      sku: json['sku']?.toString(),
      baseUnit: (json['base_unit'] ?? 'ml').toString(),
      defaultBaseQuantity: resolvedContent,
      reorderThreshold: _toDouble(json['reorder_threshold']),
      packageDescription: json['package_description']?.toString(),
      isControlled: json['is_controlled'] == true || json['is_controlled'] == 1,
      controlledSchedule: json['controlled_schedule']?.toString(),
      defaultPurchasePrice: _toDouble(json['default_purchase_price']),
      sellingPrice: _toDouble(json['selling_price']),
      taxId: json['tax_id']?.toString(),
      taxName: json['tax_name']?.toString(),
      taxType: (json['tax_type'] ?? 'percentage').toString(),
      taxRate: _toDouble(json['tax_rate']),
      totalStock: _toDouble(json['total_stock']),
    );
  }
}

class ProductMovementModel {
  final String id;
  final String movementType;
  final double quantity;
  final double balanceAfter;
  final bool isDeduction;
  final String? batchNumber;
  final String? recordedBy;
  final String? reason;
  final String? createdAtFormatted;

  const ProductMovementModel({
    required this.id,
    required this.movementType,
    required this.quantity,
    required this.balanceAfter,
    required this.isDeduction,
    this.batchNumber,
    this.recordedBy,
    this.reason,
    this.createdAtFormatted,
  });

  factory ProductMovementModel.fromJson(Map<String, dynamic> json) {
    final batch = json['batch'];
    return ProductMovementModel(
      id: (json['id'] ?? '').toString(),
      movementType: (json['movement_type'] ?? '').toString(),
      quantity: _toDouble(json['quantity']),
      balanceAfter: _toDouble(json['balance_after']),
      isDeduction: json['is_deduction'] == true,
      batchNumber: batch is Map ? batch['batch_number']?.toString() : null,
      recordedBy: json['recorded_by']?.toString(),
      reason: json['reason']?.toString(),
      createdAtFormatted: json['created_at_formatted']?.toString(),
    );
  }
}

class PurchaseInvoiceItemModel {
  final String? id;
  final String productId;
  final String productName;
  final String? productSku;
  final String? baseUnit;
  final String? batchNumber;
  final String? expirationDate;
  final int containersCount;
  final double baseQuantityPerContainer;
  final double unitPrice;
  final String? taxId;
  final String? taxName;
  final String taxType;
  final double taxRate;
  final double taxAmount;
  final double lineSubtotal;
  final double lineTotal;
  final String? inventoryBatchId;

  const PurchaseInvoiceItemModel({
    this.id,
    required this.productId,
    required this.productName,
    this.productSku,
    this.baseUnit,
    this.batchNumber,
    this.expirationDate,
    required this.containersCount,
    required this.baseQuantityPerContainer,
    required this.unitPrice,
    this.taxId,
    this.taxName,
    this.taxType = 'percentage',
    required this.taxRate,
    required this.taxAmount,
    required this.lineSubtotal,
    required this.lineTotal,
    this.inventoryBatchId,
  });

  factory PurchaseInvoiceItemModel.fromJson(Map<String, dynamic> json) {
    return PurchaseInvoiceItemModel(
      id: json['id']?.toString(),
      productId: (json['product_id'] ?? '').toString(),
      productName: (json['product_name'] ?? '').toString(),
      productSku: json['product_sku']?.toString(),
      baseUnit: json['base_unit']?.toString(),
      batchNumber: json['batch_number']?.toString(),
      expirationDate: json['expiration_date']?.toString(),
      containersCount: _toInt(json['containers_count']),
      baseQuantityPerContainer: _toDouble(json['base_quantity_per_container']),
      unitPrice: _toDouble(json['unit_price']),
      taxId: json['tax_id']?.toString(),
      taxName: json['tax_name']?.toString(),
      taxType: (json['tax_type'] ?? 'percentage').toString(),
      taxRate: _toDouble(json['tax_rate']),
      taxAmount: _toDouble(json['tax_amount']),
      lineSubtotal: _toDouble(json['line_subtotal']),
      lineTotal: _toDouble(json['line_total']),
      inventoryBatchId: json['inventory_batch_id']?.toString(),
    );
  }
}

class PurchasePaymentModel {
  final String id;
  final String payableType;
  final String direction;
  final double amount;
  final String paymentDate;
  final String paymentMethod;
  final String? referenceNumber;
  final String? notes;
  final String? recordedByName;

  const PurchasePaymentModel({
    required this.id,
    this.payableType = 'purchase_invoice',
    this.direction = 'out',
    required this.amount,
    required this.paymentDate,
    required this.paymentMethod,
    this.referenceNumber,
    this.notes,
    this.recordedByName,
  });

  factory PurchasePaymentModel.fromJson(Map<String, dynamic> json) {
    return PurchasePaymentModel(
      id: (json['id'] ?? '').toString(),
      payableType: (json['payable_type'] ?? 'purchase_invoice').toString(),
      direction: (json['direction'] ?? 'out').toString(),
      amount: _toDouble(json['amount']),
      paymentDate: (json['payment_date'] ?? '').toString(),
      paymentMethod: (json['payment_method'] ?? 'cash').toString(),
      referenceNumber: json['reference_number']?.toString(),
      notes: json['notes']?.toString(),
      recordedByName: json['recorded_by_name']?.toString(),
    );
  }
}

class PurchaseInvoiceLinkedReturn {
  final String id;
  final String returnNumber;
  final String returnDate;
  final String status;
  final double totalAmount;

  const PurchaseInvoiceLinkedReturn({
    required this.id,
    required this.returnNumber,
    required this.returnDate,
    required this.status,
    required this.totalAmount,
  });

  factory PurchaseInvoiceLinkedReturn.fromJson(Map<String, dynamic> json) {
    return PurchaseInvoiceLinkedReturn(
      id: (json['id'] ?? '').toString(),
      returnNumber: (json['return_number'] ?? '').toString(),
      returnDate: (json['return_date'] ?? '').toString(),
      status: (json['status'] ?? 'draft').toString(),
      totalAmount: _toDouble(json['total_amount']),
    );
  }
}

class PurchaseInvoiceModel {
  final String id;
  final String invoiceNumber;
  final String? supplierInvoiceNumber;
  final String supplierId;
  final String supplierName;
  final String invoiceDate;
  final String? dueDate;
  final String status;
  final String returnStatus;
  final double subtotal;
  final String? discountId;
  final String? discountType;
  final double discountValue;
  final double discountAmount;
  final double taxAmount;
  final double totalAmount;
  final double returnedAmount;
  final double netTotalAmount;
  final double paidAmount;
  final double remainingAmount;
  final String paymentStatus;
  final String? notes;
  final int itemsCount;
  final String? createdByName;
  final String? postedByName;
  final List<PurchaseInvoiceItemModel> items;
  final List<PurchasePaymentModel> payments;
  final List<PurchaseInvoiceLinkedReturn> returns;

  const PurchaseInvoiceModel({
    required this.id,
    required this.invoiceNumber,
    this.supplierInvoiceNumber,
    required this.supplierId,
    required this.supplierName,
    required this.invoiceDate,
    this.dueDate,
    required this.status,
    this.returnStatus = 'none',
    required this.subtotal,
    this.discountId,
    this.discountType,
    required this.discountValue,
    required this.discountAmount,
    required this.taxAmount,
    required this.totalAmount,
    this.returnedAmount = 0.0,
    this.netTotalAmount = 0.0,
    required this.paidAmount,
    required this.remainingAmount,
    required this.paymentStatus,
    this.notes,
    required this.itemsCount,
    this.createdByName,
    this.postedByName,
    this.items = const [],
    this.payments = const [],
    this.returns = const [],
  });

  bool get isDraft => status == 'draft';
  bool get isPosted => status == 'posted';

  factory PurchaseInvoiceModel.fromJson(Map<String, dynamic> json) {
    final rawItems = (json['items'] as List?) ?? const [];
    final rawPayments = (json['payments'] as List?) ?? const [];
    final rawReturns = (json['returns'] as List?) ?? const [];
    final total = _toDouble(json['total_amount']);
    return PurchaseInvoiceModel(
      id: (json['id'] ?? '').toString(),
      invoiceNumber: (json['invoice_number'] ?? '').toString(),
      supplierInvoiceNumber: json['supplier_invoice_number']?.toString(),
      supplierId: (json['supplier_id'] ?? '').toString(),
      supplierName: (json['supplier_name'] ?? '').toString(),
      invoiceDate: (json['invoice_date'] ?? '').toString(),
      dueDate: json['due_date']?.toString(),
      status: (json['status'] ?? 'draft').toString(),
      returnStatus: (json['return_status'] ?? 'none').toString(),
      subtotal: _toDouble(json['subtotal']),
      discountId: json['discount_id']?.toString(),
      discountType: json['discount_type']?.toString(),
      discountValue: _toDouble(json['discount_value']),
      discountAmount: _toDouble(json['discount_amount']),
      taxAmount: _toDouble(json['tax_amount']),
      totalAmount: total,
      returnedAmount: _toDouble(json['returned_amount']),
      netTotalAmount: json['net_total_amount'] != null ? _toDouble(json['net_total_amount']) : total,
      paidAmount: _toDouble(json['paid_amount']),
      remainingAmount: _toDouble(json['remaining_amount']),
      paymentStatus: (json['payment_status'] ?? 'unpaid').toString(),
      notes: json['notes']?.toString(),
      itemsCount: _toInt(json['items_count'] ?? rawItems.length),
      createdByName: json['created_by_name']?.toString(),
      postedByName: json['posted_by_name']?.toString(),
      items: rawItems
          .whereType<Map<String, dynamic>>()
          .map(PurchaseInvoiceItemModel.fromJson)
          .toList(),
      payments: rawPayments
          .whereType<Map<String, dynamic>>()
          .map(PurchasePaymentModel.fromJson)
          .toList(),
      returns: rawReturns
          .whereType<Map<String, dynamic>>()
          .map(PurchaseInvoiceLinkedReturn.fromJson)
          .toList(),
    );
  }
}

abstract class IPurchaseInvoicesRepository {
  Future<List<PurchaseInvoiceModel>> listInvoices({
    String search = '',
    String? status,
    String? paymentStatus,
  });
  Future<PurchaseInvoiceModel> getInvoice(String id);
  Future<List<PurchaseProductOption>> listProducts({String search = ''});
  Future<PurchaseProductOption> getProduct(String id);
  Future<PurchaseProductOption> updateProduct(
    String id,
    Map<String, dynamic> payload,
  );
  Future<List<ProductMovementModel>> listProductMovements(
    String productId, {
    int perPage = 10,
  });
  Future<PurchaseInvoiceModel> createInvoice(Map<String, dynamic> payload);
  Future<PurchaseInvoiceModel> updateInvoice(
    String id,
    Map<String, dynamic> payload,
  );
  Future<PurchaseInvoiceModel> postInvoice(String id);
  Future<void> deleteInvoice(String id);
  Future<PurchaseInvoiceModel> recordPayment(
    String id,
    Map<String, dynamic> payload,
  );
}

class PurchaseInvoicesRepository implements IPurchaseInvoicesRepository {
  final ApiClient apiClient;

  PurchaseInvoicesRepository({required this.apiClient});

  List<Map<String, dynamic>> _extractList(dynamic data) {
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List).whereType<Map<String, dynamic>>().toList();
    }
    if (data is List) {
      return data.whereType<Map<String, dynamic>>().toList();
    }
    return [];
  }

  Map<String, dynamic> _extractItem(dynamic data) {
    if (data is Map<String, dynamic> && data['data'] is Map<String, dynamic>) {
      return data['data'] as Map<String, dynamic>;
    }
    if (data is Map<String, dynamic>) {
      return data;
    }
    return {};
  }

  @override
  Future<List<PurchaseInvoiceModel>> listInvoices({
    String search = '',
    String? status,
    String? paymentStatus,
  }) async {
    final query = <String, dynamic>{};
    if (search.trim().isNotEmpty) query['search'] = search.trim();
    if (status != null && status.isNotEmpty) query['status'] = status;
    if (paymentStatus != null && paymentStatus.isNotEmpty) {
      query['payment_status'] = paymentStatus;
    }

    final response = await apiClient.get<dynamic>(
      '/api/v1/purchases',
      queryParameters: query.isEmpty ? null : query,
    );
    return _extractList(response.data)
        .map(PurchaseInvoiceModel.fromJson)
        .toList();
  }

  @override
  Future<PurchaseInvoiceModel> getInvoice(String id) async {
    final response = await apiClient.get<dynamic>('/api/v1/purchases/$id');
    return PurchaseInvoiceModel.fromJson(_extractItem(response.data));
  }

  @override
  Future<List<PurchaseProductOption>> listProducts({String search = ''}) async {
    final response = await apiClient.get<dynamic>(
      '/api/v1/inventory/products',
      queryParameters:
          search.trim().isEmpty ? null : {'search': search.trim()},
    );
    return _extractList(response.data)
        .map(PurchaseProductOption.fromJson)
        .toList();
  }

  @override
  Future<PurchaseProductOption> getProduct(String id) async {
    final response = await apiClient.get<dynamic>(
      '/api/v1/inventory/products/$id',
    );
    return PurchaseProductOption.fromJson(_extractItem(response.data));
  }

  @override
  Future<PurchaseProductOption> updateProduct(
    String id,
    Map<String, dynamic> payload,
  ) async {
    final response = await apiClient.put<dynamic>(
      '/api/v1/inventory/products/$id',
      data: payload,
    );
    return PurchaseProductOption.fromJson(_extractItem(response.data));
  }

  @override
  Future<List<ProductMovementModel>> listProductMovements(
    String productId, {
    int perPage = 10,
  }) async {
    final response = await apiClient.get<dynamic>(
      '/api/v1/inventory/movements',
      queryParameters: {
        'product_id': productId,
        'per_page': perPage,
      },
    );
    return _extractList(response.data)
        .map(ProductMovementModel.fromJson)
        .toList();
  }

  @override
  Future<PurchaseInvoiceModel> createInvoice(
    Map<String, dynamic> payload,
  ) async {
    final response = await apiClient.post<dynamic>(
      '/api/v1/purchases',
      data: payload,
    );
    return PurchaseInvoiceModel.fromJson(_extractItem(response.data));
  }

  @override
  Future<PurchaseInvoiceModel> updateInvoice(
    String id,
    Map<String, dynamic> payload,
  ) async {
    final response = await apiClient.put<dynamic>(
      '/api/v1/purchases/$id',
      data: payload,
    );
    return PurchaseInvoiceModel.fromJson(_extractItem(response.data));
  }

  @override
  Future<PurchaseInvoiceModel> postInvoice(String id) async {
    final response = await apiClient.post<dynamic>(
      '/api/v1/purchases/$id/post',
    );
    return PurchaseInvoiceModel.fromJson(_extractItem(response.data));
  }

  @override
  Future<void> deleteInvoice(String id) async {
    await apiClient.delete<dynamic>('/api/v1/purchases/$id');
  }

  @override
  Future<PurchaseInvoiceModel> recordPayment(
    String id,
    Map<String, dynamic> payload,
  ) async {
    final response = await apiClient.post<dynamic>(
      '/api/v1/purchases/$id/payments',
      data: payload,
    );
    return PurchaseInvoiceModel.fromJson(_extractItem(response.data));
  }
}
