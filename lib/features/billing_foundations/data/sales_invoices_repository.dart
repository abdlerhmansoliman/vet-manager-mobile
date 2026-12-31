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

class SalesClientOption {
  final String id;
  final String name;
  final String? phone;

  const SalesClientOption({
    required this.id,
    required this.name,
    this.phone,
  });

  factory SalesClientOption.fromJson(Map<String, dynamic> json) {
    return SalesClientOption(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      phone: json['phone_primary']?.toString() ?? json['phone']?.toString(),
    );
  }
}

class SalesServiceOption {
  final String id;
  final String name;
  final String? code;
  final double defaultPrice;
  final String? taxId;
  final String? taxName;
  final String taxType;
  final double taxRate;

  const SalesServiceOption({
    required this.id,
    required this.name,
    this.code,
    required this.defaultPrice,
    this.taxId,
    this.taxName,
    this.taxType = 'percentage',
    this.taxRate = 0.0,
  });

  factory SalesServiceOption.fromJson(Map<String, dynamic> json) {
    return SalesServiceOption(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      code: json['code']?.toString(),
      defaultPrice: _toDouble(json['default_price']),
      taxId: json['tax_id']?.toString(),
      taxName: json['tax_name']?.toString(),
      taxType: (json['tax_type'] ?? 'percentage').toString(),
      taxRate: _toDouble(json['tax_rate']),
    );
  }
}

class UnbilledCaseSummaryModel {
  final String id;
  final String caseNumber;
  final String? chiefComplaint;
  final String? patientId;
  final String? patientName;
  final String? clientId;
  final String? clientName;
  final int unbilledDosesCount;
  final int unbilledTasksCount;
  final int unbilledItemsCount;

  const UnbilledCaseSummaryModel({
    required this.id,
    required this.caseNumber,
    this.chiefComplaint,
    this.patientId,
    this.patientName,
    this.clientId,
    this.clientName,
    required this.unbilledDosesCount,
    required this.unbilledTasksCount,
    required this.unbilledItemsCount,
  });

  factory UnbilledCaseSummaryModel.fromJson(Map<String, dynamic> json) {
    return UnbilledCaseSummaryModel(
      id: (json['id'] ?? '').toString(),
      caseNumber: (json['case_number'] ?? '').toString(),
      chiefComplaint: json['chief_complaint']?.toString(),
      patientId: json['patient_id']?.toString(),
      patientName: json['patient_name']?.toString(),
      clientId: json['client_id']?.toString(),
      clientName: json['client_name']?.toString(),
      unbilledDosesCount: _toInt(json['unbilled_doses_count']),
      unbilledTasksCount: _toInt(json['unbilled_tasks_count']),
      unbilledItemsCount: _toInt(json['unbilled_items_count']),
    );
  }
}

class SalesInvoiceItemModel {
  final String? id;
  final String itemType;
  final String? billableType;
  final String? billableId;
  final List<String> billableIds;
  final String? productId;
  final String? clinicServiceId;
  final String description;
  final double quantity;
  final String? unitLabel;
  final double unitPrice;
  final String? taxId;
  final String? taxName;
  final String taxType;
  final double taxRate;
  final double taxAmount;
  final double lineSubtotal;
  final double lineTotal;
  final bool deductsInventory;

  const SalesInvoiceItemModel({
    this.id,
    required this.itemType,
    this.billableType,
    this.billableId,
    this.billableIds = const [],
    this.productId,
    this.clinicServiceId,
    required this.description,
    required this.quantity,
    this.unitLabel,
    required this.unitPrice,
    this.taxId,
    this.taxName,
    this.taxType = 'percentage',
    this.taxRate = 0.0,
    this.taxAmount = 0.0,
    this.lineSubtotal = 0.0,
    this.lineTotal = 0.0,
    this.deductsInventory = false,
  });

