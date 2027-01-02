import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vet_manager_mobile/core/network/api_client.dart';
import 'package:vet_manager_mobile/features/auth/domain/models/auth_session.dart';
import 'package:vet_manager_mobile/features/auth/domain/models/auth_user.dart';
import 'package:vet_manager_mobile/features/auth/domain/models/clinic_tenant.dart';
import 'package:vet_manager_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:vet_manager_mobile/features/auth/presentation/bloc/auth_event.dart';
import 'package:vet_manager_mobile/features/auth/presentation/bloc/auth_state.dart';
import 'package:vet_manager_mobile/features/clinical_cases/presentation/screens/clinic_menu_screen.dart';
import 'package:vet_manager_mobile/features/sops/data/clinic_sops_repository.dart';
import 'package:vet_manager_mobile/features/sops/presentation/screens/clinic_sop_detail_screen.dart';
import 'package:vet_manager_mobile/features/sops/presentation/screens/clinic_sops_screen.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

class _FakeApiClient implements ApiClient {
  final Dio _dio = Dio();
  String? lastPath;
  Map<String, dynamic>? lastQuery;
  dynamic nextResponseData;

  @override
  Dio get dio => _dio;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeAuthBloc extends Bloc<AuthEvent, AuthState> implements AuthBloc {
  _FakeAuthBloc(super.initialState);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeSopsRepository implements IClinicSopsRepository {
  bool acknowledgeCalled = false;
  List<ClinicSopSummary> items = [
    const ClinicSopSummary(
      id: 'sop-1',
      code: 'SOP-001',
      type: ClinicSopType.sop,
      title: 'Canine Parvo Isolation',
      category: ClinicSopCategory.clinical,
      status: ClinicSopStatus.active,
      isPinned: true,
      tags: ['parvo', 'isolation'],
      currentVersion: '1.0',
      isDueForReview: true,
      acknowledgedByMe: false,
      attachmentsCount: 1,
    ),
    const ClinicSopSummary(
      id: 'ins-1',
      code: 'INS-001',
      type: ClinicSopType.generalInstruction,
      title: 'Shift Handover Policy',
      category: ClinicSopCategory.administrative,
      status: ClinicSopStatus.active,
      currentVersion: '1.0',
      acknowledgedByMe: true,
    ),
  ];

  @override
  Future<List<ClinicSopSummary>> fetchSops({
    ClinicSopType? type,
    ClinicSopCategory? category,
    ClinicSopStatus? status,
    String? search,
    bool dueForReview = false,
  }) async {
    return items.where((e) {
      if (type != null && e.type != type) return false;
      if (dueForReview && !e.isDueForReview) return false;
      if (search != null && search.trim().isNotEmpty) {
        final q = search.trim().toLowerCase();
        if (!e.title.toLowerCase().contains(q) &&
            !(e.code ?? '').toLowerCase().contains(q)) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  @override
  Future<ClinicSopDetail> fetchSopDetail(String id) async {
    return const ClinicSopDetail(
      id: 'sop-1',
      code: 'SOP-001',
      type: ClinicSopType.sop,
      title: 'Canine Parvo Isolation',
      category: ClinicSopCategory.clinical,
      status: ClinicSopStatus.active,
      isPinned: true,
      tags: ['parvo'],
      applicableSpecies: ['Canine'],
      currentVersion: '1.0',
      effectiveDate: '2027-01-01',
      purpose: 'Prevent hospital-acquired parvo.',
      scope: 'All clinical staff.',
      procedureSteps: [
        SopProcedureStep(
          stepNumber: 1,
          phase: 'Isolate',
          description: 'Move patient to isolation ward.',
        ),
      ],
      patientSafetyNotes: 'Wear disposable PPE.',
      acknowledgedByMe: false,
    );
  }

  @override
  Future<void> acknowledgeSop(String id) async {
    acknowledgeCalled = true;
  }

  @override
  Future<ClinicSopDetail> approveSop(String id) => fetchSopDetail(id);

  @override
  Future<void> archiveSop(String id) async {}

  @override
  Future<ClinicSopDetail> createSop(ClinicSopInput input) =>
      fetchSopDetail('sop-1');

  @override
  Future<void> deleteAttachment(String sopId, String imageId) async {}

  @override
  Future<Uint8List> downloadAttachmentBytes(String url) async => Uint8List(0);

  @override
  Future<Uint8List> fetchPdfBytes(String sopId, {String? version}) async =>
      Uint8List.fromList([0x25, 0x50, 0x44, 0x46]);

  @override
  Future<ClinicSopDetail> updateSop(String id, ClinicSopInput input) =>
      fetchSopDetail(id);

  @override
  Future<ClinicSopAttachment> uploadAttachment(
    String sopId,
    File file, {
    String? title,
  }) async {
    return ClinicSopAttachment(
      id: 'att-1',
      url: 'https://example.com/a.pdf',
      title: 'Checklist',
      mimeType: 'application/pdf',
      createdAt: DateTime(2027, 1, 1),
    );
  }
}

Widget _wrap(
  Widget child, {
  String role = 'owner',
  Locale locale = const Locale('en'),
}) {
  final authBloc = _FakeAuthBloc(
    AuthAuthenticated(
      AuthSession(
        token: 'tok-test',
        user: AuthUser(
          id: 'u-1',
          name: 'Dr. Owner',
          email: 'owner@clinic.com',
          role: role,
          isActive: true,
        ),
        tenant: const ClinicTenant(
          id: 't-1',
          name: 'AlphaVet',
          slug: 'alphavet',
          status: 'active',
          plan: 'standard',
        ),
        capabilities: role == 'owner' ? const ['can_manage_staff'] : const [],
      ),
    ),
  );

  return BlocProvider<AuthBloc>.value(
    value: authBloc,
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('ar')],
      home: child,
    ),
  );
}

void main() {
  test('ClinicSopSummary and ClinicSopDetail parse JSON properly', () {
    final detail = ClinicSopDetail.fromJson({
      'id': 'sop-1',
      'code': 'SOP-001',
      'type': 'sop',
      'title': 'Parvo Protocol',
      'category': 'clinical',
      'status': 'active',
      'is_pinned': true,
      'tags': ['parvo', 'vomiting'],
      'applicable_species': ['Canine'],
      'current_version': '1.0',
      'purpose': 'Control spread',
      'procedure_steps': [
        {'step_number': 1, 'phase': 'Triage', 'description': 'Isolate'},
      ],
    });

    expect(detail.code, 'SOP-001');
    expect(detail.type, ClinicSopType.sop);
    expect(detail.isPinned, isTrue);
    expect(detail.tags, ['parvo', 'vomiting']);
    expect(detail.procedureSteps.length, 1);
    expect(detail.procedureSteps.first.phase, 'Triage');
  });

  test('ClinicSopsRepository formats fetchSops query parameters', () async {
    final api = _FakeApiClient();
    api.dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          api.lastPath = options.path;
          api.lastQuery = options.queryParameters;
          handler.resolve(
            Response(
              requestOptions: options,
              statusCode: 200,
              data: {'data': <dynamic>[]},
            ),
          );
        },
      ),
    );
    final repo = ClinicSopsRepository(apiClient: api);
    await repo.fetchSops(
      type: ClinicSopType.sop,
      search: 'parvo',
      dueForReview: true,
    );

    expect(api.lastPath, '/sops');
    expect(api.lastQuery?['type'], 'sop');
    expect(api.lastQuery?['search'], 'parvo');
    expect(api.lastQuery?['due_for_review'], 1);
  });

  testWidgets('ClinicSopsScreen renders items, filters, and manager FAB',
      (tester) async {
    final repo = _FakeSopsRepository();

    await tester.pumpWidget(_wrap(ClinicSopsScreen(repository: repo)));
    await tester.pumpAndSettle();

    expect(find.text('Canine Parvo Isolation'), findsOneWidget);
    expect(find.text('Shift Handover Policy'), findsOneWidget);
    expect(find.byKey(const Key('sop_add_fab')), findsOneWidget);

    // Filter to Instructions only
    await tester.tap(find.text('Instructions'));
    await tester.pumpAndSettle();
    expect(find.text('Shift Handover Policy'), findsOneWidget);
    expect(find.text('Canine Parvo Isolation'), findsNothing);
  });

  testWidgets('ClinicSopsScreen hides FAB for non-manager and supports Arabic',
      (tester) async {
    final repo = _FakeSopsRepository();

    await tester.pumpWidget(
      _wrap(
        ClinicSopsScreen(repository: repo),
        role: 'doctor',
        locale: const Locale('ar'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('التعليمات وإجراءات التشغيل'), findsOneWidget);
    expect(find.byKey(const Key('sop_add_fab')), findsNothing);
  });

  testWidgets('ClinicSopDetailScreen renders SOP sections and acknowledges',
      (tester) async {
    final repo = _FakeSopsRepository();

    await tester.pumpWidget(
      _wrap(ClinicSopDetailScreen(sopId: 'sop-1', repository: repo)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Canine Parvo Isolation'), findsOneWidget);
    expect(find.text('Prevent hospital-acquired parvo.'), findsOneWidget);
    expect(find.text('Isolate'), findsOneWidget);

    await tester.tap(find.byKey(const Key('sop_acknowledge_btn')));
    await tester.pumpAndSettle();
    expect(repo.acknowledgeCalled, isTrue);
  });

  testWidgets('ClinicMenuScreen displays Instructions & SOPs entry',
      (tester) async {
    await tester.pumpWidget(_wrap(const ClinicMenuScreen()));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.byKey(const Key('menu_item_clinic_sops')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.byKey(const Key('menu_item_clinic_sops')), findsOneWidget);
  });
}
