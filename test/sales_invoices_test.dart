import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/sales_invoices_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/sales_detail_screen.dart';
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
    String? status,
    String? paymentStatus,
    String? caseId,
  }) async =>
      [_sampleInvoice()];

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
        },
      ],
    });

    expect(model.isPosted, isTrue);
    expect(model.totalAmount, 114.0);
    expect(model.items.single.deductsInventory, isTrue);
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
}
