import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/purchase_invoices_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/purchase_returns_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/qty_adjustments_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/qty_adjustment_form_screen.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/qty_adjustments_screen.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

class _FakeQtyAdjustmentsRepo implements IQtyAdjustmentsRepository {
  @override
  Future<List<QtyAdjustmentModel>> listAdjustments({
    String search = '',
    String? productId,
    String? adjustmentType,
  }) async =>
      const [
        QtyAdjustmentModel(
          id: 'adj-1',
          productId: 'prod-1',
          productName: 'Amoxicillin 100ml',
          baseUnit: 'ml',
          adjustmentType: 'opening_stock',
          batchNumber: 'OPEN-1',
          containersCount: 5,
          totalBaseQuantity: 50.0,
          reason: 'Initial clinic count',
          createdAtFormatted: '2027-01-01 12:00',
        ),
      ];

  @override
  Future<QtyAdjustmentModel> createAdjustment(
    Map<String, dynamic> payload,
  ) async =>
      (await listAdjustments()).first;
}

class _FakePurchasesRepo implements IPurchaseInvoicesRepository {
  @override
  Future<List<PurchaseProductOption>> listProducts({String search = ''}) async =>
      const [
        PurchaseProductOption(
          id: 'prod-1',
          name: 'Amoxicillin 100ml',
          baseUnit: 'ml',
          defaultBaseQuantity: 10.0,
          defaultPurchasePrice: 50.0,
          sellingPrice: 80.0,
          taxRate: 0.0,
        ),
      ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeReturnsRepo implements IPurchaseReturnsRepository {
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
          batchNumber: 'OPEN-1',
          sealedContainersCount: 5,
          unitCostPerContainer: 50.0,
        ),
      ];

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
  test('QtyAdjustmentModel parses JSON cleanly', () {
    final model = QtyAdjustmentModel.fromJson({
      'id': 'adj-1',
      'product_id': 'prod-1',
      'product_name': 'Amoxicillin',
      'base_unit': 'ml',
      'adjustment_type': 'decrease',
      'batch_number': 'B1',
      'containers_count': 2,
      'total_base_quantity': '20.0000',
      'reason': 'Audit correction',
    });

    expect(model.isDecrease, isTrue);
    expect(model.containersCount, 2);
    expect(model.totalBaseQuantity, 20.0);
  });

  testWidgets('QtyAdjustmentsScreen renders adjustments list', (tester) async {
    await tester.pumpWidget(
      _wrap(
        QtyAdjustmentsScreen(
          repository: _FakeQtyAdjustmentsRepo(),
          canAdjustStock: true,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Amoxicillin 100ml'), findsOneWidget);
    expect(find.text('+5'), findsOneWidget);
  });

  testWidgets('QtyAdjustmentFormScreen renders adjustment type segments', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        QtyAdjustmentFormScreen(
          adjustmentsRepository: _FakeQtyAdjustmentsRepo(),
          purchasesRepository: _FakePurchasesRepo(),
          returnsRepository: _FakeReturnsRepo(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Opening Stock'), findsOneWidget);
    expect(find.text('Increase'), findsOneWidget);
    expect(find.text('Decrease'), findsOneWidget);
  });
}
