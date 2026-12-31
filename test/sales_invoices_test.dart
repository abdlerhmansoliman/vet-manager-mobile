import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/billing_foundations_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/purchase_invoices_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/sales_invoices_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/sales_detail_screen.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/sales_form_screen.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/sales_screen.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

class _FakeSalesRepo implements ISalesInvoicesRepository {
  @override
  Future<SalesInvoiceModel> createInvoice(Map<String, dynamic> payload) async => _sampleInvoice();

  @override
  Future<void> deleteInvoice(String id) async {}

  @override
  Future<SalesInvoiceModel> getInvoice(String id) async => _sampleInvoice();

  @override
  Future<UnbilledCaseItemsResponse> getUnbilledCaseItems(String caseId) async =>
      const UnbilledCaseItemsResponse(clientId: 'c1', patientId: 'p1', items: []);

  @override
  Future<List<SalesClientOption>> listClients() async => const [];

  @override
  Future<List<SalesInvoiceModel>> listInvoices({
    String search = '',
    String? saleType,
    String? status,
    String? paymentStatus,
    String? caseId,
  }) async {
    final list = [
      _sampleInvoice(),
      const SalesInvoiceModel(
        id: 'inv-pharm-1',
        invoiceNumber: 'SINV-2026-0002',
        saleType: 'pharmacy',
        clientId: null,
        customerName: 'Walk-in OTC',
        customerPhone: '01012345678',
        displayCustomerName: 'Walk-in OTC',
        invoiceDate: '2026-12-30',
        status: 'posted',
        subtotal: 100,
        discountValue: 0,
        discountAmount: 0,
        taxAmount: 0,
        totalAmount: 100,
        paidAmount: 100,
        remainingAmount: 0,
        paymentStatus: 'paid',
      ),
    ];
    if (saleType != null && saleType.isNotEmpty) {
      return list.where((i) => i.saleType == saleType).toList();
    }
    return list;
  }

  @override
  Future<List<SalesServiceOption>> listServices() async => const [];

  @override
  Future<List<UnbilledCaseSummaryModel>> listUnbilledCases() async => const [
        UnbilledCaseSummaryModel(
          id: 'case-1',
          caseNumber: 'C-2026-0001',
          patientName: 'Max',
          clientName: 'John',
          unbilledDosesCount: 1,
          unbilledTasksCount: 1,
          unbilledItemsCount: 2,
        ),
      ];

  @override
  Future<SalesInvoiceModel> postInvoice(String id, {Map<String, dynamic>? payload}) async =>
      _sampleInvoice(status: 'posted', paymentStatus: 'paid', paidAmount: 150);

  @override
  Future<SalesInvoiceModel> recordPayment(String id, Map<String, dynamic> payload) async =>
      _sampleInvoice(status: 'posted', paymentStatus: 'paid', paidAmount: 150);

  @override
  Future<SalesInvoiceModel> updateInvoice(String id, Map<String, dynamic> payload) async =>
      _sampleInvoice();

  SalesInvoiceModel _sampleInvoice({
    String status = 'draft',
    String paymentStatus = 'unpaid',
    double paidAmount = 0,
  }) {
    return SalesInvoiceModel(
      id: 'inv-1',
      invoiceNumber: 'SINV-2026-0001',
      clientId: 'c1',
      clientName: 'John Doe',
      patientName: 'Max',
      caseNumber: 'C-2026-0001',
      invoiceDate: '2026-12-28',
      status: status,
      subtotal: 150,
      discountValue: 0,
      discountAmount: 0,
      taxAmount: 0,
      totalAmount: 150,
      paidAmount: paidAmount,
      remainingAmount: 150 - paidAmount,
      paymentStatus: paymentStatus,
      items: const [
        SalesInvoiceItemModel(
          id: 'item-1',
          itemType: 'service',
          description: 'Clinical Check',
          quantity: 1,
          unitLabel: 'service',
          unitPrice: 150,
          lineSubtotal: 150,
          lineTotal: 150,
        ),
      ],
    );
  }
}