  factory SalesInvoiceItemModel.fromJson(Map<String, dynamic> json) {
    final rawBillableIds = json['billable_ids'];
    final parsedBillableIds = rawBillableIds is List
        ? rawBillableIds.map((e) => e.toString()).where((e) => e.isNotEmpty).toList()
        : (json['billable_id'] != null ? [json['billable_id'].toString()] : <String>[]);

    return SalesInvoiceItemModel(
      id: json['id']?.toString(),
      itemType: (json['item_type'] ?? 'service').toString(),
      billableType: json['billable_type']?.toString(),
      billableId: json['billable_id']?.toString(),
      billableIds: parsedBillableIds,
      productId: json['product_id']?.toString(),
      clinicServiceId: json['clinic_service_id']?.toString(),
      description: (json['description'] ?? '').toString(),
      quantity: _toDouble(json['quantity']),
      unitLabel: json['unit_label']?.toString(),
      unitPrice: _toDouble(json['unit_price']),
      taxId: json['tax_id']?.toString(),
      taxName: json['tax_name']?.toString(),
      taxType: (json['tax_type'] ?? 'percentage').toString(),
      taxRate: _toDouble(json['tax_rate']),
      taxAmount: _toDouble(json['tax_amount']),
      lineSubtotal: _toDouble(json['line_subtotal']),
      lineTotal: _toDouble(json['line_total']),
      deductsInventory: json['deducts_inventory'] == true,
    );
  }
}

class SalesPaymentModel {
  final String id;
  final double amount;
  final String paymentDate;
  final String paymentMethod;
  final String? referenceNumber;
  final String? notes;
  final String? recordedByName;

  const SalesPaymentModel({
    required this.id,
    required this.amount,
    required this.paymentDate,
    required this.paymentMethod,
    this.referenceNumber,
    this.notes,
    this.recordedByName,
  });

  factory SalesPaymentModel.fromJson(Map<String, dynamic> json) {
    return SalesPaymentModel(
      id: (json['id'] ?? '').toString(),
      amount: _toDouble(json['amount']),
      paymentDate: (json['payment_date'] ?? '').toString(),
      paymentMethod: (json['payment_method'] ?? 'cash').toString(),
      referenceNumber: json['reference_number']?.toString(),
      notes: json['notes']?.toString(),
      recordedByName: json['recorded_by_name']?.toString(),
    );
  }
}

class SalesInvoiceModel {
  final String id;
  final String invoiceNumber;
  final String saleType;
  final String? clientId;
  final String? clientName;
  final String? customerName;
  final String? customerPhone;
  final String? displayCustomerName;
  final String? patientId;
  final String? patientName;
  final String? caseId;
  final String? caseNumber;
  final String invoiceDate;
  final String? dueDate;
  final String status;
  final double subtotal;
  final String? discountId;
  final String? discountType;
  final double discountValue;
  final double discountAmount;
  final double taxAmount;
  final double totalAmount;
  final double paidAmount;
  final double remainingAmount;
  final String paymentStatus;
  final String? notes;
  final int itemsCount;
  final List<SalesInvoiceItemModel> items;
  final List<SalesPaymentModel> payments;

  const SalesInvoiceModel({
    required this.id,
    required this.invoiceNumber,
    this.saleType = 'clinical',
    this.clientId,
    this.clientName,
    this.customerName,
    this.customerPhone,
    this.displayCustomerName,
    this.patientId,
    this.patientName,
    this.caseId,
    this.caseNumber,
    required this.invoiceDate,
    this.dueDate,
    required this.status,
    required this.subtotal,
    this.discountId,
    this.discountType,
    required this.discountValue,
    required this.discountAmount,
    required this.taxAmount,
    required this.totalAmount,
    required this.paidAmount,
    required this.remainingAmount,
    required this.paymentStatus,
    this.notes,
    this.itemsCount = 0,
    this.items = const [],
    this.payments = const [],
  });

  bool get isDraft => status == 'draft';
  bool get isPosted => status == 'posted';
  bool get isPharmacy => saleType == 'pharmacy';

  String get effectiveCustomerName =>
      displayCustomerName ?? clientName ?? customerName ?? '';

