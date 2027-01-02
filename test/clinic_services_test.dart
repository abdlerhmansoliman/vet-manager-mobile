import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vet_manager_mobile/core/network/api_client.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/billing_foundations_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/data/clinic_services_repository.dart';
import 'package:vet_manager_mobile/features/billing_foundations/presentation/screens/clinic_services_screen.dart';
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

class _FakeClinicServicesRepo implements IClinicServicesRepository {
  final List<ClinicServiceItem> services = [];

  @override
  Future<List<ClinicServiceItem>> fetchServices({bool activeOnly = false}) async {
    if (activeOnly) {
      return services.where((s) => s.isActive).toList();
    }
    return List<ClinicServiceItem>.from(services);
  }

  @override
  Future<ClinicServiceItem> createService(ClinicServiceInput input) async {
    final item = ClinicServiceItem(
      id: 'srv-${services.length + 1}',
      name: input.name.trim(),
      code: input.code?.trim().isEmpty ?? true ? null : input.code!.trim(),
      category: input.category,
      defaultPrice: input.defaultPrice,
      taxId: input.taxId,
      taxName: input.taxId == 'tax-1' ? 'VAT 14%' : null,
      taxType: input.taxId == 'tax-1' ? 'percentage' : null,
      taxRate: input.taxId == 'tax-1' ? 14.0 : null,
      isActive: input.isActive,
      description: input.description?.trim().isEmpty ?? true
          ? null
          : input.description!.trim(),
    );
    services.add(item);
    return item;
  }

  @override
  Future<ClinicServiceItem> updateService(
    String id,
    ClinicServiceInput input,
  ) async {
    final idx = services.indexWhere((s) => s.id == id);
    final updated = ClinicServiceItem(
      id: id,
      name: input.name.trim(),
      code: input.code?.trim().isEmpty ?? true ? null : input.code!.trim(),
      category: input.category,
      defaultPrice: input.defaultPrice,
      taxId: input.taxId,
      taxName: input.taxId == 'tax-1' ? 'VAT 14%' : null,
      taxType: input.taxId == 'tax-1' ? 'percentage' : null,
      taxRate: input.taxId == 'tax-1' ? 14.0 : null,
      isActive: input.isActive,
      description: input.description?.trim().isEmpty ?? true
          ? null
          : input.description!.trim(),
    );
    if (idx >= 0) {
      services[idx] = updated;
    }
    return updated;
  }

  @override
  Future<void> archiveService(String id) async {
    services.removeWhere((s) => s.id == id);
  }
}

class _FakeBillingFoundationsRepo implements IBillingFoundationsRepository {
  final List<TaxItem> taxes = [];

  @override
  Future<List<TaxItem>> fetchTaxes({String? scope, bool? activeOnly}) async =>
      taxes;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _wrapWithApp(Widget child, {Locale locale = const Locale('en')}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: child,
  );
}