Widget _wrap(Widget child) {
  return MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: const [Locale('en'), Locale('ar')],
    home: child,
  );
}

void main() {
  test('SalesInvoiceModel parses JSON cleanly', () {
    final model = SalesInvoiceModel.fromJson({
      'id': 'inv-1',
      'invoice_number': 'SINV-2026-0001',
      'client_id': 'c1',
      'client_name': 'Alice',
      'invoice_date': '2026-12-28',
      'status': 'posted',
      'subtotal': '100.00',
      'discount_value': '0.00',
      'discount_amount': '0.00',
      'tax_amount': '14.00',
      'total_amount': '114.00',
      'paid_amount': '114.00',
      'remaining_amount': '0.00',
      'payment_status': 'paid',
      'items': [
        {
          'id': 'it-1',
          'item_type': 'pharmacy_product',
          'description': 'Amoxicillin',
          'quantity': '2',
          'unit_label': 'box',
          'unit_price': '50.00',
          'tax_rate': '14.00',
          'tax_amount': '14.00',
          'line_subtotal': '100.00',
          'line_total': '114.00',
          'deducts_inventory': true,
          'billable_ids': ['d1', 'd2', 'd3', 'd4'],
        },
      ],
    });

    expect(model.isPosted, isTrue);
    expect(model.totalAmount, 114.0);
    expect(model.items.single.deductsInventory, isTrue);
    expect(model.items.single.billableIds, ['d1', 'd2', 'd3', 'd4']);
  });

  testWidgets('SalesScreen renders invoices and pending cases tabs', (tester) async {
    await tester.pumpWidget(_wrap(SalesScreen(repository: _FakeSalesRepo(), canManageBilling: true)));
    await tester.pumpAndSettle();

    expect(find.text('SINV-2026-0001'), findsOneWidget);
    expect(find.text('Pending Cases (1)'), findsOneWidget);
  });

  testWidgets('SalesDetailScreen renders draft invoice and posts it', (tester) async {
    await tester.pumpWidget(_wrap(SalesDetailScreen(
      invoiceId: 'inv-1',
      repository: _FakeSalesRepo(),
      canManageBilling: true,
    )));
    await tester.pumpAndSettle();

    expect(find.text('SINV-2026-0001'), findsOneWidget);
    expect(find.text('Clinical Check'), findsOneWidget);

    await tester.tap(find.text('Post Invoice'));
    await tester.pumpAndSettle();
    expect(find.text('Record Payment'), findsNothing);
  });

  test('SalesInvoiceModel parses pharmacy walk-in fields', () {
    final model = SalesInvoiceModel.fromJson({
      'id': 'inv-p',
      'invoice_number': 'SINV-2026-0099',
      'sale_type': 'pharmacy',
      'client_id': null,
      'customer_name': 'Ahmed Walk-in',
      'customer_phone': '01099887766',
      'display_customer_name': 'Ahmed Walk-in',
      'invoice_date': '2026-12-30',
      'status': 'posted',
      'subtotal': '200.00',
      'discount_value': '0.00',
      'discount_amount': '0.00',
      'tax_amount': '0.00',
      'total_amount': '200.00',
      'paid_amount': '200.00',
      'remaining_amount': '0.00',
      'payment_status': 'paid',
    });

    expect(model.isPharmacy, isTrue);
    expect(model.clientId, isNull);
    expect(model.customerName, 'Ahmed Walk-in');
    expect(model.customerPhone, '01099887766');
    expect(model.effectiveCustomerName, 'Ahmed Walk-in');
  });

  testWidgets('SalesScreen displays Pharmacy badge and walk-in customer name', (tester) async {
    await tester.pumpWidget(_wrap(SalesScreen(repository: _FakeSalesRepo(), canManageBilling: true)));
    await tester.pumpAndSettle();

    expect(find.text('SINV-2026-0002'), findsOneWidget);
    expect(find.textContaining('Walk-in OTC'), findsOneWidget);
    expect(find.text('Pharmacy'), findsWidgets);
  });

  testWidgets('SalesFormScreen pharmacy mode defaults to Walk-in and hides Add Service', (tester) async {
    await tester.pumpWidget(_wrap(SalesFormScreen(
      initialSaleType: 'pharmacy',
      salesRepository: _FakeSalesRepo(),
      foundationsRepository: _StubFoundationsRepo(),
      purchasesRepository: _StubPurchasesRepo(),
    )));
    await tester.pumpAndSettle();

    expect(find.text('Walk-in Customer'), findsWidgets);
    expect(find.text('Registered Client'), findsOneWidget);
    expect(find.text('Add Service'), findsNothing);
    expect(find.text('Add Medicine'), findsOneWidget);
  });
}