  factory SalesInvoiceModel.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'];
    final parsedItems = rawItems is List
        ? rawItems
            .whereType<Map<dynamic, dynamic>>()
            .map((e) => SalesInvoiceItemModel.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : <SalesInvoiceItemModel>[];

    final rawPayments = json['payments'];
    final parsedPayments = rawPayments is List
        ? rawPayments
            .whereType<Map<dynamic, dynamic>>()
            .map((e) => SalesPaymentModel.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : <SalesPaymentModel>[];

    return SalesInvoiceModel(
      id: (json['id'] ?? '').toString(),
      invoiceNumber: (json['invoice_number'] ?? '').toString(),
      saleType: (json['sale_type'] ?? 'clinical').toString(),
      clientId: json['client_id']?.toString(),
      clientName: json['client_name']?.toString(),
      customerName: json['customer_name']?.toString(),
      customerPhone: json['customer_phone']?.toString(),
      displayCustomerName: json['display_customer_name']?.toString(),
      patientId: json['patient_id']?.toString(),
      patientName: json['patient_name']?.toString(),
      caseId: json['case_id']?.toString(),
      caseNumber: json['case_number']?.toString(),
      invoiceDate: (json['invoice_date'] ?? '').toString(),
      dueDate: json['due_date']?.toString(),
      status: (json['status'] ?? 'draft').toString(),
      subtotal: _toDouble(json['subtotal']),
      discountId: json['discount_id']?.toString(),
      discountType: json['discount_type']?.toString(),
      discountValue: _toDouble(json['discount_value']),
      discountAmount: _toDouble(json['discount_amount']),
      taxAmount: _toDouble(json['tax_amount']),
      totalAmount: _toDouble(json['total_amount']),
      paidAmount: _toDouble(json['paid_amount']),
      remainingAmount: _toDouble(json['remaining_amount']),
      paymentStatus: (json['payment_status'] ?? 'unpaid').toString(),
      notes: json['notes']?.toString(),
      itemsCount: _toInt(json['items_count'] ?? parsedItems.length),
      items: parsedItems,
      payments: parsedPayments,
    );
  }
}

class UnbilledCaseItemsResponse {
  final String? clientId;
  final String? patientId;
  final List<SalesInvoiceItemModel> items;

  const UnbilledCaseItemsResponse({
    this.clientId,
    this.patientId,
    required this.items,
  });
}

abstract class ISalesInvoicesRepository {
  Future<List<SalesInvoiceModel>> listInvoices({
    String search = '',
    String? saleType,
    String? status,
    String? paymentStatus,
    String? caseId,
  });

  Future<List<UnbilledCaseSummaryModel>> listUnbilledCases();

  Future<UnbilledCaseItemsResponse> getUnbilledCaseItems(String caseId);

  Future<SalesInvoiceModel> getInvoice(String id);

  Future<List<SalesClientOption>> listClients();

  Future<List<SalesServiceOption>> listServices();

  Future<SalesInvoiceModel> createInvoice(Map<String, dynamic> payload);

  Future<SalesInvoiceModel> updateInvoice(String id, Map<String, dynamic> payload);

  Future<SalesInvoiceModel> postInvoice(String id, {Map<String, dynamic>? payload});

  Future<void> deleteInvoice(String id);

  Future<SalesInvoiceModel> recordPayment(String id, Map<String, dynamic> payload);
}

class SalesInvoicesRepository implements ISalesInvoicesRepository {
  final ApiClient apiClient;

  const SalesInvoicesRepository({required this.apiClient});

  List<Map<String, dynamic>> _extractList(dynamic raw) {
    if (raw is Map && raw['data'] is List) {
      return (raw['data'] as List)
          .whereType<Map<dynamic, dynamic>>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }
    if (raw is List) {
      return raw
          .whereType<Map<dynamic, dynamic>>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }
    return const [];
  }

  Map<String, dynamic> _extractItem(dynamic raw) {
    if (raw is Map && raw['invoice'] is Map) {
      return Map<String, dynamic>.from(raw['invoice'] as Map);
    }
    if (raw is Map && raw['data'] is Map) {
      return Map<String, dynamic>.from(raw['data'] as Map);
    }
    if (raw is Map) return Map<String, dynamic>.from(raw);
    return const {};
  }

