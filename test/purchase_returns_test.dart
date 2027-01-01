import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/billing_foundations_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/purchase_invoices_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/purchase_returns_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/purchase_return_detail_screen.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/purchase_return_form_screen.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/purchase_returns_screen.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

class _FakePurchaseReturnsRepo implements IPurchaseReturnsRepository {
  List<PurchaseReturnModel> returns = [
    const PurchaseReturnModel(
      id: 'ret-1',
      returnNumber: 'PRET-2027-0001',
      returnType: 'purchase',
      returnMode: 'invoice_linked',
      purchaseInvoiceId: 'pinv-1',
      purchaseInvoiceNumber: 'PINV-2027-0001',
      supplierId: 'sup-1',
      supplierName: 'VetSupply Co.',
      returnDate: '2027-01-01',
      status: 'posted',
      subtotal: 400.0,
      discountAmount: 0.0,
      taxAmount: 0.0,
      totalAmount: 400.0,
      creditAppliedAmount: 100.0,
      refundableAmount: 300.0,
      paidAmount: 0.0,
      remainingAmount: 300.0,
      paymentStatus: 'unpaid',
      itemsCount: 1,
      items: [
        PurchaseReturnItemModel(
          id: 'item-1',
          productName: 'Amoxicillin 100ml',
          batchNumber: 'B1',
          containersCount: 2,
          unitPrice: 200.0,
          lineSubtotal: 400.0,
          lineTotal: 400.0,
        ),
      ],
    ),
  ];

  @override
  Future<List<PurchaseReturnModel>> listReturns({
    String search = '',
    String? supplierId,
    String? returnMode,
    String? status,
    String? paymentStatus,
    String? purchaseInvoiceId,
  }) async =>
      returns;

  @override
  Future<PurchaseReturnModel> getReturn(String id) async =>
      returns.firstWhere((r) => r.id == id);

  @override
  Future<ReturnableInvoiceData> getReturnableInvoiceItems(
    String purchaseInvoiceId,
  ) async =>
      const ReturnableInvoiceData(
        purchaseInvoiceId: 'pinv-1',
        invoiceNumber: 'PINV-2027-0001',
        supplierId: 'sup-1',
        supplierName: 'VetSupply Co.',
        remainingAmount: 500.0,
        items: [
          ReturnableInvoiceItemModel(
            purchaseInvoiceItemId: 'pi-item-1',
            productId: 'prod-1',
            productName: 'Amoxicillin 100ml',
            baseUnit: 'ml',
            batchNumber: 'B1',
            purchasedContainers: 5,
            previouslyReturnedContainers: 1,
            remainingInvoiceContainers: 4,
            availableSealedContainers: 3,
            maxReturnableContainers: 3,
            unitPrice: 200.0,
          ),
        ],
      );

  @override
  Future<List<ReturnableBatchOption>> listReturnableBatches({
    String? productId,
  }) async =>
      const [
        ReturnableBatchOption(
          id: 'batch-1',
          productId: 'prod-1',
          productName: 'Amoxicillin 100ml',
          baseUnit: 'ml',
          batchNumber: 'B1',
          sealedContainersCount: 3,
          unitCostPerContainer: 200.0,
        ),
      ];

  @override
  Future<PurchaseReturnModel> createReturn(Map<String, dynamic> payload) async =>
      returns.first;

  @override
  Future<PurchaseReturnModel> updateReturn(
    String id,
    Map<String, dynamic> payload,
  ) async =>
      returns.first;

  @override
  Future<void> deleteReturn(String id) async {}

  @override
  Future<PurchaseReturnModel> postReturn(
    String id, {
    Map<String, dynamic>? paymentOptions,
  }) async =>
      returns.first;

  @override
  Future<PurchaseReturnModel> recordRefund(
    String id,
    Map<String, dynamic> payload,
  ) async =>
      returns.first;
}

class _FakePurchasesRepo implements IPurchaseInvoicesRepository {
  @override
  Future<List<PurchaseInvoiceModel>> listInvoices({
    String search = '',
    String? status,
    String? paymentStatus,
  }) async =>
      const [
        PurchaseInvoiceModel(
          id: 'pinv-1',
          invoiceNumber: 'PINV-2027-0001',
          supplierId: 'sup-1',
          supplierName: 'VetSupply Co.',
          invoiceDate: '2027-01-01',
          status: 'posted',
          subtotal: 1000.0,
          discountValue: 0.0,
          discountAmount: 0.0,
          taxAmount: 0.0,
          totalAmount: 1000.0,
          paidAmount: 500.0,
          remainingAmount: 500.0,
          paymentStatus: 'partial',
          itemsCount: 1,
        ),
      ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeFoundationsRepo implements IBillingFoundationsRepository {
  @override
  Future<List<SupplierItem>> fetchSuppliers({String? search}) async =>
      const [SupplierItem(id: 'sup-1', name: 'VetSupply Co.')];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _wrap(Widget child) {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: child,
  );
}

void main() {
  test('PurchaseReturnModel parses credit offset and refundable fields', () {
    final model = PurchaseReturnModel.fromJson({
      'id': 'r1',
      'return_number': 'PRET-2027-0001',
      'return_type': 'purchase',
      'return_mode': 'invoice_linked',
      'supplier_name': 'VetSupply',
      'return_date': '2027-01-01',
      'status': 'posted',
      'subtotal': '400.00',
      'discount_amount': '0.00',
      'tax_amount': '0.00',
      'total_amount': '400.00',
      'credit_applied_amount': '100.00',
      'refundable_amount': '300.00',
      'paid_amount': '50.00',
      'remaining_amount': '250.00',
      'payment_status': 'partial',
      'items_count': 1,
    });

    expect(model.isPosted, isTrue);
    expect(model.isInvoiceLinked, isTrue);
    expect(model.creditAppliedAmount, 100.0);
    expect(model.refundableAmount, 300.0);
    expect(model.remainingAmount, 250.0);
  });

  testWidgets('PurchaseReturnsScreen renders return list', (tester) async {
    await tester.pumpWidget(
      _wrap(
        PurchaseReturnsScreen(
          repository: _FakePurchaseReturnsRepo(),
          canManageBilling: true,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('PRET-2027-0001'), findsOneWidget);
    expect(find.text('400.00'), findsOneWidget);
  });

  testWidgets('PurchaseReturnDetailScreen displays credit and refund summary', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        PurchaseReturnDetailScreen(
          returnId: 'ret-1',
          repository: _FakePurchaseReturnsRepo(),
          canManageBilling: true,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('PRET-2027-0001'), findsNWidgets(2));
    expect(find.text('100.00'), findsOneWidget);
    expect(find.text('300.00'), findsNWidgets(2));
    expect(find.text('Record Refund'), findsOneWidget);
  });

  testWidgets('PurchaseReturnFormScreen loads returnable invoice items', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        PurchaseReturnFormScreen(
          initialPurchaseInvoiceId: 'pinv-1',
          returnsRepository: _FakePurchaseReturnsRepo(),
          purchasesRepository: _FakePurchasesRepo(),
          foundationsRepository: _FakeFoundationsRepo(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Amoxicillin 100ml'), findsOneWidget);
  });
}
