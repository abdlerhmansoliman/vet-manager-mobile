import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vet_manager_mobile/app/theme/app_theme.dart';
import 'package:vet_manager_mobile/core/utils/positive_number_formatter.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/billing_foundations_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/purchase_invoices_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/product_detail_screen.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/purchase_detail_screen.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/purchase_form_screen.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/purchases_screen.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

class _FakePurchaseInvoicesRepository implements IPurchaseInvoicesRepository {
  List<PurchaseInvoiceModel> invoices = const [];
  PurchaseInvoiceModel? detailInvoice;
  List<PurchaseProductOption> products = const [];
  PurchaseProductOption? detailProduct;
  List<ProductMovementModel> productMovements = const [];
  bool postCalled = false;

  @override
  Future<List<PurchaseInvoiceModel>> listInvoices({
    String search = '',
    String? status,
    String? paymentStatus,
  }) async =>
      invoices;

  @override
  Future<PurchaseInvoiceModel> getInvoice(String id) async => detailInvoice!;

  @override
  Future<List<PurchaseProductOption>> listProducts({String search = ''}) async =>
      products;

  @override
  Future<PurchaseProductOption> getProduct(String id) async => detailProduct!;

  @override
  Future<PurchaseProductOption> updateProduct(
    String id,
    Map<String, dynamic> payload,
  ) async =>
      detailProduct!;

  @override
  Future<List<ProductMovementModel>> listProductMovements(
    String productId, {
    int perPage = 10,
  }) async =>
      productMovements;

  @override
  Future<PurchaseInvoiceModel> createInvoice(
    Map<String, dynamic> payload,
  ) async =>
      detailInvoice!;

  @override
  Future<PurchaseInvoiceModel> updateInvoice(
    String id,
    Map<String, dynamic> payload,
  ) async =>
      detailInvoice!;

  @override
  Future<PurchaseInvoiceModel> postInvoice(String id) async {
    postCalled = true;
    return detailInvoice!;
  }

  @override
  Future<void> deleteInvoice(String id) async {}

  @override
  Future<PurchaseInvoiceModel> recordPayment(
    String id,
    Map<String, dynamic> payload,
  ) async =>
      detailInvoice!;
}

class _FakeBillingRepository implements IBillingFoundationsRepository {
  List<SupplierItem> suppliers = const [];
  List<TaxItem> taxes = const [];
  List<DiscountItem> discounts = const [];

  @override
  Future<List<SupplierItem>> fetchSuppliers({String? search}) async =>
      suppliers;

  @override
  Future<SupplierItem> createSupplier({
    required String name,
    String? contactPerson,
    String? phone,
    String? email,
    String? address,
    String? taxNumber,
    String? notes,
  }) async =>
      throw UnimplementedError();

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
  }) async =>
      throw UnimplementedError();

  @override
  Future<void> archiveSupplier(String id) async {}

  @override
  Future<List<TaxItem>> fetchTaxes({String? scope, bool? activeOnly}) async =>
      taxes;

  @override
  Future<TaxItem> createTax({
    required String name,
    String type = 'percentage',
    required double rate,
    String scope = 'both',
    bool isActive = true,
  }) async =>
      throw UnimplementedError();

  @override
  Future<TaxItem> updateTax({
    required String id,
    required String name,
    String type = 'percentage',
    required double rate,
    required String scope,
    required bool isActive,
  }) async =>
      throw UnimplementedError();

  @override
  Future<void> archiveTax(String id) async {}

  @override
  Future<List<DiscountItem>> fetchDiscounts({
    String? scope,
    bool? activeOnly,
  }) async =>
      discounts;

  @override
  Future<DiscountItem> createDiscount({
    required String name,
    String type = 'percentage',
    required double value,
    String scope = 'both',
    bool isActive = true,
  }) async =>
      throw UnimplementedError();

  @override
  Future<DiscountItem> updateDiscount({
    required String id,
    required String name,
    required String type,
    required double value,
    required String scope,
    required bool isActive,
  }) async =>
      throw UnimplementedError();

  @override
  Future<void> archiveDiscount(String id) async {}
}