  @override
  Future<List<SalesInvoiceModel>> listInvoices({
    String search = '',
    String? saleType,
    String? status,
    String? paymentStatus,
    String? caseId,
  }) async {
    final query = <String, dynamic>{};
    if (search.trim().isNotEmpty) query['search'] = search.trim();
    if (saleType != null && saleType.isNotEmpty) query['sale_type'] = saleType;
    if (status != null && status.isNotEmpty) query['status'] = status;
    if (paymentStatus != null && paymentStatus.isNotEmpty) {
      query['payment_status'] = paymentStatus;
    }
    if (caseId != null && caseId.isNotEmpty) query['case_id'] = caseId;

    final response = await apiClient.get<dynamic>(
      '/api/v1/sales',
      queryParameters: query.isEmpty ? null : query,
    );
    return _extractList(response.data).map(SalesInvoiceModel.fromJson).toList();
  }

  @override
  Future<List<UnbilledCaseSummaryModel>> listUnbilledCases() async {
    final response = await apiClient.get<dynamic>('/api/v1/sales/unbilled-cases');
    return _extractList(response.data)
        .map(UnbilledCaseSummaryModel.fromJson)
        .toList();
  }

  @override
  Future<UnbilledCaseItemsResponse> getUnbilledCaseItems(String caseId) async {
    final response = await apiClient.get<dynamic>(
      '/api/v1/sales/cases/$caseId/unbilled-items',
    );
    final raw = response.data;
    String? clientId;
    String? patientId;
    if (raw is Map<dynamic, dynamic> && raw['case'] is Map<dynamic, dynamic>) {
      final c = raw['case'] as Map<dynamic, dynamic>;
      clientId = c['client_id']?.toString();
      patientId = c['patient_id']?.toString();
    }
    return UnbilledCaseItemsResponse(
      clientId: clientId,
      patientId: patientId,
      items: _extractList(raw).map(SalesInvoiceItemModel.fromJson).toList(),
    );
  }

  @override
  Future<SalesInvoiceModel> getInvoice(String id) async {
    final response = await apiClient.get<dynamic>('/api/v1/sales/$id');
    return SalesInvoiceModel.fromJson(_extractItem(response.data));
  }

  @override
  Future<List<SalesClientOption>> listClients() async {
    final response = await apiClient.get<dynamic>('/api/v1/clients');
    return _extractList(response.data).map(SalesClientOption.fromJson).toList();
  }

  @override
  Future<List<SalesServiceOption>> listServices() async {
    final response = await apiClient.get<dynamic>('/api/v1/clinic-services');
    return _extractList(response.data).map(SalesServiceOption.fromJson).toList();
  }

  @override
  Future<SalesInvoiceModel> createInvoice(Map<String, dynamic> payload) async {
    final response = await apiClient.post<dynamic>('/api/v1/sales', data: payload);
    return SalesInvoiceModel.fromJson(_extractItem(response.data));
  }

  @override
  Future<SalesInvoiceModel> updateInvoice(String id, Map<String, dynamic> payload) async {
    final response = await apiClient.put<dynamic>('/api/v1/sales/$id', data: payload);
    return SalesInvoiceModel.fromJson(_extractItem(response.data));
  }

  @override
  Future<SalesInvoiceModel> postInvoice(String id, {Map<String, dynamic>? payload}) async {
    final response = await apiClient.post<dynamic>(
      '/api/v1/sales/$id/post',
      data: payload,
    );
    return SalesInvoiceModel.fromJson(_extractItem(response.data));
  }

  @override
  Future<void> deleteInvoice(String id) async {
    await apiClient.delete<dynamic>('/api/v1/sales/$id');
  }

  @override
  Future<SalesInvoiceModel> recordPayment(String id, Map<String, dynamic> payload) async {
    final response = await apiClient.post<dynamic>(
      '/api/v1/sales/$id/payments',
      data: payload,
    );
    return SalesInvoiceModel.fromJson(_extractItem(response.data));
  }
}
