import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vet_manager_mobile/core/network/api_client.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/billing_foundations_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/discounts_screen.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/suppliers_screen.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/taxes_screen.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

class _FakeApiClient implements ApiClient {
  String? lastMethod;
  String? lastPath;
  Map<String, dynamic>? lastQuery;
  dynamic lastData;
  dynamic nextResponseData;

  @override
  String normalizePath(String path) => path;

  @override
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    lastMethod = 'GET';
    lastPath = path;
    lastQuery = queryParameters;
    return Response<T>(
      requestOptions: RequestOptions(path: path),
      data: nextResponseData as T,
      statusCode: 200,
    );
  }

  @override
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    lastMethod = 'POST';
    lastPath = path;
    lastData = data;
    return Response<T>(
      requestOptions: RequestOptions(path: path),
      data: nextResponseData as T,
      statusCode: 201,
    );
  }

  @override
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    lastMethod = 'PUT';
    lastPath = path;
    lastData = data;
    return Response<T>(
      requestOptions: RequestOptions(path: path),
      data: nextResponseData as T,
      statusCode: 200,
    );
  }

  @override
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    lastMethod = 'DELETE';
    lastPath = path;
    return Response<T>(
      requestOptions: RequestOptions(path: path),
      data: nextResponseData as T,
      statusCode: 200,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeBillingRepo implements IBillingFoundationsRepository {
  final List<SupplierItem> suppliers = [];
  final List<TaxItem> taxes = [];
  final List<DiscountItem> discounts = [];

  @override
  Future<List<SupplierItem>> fetchSuppliers({String? search}) async => suppliers;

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
    final item = SupplierItem(id: 'sup-${suppliers.length + 1}', name: name, phone: phone);
    suppliers.add(item);
    return item;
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
  }) async =>
      SupplierItem(id: id, name: name, phone: phone);

  @override
  Future<void> archiveSupplier(String id) async {
    suppliers.removeWhere((s) => s.id == id);
  }

  @override
  Future<List<TaxItem>> fetchTaxes({String? scope, bool? activeOnly}) async => taxes;

  @override
  Future<TaxItem> createTax({
    required String name,
    String type = 'percentage',
    required double rate,
    String scope = 'both',
    bool isActive = true,
  }) async {
    final item = TaxItem(id: 'tax-${taxes.length + 1}', name: name, type: type, rate: rate, scope: scope, isActive: isActive);
    taxes.add(item);
    return item;
  }

  @override
  Future<TaxItem> updateTax({
    required String id,
    required String name,
    String type = 'percentage',
    required double rate,
    required String scope,
    required bool isActive,
  }) async =>
      TaxItem(id: id, name: name, type: type, rate: rate, scope: scope, isActive: isActive);

  @override
  Future<void> archiveTax(String id) async {
    taxes.removeWhere((t) => t.id == id);
  }

  @override
  Future<List<DiscountItem>> fetchDiscounts({String? scope, bool? activeOnly}) async => discounts;

  @override
  Future<DiscountItem> createDiscount({
    required String name,
    String type = 'percentage',
    required double value,
    String scope = 'both',
    bool isActive = true,
  }) async {
    final item = DiscountItem(id: 'disc-${discounts.length + 1}', name: name, type: type, value: value, scope: scope, isActive: isActive);
    discounts.add(item);
    return item;
  }

  @override
  Future<DiscountItem> updateDiscount({
    required String id,
    required String name,
    required String type,
    required double value,
    required String scope,
    required bool isActive,
  }) async =>
      DiscountItem(id: id, name: name, type: type, value: value, scope: scope, isActive: isActive);

  @override
  Future<void> archiveDiscount(String id) async {
    discounts.removeWhere((d) => d.id == id);
  }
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
  group('BillingFoundationsRepository online REST API', () {
    test('fetches and parses suppliers, taxes (int & bool is_active), and discounts', () async {
      final api = _FakeApiClient();
      final repo = BillingFoundationsRepository(apiClient: api);

      api.nextResponseData = {
        'data': [
          {'id': 's1', 'name': 'Al-Noor Pharma', 'phone': '+201012345678'},
        ],
      };
      final suppliers = await repo.fetchSuppliers(search: 'Noor');
      expect(api.lastPath, '/suppliers');
      expect(api.lastQuery, {'search': 'Noor'});
      expect(suppliers.single.name, 'Al-Noor Pharma');

      api.nextResponseData = {
        'data': [
          {'id': 't1', 'name': 'VAT 14%', 'rate': '14.00', 'scope': 'both', 'is_active': 1},
        ],
      };
      final taxes = await repo.fetchTaxes(scope: 'sales', activeOnly: true);
      expect(api.lastPath, '/taxes');
      expect(api.lastQuery, {'scope': 'sales', 'active_only': '1'});
      expect(taxes.single.rate, 14.0);
      expect(taxes.single.isActive, true);

      api.nextResponseData = {
        'data': [
          {'id': 'd1', 'name': 'Cash 50', 'type': 'fixed', 'value': '50.00', 'scope': 'purchases', 'is_active': false},
        ],
      };
      final discounts = await repo.fetchDiscounts();
      expect(api.lastPath, '/discounts');
      expect(discounts.single.type, 'fixed');
      expect(discounts.single.isActive, false);
    });

    test('ApiClient.normalizePath prevents duplicate /api/v1 prefixes', () {
      final apiWithV1 = ApiClient(baseUrl: 'https://example.com/api/v1');
      expect(apiWithV1.normalizePath('/sales'), '/sales');
      expect(apiWithV1.normalizePath('/api/v1/sales'), '/sales');
      expect(apiWithV1.normalizePath('/api/v1'), '/');

      final apiRoot = ApiClient(baseUrl: 'https://example.com');
      expect(apiRoot.normalizePath('/api/v1/sales'), '/api/v1/sales');
    });
  });

  group('Billing Foundations Screens RBAC & rendering', () {
    testWidgets('SuppliersScreen gates FAB on canManageBilling and renders rows', (tester) async {
      final repo = _FakeBillingRepo();
      await repo.createSupplier(name: 'Widget Test Supplier', phone: '0100000000');

      await tester.pumpWidget(
        _wrapWithL10n(SuppliersScreen(repository: repo, canManageBilling: false)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Widget Test Supplier'), findsOneWidget);
      expect(find.byKey(const Key('add_supplier_fab')), findsNothing);

      await tester.pumpWidget(
        _wrapWithL10n(SuppliersScreen(repository: repo, canManageBilling: true)),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('add_supplier_fab')), findsOneWidget);
    });

    testWidgets('TaxesScreen and DiscountsScreen gate FAB on canManageBilling', (tester) async {
      final repo = _FakeBillingRepo();
      await repo.createTax(name: 'Widget VAT 14%', rate: 14);
      await repo.createDiscount(name: 'Widget Discount 10%', type: 'percentage', value: 10);

      await tester.pumpWidget(
        _wrapWithL10n(TaxesScreen(repository: repo, canManageBilling: false)),
      );
      await tester.pumpAndSettle();
      expect(find.text('Widget VAT 14%'), findsOneWidget);
      expect(find.byKey(const Key('add_tax_fab')), findsNothing);

      await tester.pumpWidget(
        _wrapWithL10n(DiscountsScreen(repository: repo, canManageBilling: true, currency: 'EGP')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Widget Discount 10%'), findsOneWidget);
      expect(find.byKey(const Key('add_discount_fab')), findsOneWidget);
    });
  });
}