Widget _wrapWithL10n(Widget child) {
  return MaterialApp(
    locale: const Locale('en'),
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
  group('Positive number formatters', () {
    test('PositiveDecimalInputFormatter accepts valid decimals and rejects invalid', () {
      final formatter = PositiveDecimalInputFormatter(decimalRange: 2);
      const old = TextEditingValue(text: '12');

      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: '12.34')).text,
        '12.34',
      );
      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: '0.5')).text,
        '0.5',
      );
      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: '-5')).text,
        '12',
      );
      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: '+5')).text,
        '12',
      );
      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: '1e5')).text,
        '12',
      );
      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: '12.3.4')).text,
        '12',
      );
      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: 'abc')).text,
        '12',
      );
      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: '12.123')).text,
        '12',
      );
    });

    test('PositiveIntInputFormatter accepts digits and rejects negatives/decimals', () {
      final formatter = PositiveIntInputFormatter();
      const old = TextEditingValue(text: '12');

      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: '120')).text,
        '120',
      );
      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: '-1')).text,
        '12',
      );
      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: '1.5')).text,
        '12',
      );
      expect(
        formatter.formatEditUpdate(old, const TextEditingValue(text: 'abc')).text,
        '12',
      );
    });
  });

  group('TaxItem.fromJson', () {
    test('parses fixed and percentage tax types', () {
      final fixed = TaxItem.fromJson({
        'id': 'tax-fixed',
        'name': 'Stamp Duty',
        'type': 'fixed',
        'rate': '25.00',
        'scope': 'both',
        'is_active': true,
      });
      expect(fixed.type, 'fixed');
      expect(fixed.rate, 25.0);

      final pct = TaxItem.fromJson({
        'id': 'tax-pct',
        'name': 'VAT',
        'rate': '14.00',
        'scope': 'both',
        'is_active': true,
      });
      expect(pct.type, 'percentage');
      expect(pct.rate, 14.0);
    });
  });

  group('PurchaseInvoiceModel.fromJson', () {
    test('parses invoice, items, payments, and status flags', () {
      final model = PurchaseInvoiceModel.fromJson({
        'id': 'inv-1',
        'invoice_number': 'PI-2026-0001',
        'supplier_id': 'sup-1',
        'supplier_name': 'Al-Fajr Pharma',
        'invoice_date': '2026-12-27',
        'status': 'posted',
        'subtotal': '200.00',
        'discount_amount': '20.00',
        'tax_amount': '25.20',
        'total_amount': '205.20',
        'paid_amount': '100.00',
        'remaining_amount': '105.20',
        'payment_status': 'partial',
        'items': [
          {
            'id': 'it-1',
            'product_id': 'prod-1',
            'product_name': 'Amoxicillin',
            'containers_count': 2,
            'base_quantity_per_container': '100.00',
            'unit_price': '100.00',
            'tax_rate': '14.00',
            'tax_amount': '25.20',
            'line_subtotal': '200.00',
            'line_total': '205.20',
            'batch_number': 'B-101',
            'expiration_date': '2027-12-27',
          }
        ],
        'payments': [
          {
            'id': 'pay-1',
            'amount': '100.00',
            'payment_date': '2026-12-27',
            'payment_method': 'cash',
          }
        ],
      });

      expect(model.isPosted, isTrue);
      expect(model.isDraft, isFalse);
      expect(model.totalAmount, 205.20);
      expect(model.remainingAmount, 105.20);
      expect(model.items.length, 1);
      expect(model.items.first.batchNumber, 'B-101');
      expect(model.payments.length, 1);
      expect(model.payments.first.payableType, 'purchase_invoice');
      expect(model.payments.first.direction, 'out');
    });

    test('PurchaseProductOption.fromJson reads packaging_factor and tax_type', () {
      final product = PurchaseProductOption.fromJson({
        'id': 'prod-1',
        'name': 'Amoxicillin',
        'base_unit': 'ml',
        'packaging_factor': '100.0000',
        'reorder_threshold': '10.0000',
        'default_purchase_price': '50.00',
        'selling_price': '80.00',
        'tax_id': 'tax-1',
        'tax_name': 'Stamp Duty',
        'tax_type': 'fixed',
        'tax_rate': '5.00',
        'total_stock': '5.0000',
      });

      expect(product.defaultBaseQuantity, 100.0);
      expect(product.taxType, 'fixed');
      expect(product.totalStock, 5.0);
    });
  });

  group('Purchase Screens Widgets', () {
    testWidgets('PurchasesScreen renders invoices and respects canManageBilling', (tester) async {
      final repo = _FakePurchaseInvoicesRepository()
        ..invoices = [
          const PurchaseInvoiceModel(
            id: 'inv-1',
            invoiceNumber: 'PI-2026-0001',
            supplierId: 'sup-1',
            supplierName: 'Al-Fajr Pharma',
            invoiceDate: '2026-12-27',
            status: 'posted',
            subtotal: 100,
            discountValue: 0,
            discountAmount: 0,
            taxAmount: 14,
            totalAmount: 114,
            paidAmount: 0,
            remainingAmount: 114,
            paymentStatus: 'unpaid',
            itemsCount: 1,
          ),
        ];

      await tester.pumpWidget(
        _wrapWithL10n(PurchasesScreen(repository: repo, canManageBilling: true)),
      );
      await tester.pumpAndSettle();

      expect(find.text('PI-2026-0001'), findsOneWidget);
      expect(find.text('Al-Fajr Pharma'), findsOneWidget);
      expect(find.byType(FloatingActionButton), findsOneWidget);

      await tester.pumpWidget(
        _wrapWithL10n(PurchasesScreen(repository: repo, canManageBilling: false)),
      );
      await tester.pumpAndSettle();
      expect(find.byType(FloatingActionButton), findsNothing);
    });

    testWidgets('PurchaseFormScreen increments qty on re-select and splits batch', (tester) async {
      final purchaseRepo = _FakePurchaseInvoicesRepository()
        ..products = [
          const PurchaseProductOption(
            id: 'prod-1',
            name: 'Amoxicillin 500mg',
            baseUnit: 'ml',
            defaultBaseQuantity: 100,
            defaultPurchasePrice: 50,
            sellingPrice: 80,
            taxId: 'tax-1',
            taxRate: 14,
          ),
        ];
      final billingRepo = _FakeBillingRepository()
        ..suppliers = [
          const SupplierItem(id: 'sup-1', name: 'MedSupply'),
        ]
        ..taxes = [
          const TaxItem(id: 'tax-1', name: 'VAT', rate: 14, scope: 'both', isActive: true),
        ];

      await tester.pumpWidget(
        _wrapWithL10n(
          PurchaseFormScreen(
            purchaseRepository: purchaseRepo,
            billingRepository: billingRepo,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Add Amoxicillin first time
      await tester.tap(find.text('Add Medication'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Amoxicillin 500mg'));
      await tester.pumpAndSettle();

      expect(find.text('Amoxicillin 500mg'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);

      // Select Amoxicillin second time -> quantity increments 1 -> 2
      await tester.tap(find.text('Add Medication'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Amoxicillin 500mg').last);
      await tester.pumpAndSettle();

      expect(find.text('2'), findsOneWidget);

      // Split batch adds a second row for the same product
      await tester.tap(find.text('+ Split Batch'));
      await tester.pumpAndSettle();
      expect(find.text('Amoxicillin 500mg'), findsNWidgets(2));
    });

    testWidgets('PurchaseDetailScreen shows Post on draft and Record Payment on posted', (tester) async {
      final repo = _FakePurchaseInvoicesRepository()
        ..detailInvoice = const PurchaseInvoiceModel(
          id: 'inv-1',
          invoiceNumber: 'PI-2026-0001',
          supplierId: 'sup-1',
          supplierName: 'Al-Fajr Pharma',
          invoiceDate: '2026-12-27',
          status: 'draft',
          subtotal: 100,
          discountValue: 0,
          discountAmount: 0,
          taxAmount: 14,
          totalAmount: 114,
          paidAmount: 0,
          remainingAmount: 114,
          paymentStatus: 'unpaid',
          itemsCount: 1,
        );

      await tester.pumpWidget(
        _wrapWithL10n(
          PurchaseDetailScreen(
            invoiceId: 'inv-1',
            repository: repo,
            canManageBilling: true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Post & Receive Stock'), findsOneWidget);
      expect(find.text('Record Payment'), findsNothing);

      repo.detailInvoice = const PurchaseInvoiceModel(
        id: 'inv-2',
        invoiceNumber: 'PI-2026-0002',
        supplierId: 'sup-1',
        supplierName: 'Al-Fajr Pharma',
        invoiceDate: '2026-12-27',
        status: 'posted',
        subtotal: 100,
        discountValue: 0,
        discountAmount: 0,
        taxAmount: 14,
        totalAmount: 114,
        paidAmount: 50,
        remainingAmount: 64,
        paymentStatus: 'partial',
        itemsCount: 1,
      );

      await tester.pumpWidget(
        _wrapWithL10n(
          PurchaseDetailScreen(
            key: const ValueKey('inv-2'),
            invoiceId: 'inv-2',
            repository: repo,
            canManageBilling: true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Record Payment'), findsOneWidget);
      expect(find.text('Post & Receive Stock'), findsNothing);
    });

    testWidgets('ProductDetailScreen renders specs, low stock badge, and recent movements', (tester) async {
      final repo = _FakePurchaseInvoicesRepository()
        ..detailProduct = const PurchaseProductOption(
          id: 'prod-1',
          name: 'Amoxicillin 500mg',
          sku: 'AMX-500',
          baseUnit: 'ml',
          defaultBaseQuantity: 100,
          reorderThreshold: 10,
          defaultPurchasePrice: 50,
          sellingPrice: 80,
          taxName: 'VAT',
          taxType: 'percentage',
          taxRate: 14,
          totalStock: 5,
        )
        ..productMovements = [
          const ProductMovementModel(
            id: 'mov-1',
            movementType: 'receive',
            quantity: 5,
            balanceAfter: 5,
            isDeduction: false,
            batchNumber: 'LOT-001',
            recordedBy: 'Owner',
            createdAtFormatted: '2026-12-28 18:00',
          ),
        ];

      await tester.pumpWidget(
        _wrapWithL10n(
          ProductDetailScreen(
            productId: 'prod-1',
            repository: repo,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Amoxicillin 500mg'), findsNWidgets(2));
      expect(find.text('Low Stock'), findsOneWidget);
      expect(find.text('Stock Intake'), findsOneWidget);
      expect(find.text('+5.00 ml'), findsOneWidget);
    });

    testWidgets('PurchaseFormScreen renders Add Medication button without overflow under Arabic AppTheme', (tester) async {
      final purchasesRepo = _FakePurchaseInvoicesRepository();
      final billingRepo = _FakeBillingRepository();

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightThemeForLocale(const Locale('ar')),
          locale: const Locale('ar'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en'), Locale('ar')],
          home: PurchaseFormScreen(
            purchaseRepository: purchasesRepo,
            billingRepository: billingRepo,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('بنود الفاتورة'), findsOneWidget);
      final addBtnFinder = find.text('إضافة دواء');
      expect(addBtnFinder, findsOneWidget);
      final btnSize = tester.getSize(addBtnFinder);
      expect(btnSize.width, greaterThan(0));
      expect(btnSize.height, greaterThan(0));
    });
  });
}