class _StubFoundationsRepo implements IBillingFoundationsRepository {
  @override
  Future<List<TaxItem>> fetchTaxes({String? scope, bool? activeOnly}) async => const [];

  @override
  Future<List<DiscountItem>> fetchDiscounts({String? scope, bool? activeOnly}) async => const [];

  @override
  Future<void> archiveDiscount(String id) async {}

  @override
  Future<void> archiveSupplier(String id) async {}

  @override
  Future<void> archiveTax(String id) async {}

  @override
  Future<DiscountItem> createDiscount({required String name, String type = 'percentage', required double value, String scope = 'both', bool isActive = true}) async => throw UnimplementedError();

  @override
  Future<SupplierItem> createSupplier({required String name, String? contactPerson, String? phone, String? email, String? address, String? taxNumber, String? notes}) async => throw UnimplementedError();

  @override
  Future<TaxItem> createTax({required String name, String type = 'percentage', required double rate, String scope = 'both', bool isActive = true}) async => throw UnimplementedError();

  @override
  Future<List<SupplierItem>> fetchSuppliers({String? search}) async => const [];

  @override
  Future<DiscountItem> updateDiscount({required String id, required String name, String type = 'percentage', required double value, required String scope, required bool isActive}) async => throw UnimplementedError();

  @override
  Future<SupplierItem> updateSupplier({required String id, required String name, String? contactPerson, String? phone, String? email, String? address, String? taxNumber, String? notes}) async => throw UnimplementedError();

  @override
  Future<TaxItem> updateTax({required String id, required String name, String type = 'percentage', required double rate, required String scope, required bool isActive}) async => throw UnimplementedError();
}

class _StubPurchasesRepo implements IPurchaseInvoicesRepository {
  @override
  Future<List<PurchaseProductOption>> listProducts({String search = ''}) async => const [];

  @override
  Future<PurchaseProductOption> getProduct(String id) async => throw UnimplementedError();

  @override
  Future<List<ProductMovementModel>> listProductMovements(String id, {int perPage = 20}) async => const [];

  @override
  Future<PurchaseProductOption> updateProduct(String id, Map<String, dynamic> payload) async => throw UnimplementedError();

  @override
  Future<PurchaseInvoiceModel> createInvoice(Map<String, dynamic> payload) async => throw UnimplementedError();

  @override
  Future<void> deleteInvoice(String id) async {}

  @override
  Future<PurchaseInvoiceModel> getInvoice(String id) async => throw UnimplementedError();

  @override
  Future<List<PurchaseInvoiceModel>> listInvoices({String search = '', String? status, String? paymentStatus, String? supplierId}) async => const [];

  @override
  Future<PurchaseInvoiceModel> postInvoice(String id, {Map<String, dynamic>? payload}) async => throw UnimplementedError();

  @override
  Future<PurchaseInvoiceModel> recordPayment(String id, Map<String, dynamic> payload) async => throw UnimplementedError();

  @override
  Future<PurchaseInvoiceModel> updateInvoice(String id, Map<String, dynamic> payload) async => throw UnimplementedError();
}