void main() {
  group('ClinicServicesRepository', () {
    test('fetchServices sends GET /clinic-services and parses tax fields', () async {
      final api = _FakeApiClient();
      api.nextResponseData = {
        'data': [
          {
            'id': 'srv-1',
            'name': 'Wound Dressing',
            'code': 'WD-01',
            'category': 'wound_care',
            'default_price': '150.00',
            'tax_id': 'tax-1',
            'tax_name': 'VAT',
            'tax_type': 'percentage',
            'tax_rate': '14.00',
            'is_active': true,
            'description': 'Sterile dressing',
            'created_at': '2026-01-01T10:00:00Z',
            'updated_at': '2026-01-02T12:30:00Z',
          }
        ],
      };

      final repo = ClinicServicesRepository(apiClient: api);
      final items = await repo.fetchServices(activeOnly: false);

      expect(api.lastMethod, 'GET');
      expect(api.lastPath, '/clinic-services');
      expect(api.lastQuery, {'active_only': '0'});
      expect(items, hasLength(1));
      expect(items.first.name, 'Wound Dressing');
      expect(items.first.code, 'WD-01');
      expect(items.first.category, ClinicServiceCategory.woundCare);
      expect(items.first.defaultPrice, 150.0);
      expect(items.first.taxId, 'tax-1');
      expect(items.first.taxName, 'VAT');
      expect(items.first.taxRate, 14.0);
      expect(items.first.createdAt, DateTime.utc(2026, 1, 1, 10, 0));
      expect(items.first.updatedAt, DateTime.utc(2026, 1, 2, 12, 30));
    });

    test('createService, updateService, archiveService send expected HTTP calls', () async {
      final api = _FakeApiClient();
      api.nextResponseData = {
        'data': {
          'id': 'srv-2',
          'name': 'X-Ray',
          'category': 'imaging',
          'default_price': '250.00',
          'is_active': true,
        }
      };

      final repo = ClinicServicesRepository(apiClient: api);
      await repo.createService(
        const ClinicServiceInput(
          name: 'X-Ray',
          category: ClinicServiceCategory.imaging,
          defaultPrice: 250.0,
          taxId: 'tax-1',
        ),
      );
      expect(api.lastMethod, 'POST');
      expect(api.lastPath, '/clinic-services');
      expect((api.lastData as Map)['tax_id'], 'tax-1');

      await repo.updateService(
        'srv-2',
        const ClinicServiceInput(
          name: 'X-Ray Updated',
          category: ClinicServiceCategory.imaging,
          defaultPrice: 300.0,
          taxId: null,
          isActive: false,
        ),
      );
      expect(api.lastMethod, 'PUT');
      expect(api.lastPath, '/clinic-services/srv-2');
      expect((api.lastData as Map)['is_active'], false);

      await repo.archiveService('srv-2');
      expect(api.lastMethod, 'DELETE');
      expect(api.lastPath, '/clinic-services/srv-2');
    });
  });

  group('ClinicServicesScreen', () {
    testWidgets('displays services, free badge, tax badge, and supports search & category filter', (tester) async {
      final repo = _FakeClinicServicesRepo()
        ..services.addAll([
          const ClinicServiceItem(
            id: 'srv-1',
            name: 'Wound Dressing',
            code: 'WD-01',
            category: ClinicServiceCategory.woundCare,
            defaultPrice: 150.0,
            taxId: 'tax-1',
            taxName: 'VAT 14%',
            taxType: 'percentage',
            taxRate: 14.0,
            isActive: true,
          ),
          const ClinicServiceItem(
            id: 'srv-2',
            name: 'Suture Check',
            category: ClinicServiceCategory.followUp,
            defaultPrice: 0.0,
            isActive: true,
          ),
        ]);

      await tester.pumpWidget(
        _wrapWithApp(
          ClinicServicesScreen(
            repository: repo,
            canManageServices: true,
            currency: 'EGP',
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Wound Dressing'), findsOneWidget);
      expect(find.text('150.00 EGP'), findsOneWidget);
      expect(find.text('VAT 14% (14.00%)'), findsOneWidget);
      expect(find.text('Suture Check'), findsOneWidget);
      expect(find.text('Free / Included (0.00)'), findsOneWidget);

      // Search filter
      await tester.enterText(
        find.byKey(const Key('clinic_services_search_field')),
        'WD-01',
      );
      await tester.pumpAndSettle();
      expect(find.text('Wound Dressing'), findsOneWidget);
      expect(find.text('Suture Check'), findsNothing);

      // Clear search
      await tester.enterText(
        find.byKey(const Key('clinic_services_search_field')),
        '',
      );
      await tester.pumpAndSettle();

      // Category filter
      final followUpChip = find.widgetWithText(ChoiceChip, 'Follow-up Exam');
      await tester.ensureVisible(followUpChip);
      await tester.tap(followUpChip);
      await tester.pumpAndSettle();
      expect(find.text('Suture Check'), findsOneWidget);
      expect(find.text('Wound Dressing'), findsNothing);
    });

    testWidgets('creates, edits, and archives a clinic service', (tester) async {
      final repo = _FakeClinicServicesRepo();
      final billingRepo = _FakeBillingFoundationsRepo()
        ..taxes.add(
          const TaxItem(
            id: 'tax-1',
            name: 'VAT 14%',
            type: 'percentage',
            rate: 14.0,
            scope: 'sales',
            isActive: true,
          ),
        );

      await tester.pumpWidget(
        _wrapWithApp(
          ClinicServicesScreen(
            repository: repo,
            billingFoundationsRepository: billingRepo,
            canManageServices: true,
            currency: 'EGP',
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Create
      await tester.tap(find.byKey(const Key('add_clinic_service_fab')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('clinic_service_name_input')),
        'Ultrasound Scan',
      );
      await tester.enterText(
        find.byKey(const Key('clinic_service_price_input')),
        '200.00',
      );
      await tester.tap(find.byKey(const Key('clinic_service_tax_dropdown')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('VAT 14% (14.00%)').last);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('save_clinic_service_button')));
      await tester.pumpAndSettle();

      expect(find.text('Ultrasound Scan'), findsOneWidget);
      expect(find.text('200.00 EGP'), findsOneWidget);

      // Edit
      await tester.tap(find.byIcon(Icons.edit_outlined));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('clinic_service_name_input')),
        'Abdominal Ultrasound',
      );
      await tester.tap(find.byKey(const Key('save_clinic_service_button')));
      await tester.pumpAndSettle();

      expect(find.text('Abdominal Ultrasound'), findsOneWidget);

      // Archive
      await tester.tap(find.byIcon(Icons.archive_outlined));
      await tester.pumpAndSettle();
      expect(find.text('Archive Service'), findsOneWidget);
      await tester.tap(find.text('Archive'));
      await tester.pumpAndSettle();

      expect(find.text('Abdominal Ultrasound'), findsNothing);
    });

    testWidgets('hides FAB and edit/archive buttons when canManageServices is false', (tester) async {
      final repo = _FakeClinicServicesRepo()
        ..services.add(
          const ClinicServiceItem(
            id: 'srv-1',
            name: 'Vaccination',
            category: ClinicServiceCategory.vaccination,
            defaultPrice: 100.0,
          ),
        );

      await tester.pumpWidget(
        _wrapWithApp(
          ClinicServicesScreen(
            repository: repo,
            canManageServices: false,
            currency: 'USD',
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('add_clinic_service_fab')), findsNothing);
      expect(find.byIcon(Icons.edit_outlined), findsNothing);
      expect(find.byIcon(Icons.archive_outlined), findsNothing);
    });

    testWidgets('renders Arabic labels cleanly', (tester) async {
      final repo = _FakeClinicServicesRepo();

      await tester.pumpWidget(
        _wrapWithApp(
          ClinicServicesScreen(
            repository: repo,
            canManageServices: true,
            currency: 'EGP',
          ),
          locale: const Locale('ar'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('الخدمات والأسعار'), findsOneWidget);
      expect(find.text('إضافة خدمة'), findsOneWidget);
      expect(find.text('لا توجد خدمات مسجلة.'), findsOneWidget);
    });
  });
}
