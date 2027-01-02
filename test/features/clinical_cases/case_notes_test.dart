import 'dart:convert';
import 'dart:ffi';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sqlite3/open.dart';
import 'package:vet_manager_mobile/core/storage/secure_storage_service.dart';
import 'package:vet_manager_mobile/database/app_database.dart';
import 'package:vet_manager_mobile/database/daos/clinical_case_dao.dart';
import 'package:vet_manager_mobile/features/clinical_cases/data/repositories/case_repository_impl.dart';
import 'package:vet_manager_mobile/features/clinical_cases/domain/entities/case_entity.dart';
import 'package:vet_manager_mobile/features/clinical_cases/domain/repositories/case_repository.dart';
import 'package:vet_manager_mobile/features/clinical_cases/presentation/screens/case_detail_screen.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

class _MockSecureStorage extends Mock implements ISecureStorageService {}

class _MockCaseRepository extends Mock implements ICaseRepository {}

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('CaseRepositoryImpl Case Notes & Sync', () {
    late AppDatabase db;
    late ClinicalCaseDao dao;
    late _MockSecureStorage mockStorage;
    late CaseRepositoryImpl repo;

    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      dao = ClinicalCaseDao(db);
      mockStorage = _MockSecureStorage();
      when(() => mockStorage.getTenantId()).thenAnswer((_) async => 'tenant-1');

      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'client-1',
              tenantId: 'tenant-1',
              name: 'Test Owner',
              phonePrimary: '01000000000',
              createdAt: DateTime(2027, 1, 1),
              updatedAt: DateTime(2027, 1, 1),
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-1',
              tenantId: 'tenant-1',
              clientId: 'client-1',
              nameOrTag: 'Storm',
              species: 'Equine',
              createdAt: DateTime(2027, 1, 1),
              updatedAt: DateTime(2027, 1, 1),
            ),
          );

      repo = CaseRepositoryImpl(
        dao: dao,
        storageService: mockStorage,
      );
    });

    tearDown(() async {
      await db.close();
    });

    test('openCase and updateDiagnoses persist notes locally and enqueue sync payloads', () async {
      final created = await repo.openCase(
        patientId: 'pat-1',
        caseNumber: 'CAS-2027-0001',
        chiefComplaint: 'Colic monitoring',
        notes: 'Keep patient NPO until morning recheck.',
      );

      expect(created.notes, 'Keep patient NPO until morning recheck.');

      final syncRows = await db.select(db.syncQueueTable).get();
      expect(syncRows.length, 1);
      final createPayload = jsonDecode(syncRows.first.payload) as Map<String, dynamic>;
      expect(createPayload['notes'], 'Keep patient NPO until morning recheck.');

      await repo.updateDiagnoses(
        caseId: created.id,
        provisionalDiagnosis: 'Impaction colic',
        notes: 'Updated: passed manure, start small mashes.',
      );

      final updatedRow = await dao.getCaseById(created.id);
      expect(updatedRow?.notes, 'Updated: passed manure, start small mashes.');

      final allSync = await db.select(db.syncQueueTable).get();
      expect(allSync.length, 2);
      final updatePayload = jsonDecode(allSync.last.payload) as Map<String, dynamic>;
      expect(updatePayload['notes'], 'Updated: passed manure, start small mashes.');
    });
  });

  group('CaseDetailScreen Case Notes Banner', () {
    late _MockCaseRepository mockRepo;
    final now = DateTime(2027, 1, 2, 12, 0);

    CaseDetailEntity buildDetail({String? notes}) {
      return CaseDetailEntity(
        summary: CaseSummaryEntity(
          id: 'case-ui-1',
          tenantId: 'tenant-1',
          caseNumber: 'CAS-2027-0015',
          patientId: 'pat-1',
          patientName: 'Storm',
          species: 'Equine',
          clientId: 'client-1',
          clientName: 'Owner',
          clientPhone: '01000000000',
          primaryVeterinarianId: 'vet-1',
          primaryVeterinarianName: 'Dr. John',
          chiefComplaint: 'Acute lameness',
          notes: notes,
          admittedAt: now,
          createdAt: now,
          updatedAt: now,
        ),
        progressNotes: const [],
        diagnoses: const [],
        visits: const [],
      );
    }

    Widget buildApp(Widget child) {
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

    setUp(() {
      mockRepo = _MockCaseRepository();
    });

    testWidgets('shows case_notes_banner when notes are present and hides when null', (tester) async {
      when(() => mockRepo.watchCaseDetail('case-ui-1')).thenAnswer(
        (_) => Stream.value(buildDetail(notes: 'Doctor handover: check hoof temperature.')),
      );

      await tester.pumpWidget(
        buildApp(
          CaseDetailScreen(
            key: const ValueKey('case-ui-1'),
            caseId: 'case-ui-1',
            repository: mockRepo,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('case_notes_banner')), findsOneWidget);
      expect(find.text('Doctor handover: check hoof temperature.'), findsOneWidget);

      when(() => mockRepo.watchCaseDetail('case-ui-2')).thenAnswer(
        (_) => Stream.value(buildDetail(notes: null)),
      );

      await tester.pumpWidget(
        buildApp(
          CaseDetailScreen(
            key: const ValueKey('case-ui-2'),
            caseId: 'case-ui-2',
            repository: mockRepo,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('case_notes_banner')), findsNothing);
    });
  });
}
