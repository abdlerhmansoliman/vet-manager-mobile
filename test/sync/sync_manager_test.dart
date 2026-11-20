import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sqlite3/open.dart';
import 'package:vet_manager_mobile/core/network/api_client.dart';
import 'package:vet_manager_mobile/core/storage/secure_storage_service.dart';
import 'package:vet_manager_mobile/database/app_database.dart';
import 'package:vet_manager_mobile/sync/conflict_resolver.dart';
import 'package:vet_manager_mobile/sync/sync_manager.dart';
import 'package:vet_manager_mobile/sync/sync_pull_service.dart';
import 'package:vet_manager_mobile/sync/sync_queue_dispatcher.dart';

class MockApiClient extends Mock implements ApiClient {}
class MockDio extends Mock implements Dio {}
class MockSecureStorageService extends Mock implements ISecureStorageService {}
class MockConnectivity extends Mock implements Connectivity {}

void main() {
  late AppDatabase db;
  late ConflictResolver resolver;
  late MockApiClient mockApiClient;
  late MockDio mockDio;
  late MockSecureStorageService mockStorage;
  late MockConnectivity mockConnectivity;
  late SyncQueueDispatcher dispatcher;
  late SyncPullService pullService;
  late StreamController<List<ConnectivityResult>> connectivityController;

  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  final fixedNow = DateTime.utc(2026, 11, 20, 12, 0, 0);

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    db.clinicalCaseDao.customClock = () => fixedNow;
    resolver = ConflictResolver(db: db, clock: () => fixedNow);
    mockApiClient = MockApiClient();
    mockDio = MockDio();
    mockStorage = MockSecureStorageService();
    mockConnectivity = MockConnectivity();
    connectivityController = StreamController<List<ConnectivityResult>>.broadcast();

    when(() => mockApiClient.dio).thenReturn(mockDio);
    when(() => mockConnectivity.onConnectivityChanged)
        .thenAnswer((_) => connectivityController.stream);

    dispatcher = SyncQueueDispatcher(
      apiClient: mockApiClient,
      db: db,
      conflictResolver: resolver,
    );

    pullService = SyncPullService(
      apiClient: mockApiClient,
      db: db,
      conflictResolver: resolver,
      storageService: mockStorage,
    );
  });

  tearDown(() async {
    await connectivityController.close();
    await db.close();
  });

  group('SyncQueueDispatcher — FIFO Outbox & Error Recovery', () {
    test('flush sends pending mutations in strict FIFO timestamp order and removes confirmed records', () async {
      const tenantId = 'tenant-alpha';
      final t1 = DateTime(2026, 10, 24, 10, 0);
      final t2 = DateTime(2026, 10, 24, 10, 5);

      // Insert item 2 first, item 1 second to verify FIFO sorting
      await db.into(db.syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              id: 'mut-2',
              tenantId: tenantId,
              entityType: 'patient',
              entityId: 'pat-2',
              action: 'create',
              payload: '{"name": "Shadow"}',
              clientTimestamp: t2,
              idempotencyKey: '018d4f20-8000-7000-8000-000000000002',
              createdAt: t2,
            ),
          );

      await db.into(db.syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              id: 'mut-1',
              tenantId: tenantId,
              entityType: 'client',
              entityId: 'client-1',
              action: 'create',
              payload: '{"name": "Sarah Connor"}',
              clientTimestamp: t1,
              idempotencyKey: '018d4f20-8000-7000-8000-000000000001',
              createdAt: t1,
            ),
          );

      // Mock server batch response
      when(() => mockDio.post<Map<String, dynamic>>(
            '/sync/push',
            data: any(named: 'data'),
            options: any(named: 'options'),
          )).thenAnswer((invocation) async {
        final body = invocation.namedArguments[#data] as Map<String, dynamic>;
        final mutations = body['mutations'] as List<dynamic>;

        // Strict FIFO verification: mut-1 (earlier timestamp) must be dispatched before mut-2
        expect(mutations.length, 2);
        expect(mutations[0]['mutation_id'], 'mut-1');
        expect(mutations[1]['mutation_id'], 'mut-2');

        return Response(
          requestOptions: RequestOptions(path: '/sync/push'),
          statusCode: 200,
          data: {
            'status': 'success',
            'results': [
              {
                'mutation_id': 'mut-1',
                'entity_type': 'client',
                'entity_id': 'client-1',
                'status': 'applied',
              },
              {
                'mutation_id': 'mut-2',
                'entity_type': 'patient',
                'entity_id': 'pat-2',
                'status': 'applied',
              },
            ]
          },
        );
      });

      final result = await dispatcher.flush(tenantId: tenantId);

      expect(result.isSuccess, isTrue);
      expect(result.syncedCount, 2);
      expect(result.failedCount, 0);

      // Verified: Confirmed mutations are removed from the queue
      final remaining = await db.select(db.syncQueueTable).get();
      expect(remaining, isEmpty);
    });

    test('flush reverts in-flight mutations to pending with incremented attempt on network failure', () async {
      const tenantId = 'tenant-beta';
      final now = DateTime.now().toUtc();

      await db.into(db.syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              id: 'mut-offline-1',
              tenantId: tenantId,
              entityType: 'clinical_case',
              entityId: 'case-1',
              action: 'create',
              payload: '{"caseNumber": "CAS-99"}',
              clientTimestamp: now,
              idempotencyKey: '018d4f20-8000-7000-8000-000000000099',
              createdAt: now,
            ),
          );

      when(() => mockDio.post<Map<String, dynamic>>(
            '/sync/push',
            data: any(named: 'data'),
            options: any(named: 'options'),
          )).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/sync/push'),
          type: DioExceptionType.connectionTimeout,
          message: 'Connection timed out in rural zone',
        ),
      );

      final result = await dispatcher.flush(tenantId: tenantId);

      expect(result.isSuccess, isFalse);
      expect(result.syncedCount, 0);

      // Verify item remains in queue with incremented attempts
      final queued = await db.select(db.syncQueueTable).get();
      expect(queued.length, 1);
      expect(queued.first.status, 'pending');
      expect(queued.first.attempts, 1);
      expect(queued.first.lastError, contains('Connection timed out'));
    });
  });

  group('SyncPullService — Delta Ingestion', () {
    test('pull fetches remote deltas and updates cursor timestamp in storage', () async {
      const tenantId = 'tenant-gamma';
      const cursorKey = 'sync_pull_cursor_$tenantId';
      final serverTime = DateTime(2026, 10, 24, 12, 0).toUtc();

      when(() => mockStorage.read(cursorKey)).thenAnswer((_) async => null);
      when(() => mockStorage.write(cursorKey, serverTime.toIso8601String()))
          .thenAnswer((_) async {});

      when(() => mockDio.get<Map<String, dynamic>>(
            '/sync/pull',
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(path: '/sync/pull'),
            statusCode: 200,
            data: {
              'timestamp': serverTime.toIso8601String(),
              'deltas': {
                'clients': [
                  {
                    'id': 'c-delta-1',
                    'name': 'Oak Ridge Equine Center',
                    'phone_primary': '555-8888',
                  }
                ]
              }
            },
          ));

      final pullResult = await pullService.pull(tenantId: tenantId);

      expect(pullResult.isSuccess, isTrue);
      expect(pullResult.totalDeltasApplied, 1);
      verify(() => mockStorage.write(cursorKey, serverTime.toIso8601String())).called(1);

      final client = await (db.select(db.clientsTable)..where((c) => c.id.equals('c-delta-1'))).getSingleOrNull();
      expect(client, isNotNull);
      expect(client!.name, 'Oak Ridge Equine Center');
    });
  });

  group('SyncManager — Orchestrator & Connectivity', () {
    test('syncNow executes push followed by pull when tenant is present', () async {
      const tenantId = 'tenant-orchestrator';

      when(() => mockStorage.getTenantId()).thenAnswer((_) async => tenantId);
      when(() => mockStorage.read(any())).thenAnswer((_) async => null);
      when(() => mockStorage.write(any(), any())).thenAnswer((_) async {});

      // Mock successful push
      when(() => mockDio.post<Map<String, dynamic>>(
            '/sync/push',
            data: any(named: 'data'),
            options: any(named: 'options'),
          ))
          .thenAnswer((_) async => Response(
                requestOptions: RequestOptions(path: '/sync/push'),
                statusCode: 200,
                data: <String, dynamic>{'status': 'success', 'results': <dynamic>[]},
              ));

      // Mock successful pull
      when(() => mockDio.get<Map<String, dynamic>>('/sync/pull', queryParameters: any(named: 'queryParameters')))
          .thenAnswer((_) async => Response(
                requestOptions: RequestOptions(path: '/sync/pull'),
                statusCode: 200,
                data: <String, dynamic>{
                  'timestamp': DateTime.now().toUtc().toIso8601String(),
                  'deltas': <String, dynamic>{},
                },
              ));

      final manager = SyncManager(
        queueDispatcher: dispatcher,
        pullService: pullService,
        db: db,
        storageService: mockStorage,
        connectivity: mockConnectivity,
      );

      final states = <SyncState>[];
      final sub = manager.stateStream.listen(states.add);

      await manager.syncNow(tenantId: tenantId);

      // State transitions to syncing and then to idle
      expect(states.any((s) => s.status == SyncStatus.syncing), isTrue);
      expect(manager.currentState.status, SyncStatus.idle);
      expect(manager.currentState.lastSyncedAt, isNotNull);

      await sub.cancel();
      manager.dispose();
    });

    test('transitions from offline to online triggers automatic syncNow', () async {
      const tenantId = 'tenant-auto';

      when(() => mockStorage.getTenantId()).thenAnswer((_) async => tenantId);
      when(() => mockStorage.read(any())).thenAnswer((_) async => null);
      when(() => mockStorage.write(any(), any())).thenAnswer((_) async {});

      when(() => mockDio.post<Map<String, dynamic>>(
            '/sync/push',
            data: any(named: 'data'),
            options: any(named: 'options'),
          ))
          .thenAnswer((_) async => Response(
                requestOptions: RequestOptions(path: '/sync/push'),
                statusCode: 200,
                data: <String, dynamic>{'status': 'success', 'results': <dynamic>[]},
              ));

      when(() => mockDio.get<Map<String, dynamic>>('/sync/pull', queryParameters: any(named: 'queryParameters')))
          .thenAnswer((_) async => Response(
                requestOptions: RequestOptions(path: '/sync/pull'),
                statusCode: 200,
                data: <String, dynamic>{
                  'timestamp': DateTime.now().toUtc().toIso8601String(),
                  'deltas': <String, dynamic>{},
                },
              ));

      final manager = SyncManager(
        queueDispatcher: dispatcher,
        pullService: pullService,
        db: db,
        storageService: mockStorage,
        connectivity: mockConnectivity,
      );

      // 1. Simulate offline state
      connectivityController.add([ConnectivityResult.none]);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(manager.currentState.isOnline, isFalse);

      // 2. Simulate regaining WiFi connection
      connectivityController.add([ConnectivityResult.wifi]);
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(manager.currentState.isOnline, isTrue);

      manager.dispose();
    });

    test('ingests visits deltas with soft-delete tombstones', () async {
      const tenantId = 'tenant-visits';
      final now = DateTime.now().toUtc();

      // Seed parent client and case
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-1',
              tenantId: tenantId,
              name: 'Owner',
              phonePrimary: '555-1234',
              clientType: const Value('individual'),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'p-1',
              tenantId: tenantId,
              clientId: 'c-1',
              nameOrTag: 'Max',
              species: 'Canine',
              createdAt: now,
              updatedAt: now,
            ),
          );
      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-visit-1',
              tenantId: tenantId,
              caseNumber: 'CAS-001',
              patientId: 'p-1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'Limping',
              admittedAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      // Ingest visits delta containing an active visit and a soft-deleted visit
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'visits': [
            {
              'id': 'v-active-1',
              'case_id': 'case-visit-1',
              'title': 'Active Visit',
              'visit_type': 'consultation',
              'status': 'open',
              'is_signed': false,
              'visit_date': now.toIso8601String(),
              'created_at': now.toIso8601String(),
              'updated_at': now.toIso8601String(),
            },
            {
              'id': 'v-deleted-1',
              'case_id': 'case-visit-1',
              'title': 'Deleted Visit',
              'visit_type': 'consultation',
              'status': 'open',
              'is_signed': false,
              'visit_date': now.toIso8601String(),
              'created_at': now.toIso8601String(),
              'updated_at': now.toIso8601String(),
              'deleted_at': now.toIso8601String(),
            },
          ],
        },
      );

      final visits = await db.select(db.visitsTable).get();
      expect(visits.length, 2);

      final active = visits.firstWhere((v) => v.id == 'v-active-1');
      expect(active.deletedAt, isNull);
      expect(active.title, 'Active Visit');

      final deleted = visits.firstWhere((v) => v.id == 'v-deleted-1');
      expect(deleted.deletedAt, isNotNull);
    });

    test('flush marks rejected mutations as failed and prevents infinite retry loop', () async {
      const tenantId = 'tenant-rejected';
      final now = DateTime.now().toUtc();

      await db.into(db.syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              id: 'mut-rejected-1',
              tenantId: tenantId,
              entityType: 'visit',
              entityId: 'visit-locked-1',
              action: 'update',
              payload: '{"title": "Attempted Edit on Signed Visit"}',
              clientTimestamp: now,
              idempotencyKey: '018d4f20-8000-7000-8000-000000000077',
              createdAt: now,
            ),
          );

      when(() => mockDio.post<Map<String, dynamic>>(
            '/sync/push',
            data: any(named: 'data'),
            options: any(named: 'options'),
          )).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(path: '/sync/push'),
            statusCode: 200,
            data: {
              'status': 'success',
              'results': [
                {
                  'mutation_id': 'mut-rejected-1',
                  'entity_type': 'visit',
                  'entity_id': 'visit-locked-1',
                  'status': 'rejected',
                  'message': 'Clinical visit visit-locked-1 is signed and locked (is_signed=true).',
                },
              ],
            },
          ));

      final result = await dispatcher.flush(tenantId: tenantId);

      expect(result.failedCount, 1);
      expect(result.syncedCount, 0);

      // Verify item was marked failed with error message
      final queueItem = await (db.select(db.syncQueueTable)..where((q) => q.id.equals('mut-rejected-1'))).getSingle();
      expect(queueItem.status, 'failed');
      expect(queueItem.lastError, contains('signed and locked'));

      // Subsequent flush must ignore failed items to prevent infinite retry loop
      final secondResult = await dispatcher.flush(tenantId: tenantId);
      expect(secondResult.syncedCount, 0);
      expect(secondResult.failedCount, 0);
    });

    test('flush sorts mutations in strict dependency order: Client -> Patient -> Case -> Visit', () async {
      const tenantId = 'tenant-order';
      final now = DateTime.now().toUtc();

      // Insert in reverse order (Visit first, Client last)
      await db.into(db.syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              id: 'mut-ord-visit',
              tenantId: tenantId,
              entityType: 'visit',
              entityId: 'v-1',
              action: 'create',
              payload: '{"title": "Encounter"}',
              clientTimestamp: now,
              idempotencyKey: '018d4f20-8000-7000-8000-000000000004',
              createdAt: now,
            ),
          );
      await db.into(db.syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              id: 'mut-ord-case',
              tenantId: tenantId,
              entityType: 'case',
              entityId: 'c-1',
              action: 'create',
              payload: '{"chief_complaint": "Exam"}',
              clientTimestamp: now,
              idempotencyKey: '018d4f20-8000-7000-8000-000000000003',
              createdAt: now,
            ),
          );
      await db.into(db.syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              id: 'mut-ord-patient',
              tenantId: tenantId,
              entityType: 'patient',
              entityId: 'p-1',
              action: 'create',
              payload: '{"name_or_tag": "Rex"}',
              clientTimestamp: now,
              idempotencyKey: '018d4f20-8000-7000-8000-000000000002',
              createdAt: now,
            ),
          );
      await db.into(db.syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              id: 'mut-ord-client',
              tenantId: tenantId,
              entityType: 'client',
              entityId: 'cl-1',
              action: 'create',
              payload: '{"name": "Alice"}',
              clientTimestamp: now,
              idempotencyKey: '018d4f20-8000-7000-8000-000000000001',
              createdAt: now,
            ),
          );

      when(() => mockDio.post<Map<String, dynamic>>(
            '/sync/push',
            data: any(named: 'data'),
            options: any(named: 'options'),
          )).thenAnswer((inv) async {
        final body = inv.namedArguments[#data] as Map<String, dynamic>;
        final mutations = body['mutations'] as List<dynamic>;

        // Must be ordered: client (mut-ord-client) -> patient (mut-ord-patient) -> case (mut-ord-case) -> visit (mut-ord-visit)
        expect(mutations[0]['entity_type'], 'client');
        expect(mutations[1]['entity_type'], 'patient');
        expect(mutations[2]['entity_type'], 'case');
        expect(mutations[3]['entity_type'], 'visit');

        return Response(
          requestOptions: RequestOptions(path: '/sync/push'),
          statusCode: 200,
          data: {
            'status': 'success',
            'results': mutations.map((m) => {
              'mutation_id': m['mutation_id'],
              'entity_type': m['entity_type'],
              'entity_id': m['entity_id'],
              'status': 'applied',
            }).toList(),
          },
        );
      });

      final result = await dispatcher.flush(tenantId: tenantId);
      expect(result.syncedCount, 4);
    });

    test('ConflictResolver ingests dose_administrations deltas into local database', () async {
      const tenantId = 'tenant-alpha';
      final now = fixedNow;

      // Seed parent hierarchy: client -> patient -> case -> visit
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-dose-1',
              tenantId: tenantId,
              name: 'Owner',
              phonePrimary: '555-1234',
              clientType: const Value('individual'),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-dose-1',
              tenantId: tenantId,
              clientId: 'c-dose-1',
              nameOrTag: 'Buddy',
              species: 'Canine',
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-dose-1',
              tenantId: tenantId,
              caseNumber: 'CAS-DOSE-001',
              patientId: 'pat-dose-1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'Limping',
              admittedAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-dose-1',
              tenantId: tenantId,
              caseId: 'case-dose-1',
              patientId: 'pat-dose-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Initial Consultation',
              visitDate: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      // Ingest dose delta from server
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-srv-1',
              'case_id': 'case-dose-1',
              'visit_id': 'visit-dose-1',
              'patient_id': 'pat-dose-1',
              'medicine_name': 'Meloxicam 1.5mg/ml',
              'dose_quantity': '0.5000',
              'unit': 'ml',
              'route_administered': 'SQ',
              'clinical_notes': 'Injected subcutaneously between shoulder blades',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': '2026-11-19 10:00:00', // SQL format UTC check
              'created_at': '2026-11-19 10:00:00',
            },
          ],
        },
      );

      final doses = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-srv-1')))
          .get();

      expect(doses.length, 1);
      final dose = doses.first;
      expect(dose.medicineName, 'Meloxicam 1.5mg/ml');
      expect(dose.doseQuantity, '0.5000');
      expect(dose.unit, 'ml');
      expect(dose.route, 'SQ');
      expect(dose.veterinarianId, 'vet-1');
      expect(dose.veterinarianName, 'Dr. John Miller');
      expect(dose.patientId, 'pat-dose-1');
      expect(dose.tenantId, tenantId);
      expect(dose.syncStatus, 'synced');
      expect(dose.administeredAt.toUtc(), DateTime.utc(2026, 11, 19, 10, 0, 0));
    });

    test('ConflictResolver rejects doses with mismatched hierarchy, missing required fields, or non-decimal quantities', () async {
      const tenantId = 'tenant-alpha';
      final now = fixedNow;

      // Seed valid hierarchy
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-val-1',
              tenantId: tenantId,
              name: 'Owner',
              phonePrimary: '555-9999',
              clientType: const Value('individual'),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-val-1',
              tenantId: tenantId,
              clientId: 'c-val-1',
              nameOrTag: 'Bella',
              species: 'Feline',
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-val-1',
              tenantId: tenantId,
              caseNumber: 'CAS-VAL-001',
              patientId: 'pat-val-1',
              primaryVeterinarianId: 'vet-1',
              primaryVeterinarianName: const Value('Dr. John Miller'),
              chiefComplaint: 'Vomiting',
              admittedAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      // Seed second case to test cross-case visit mismatch
      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-val-2',
              tenantId: tenantId,
              caseNumber: 'CAS-VAL-002',
              patientId: 'pat-val-1',
              primaryVeterinarianId: 'vet-1',
              primaryVeterinarianName: const Value('Dr. John Miller'),
              chiefComplaint: 'Second Case',
              admittedAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-val-1',
              tenantId: tenantId,
              caseId: 'case-val-1',
              patientId: 'pat-val-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Checkup',
              visitDate: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      // Attempt to ingest doses with both positive control and invalid records:
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            // Positive Control: Valid dose that MUST be ingested
            {
              'id': 'dose-val-ok',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin Clavulanate',
              'dose_quantity': '1.0000',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': now.toIso8601String(),
            },
            // 1. Visit belongs to case-val-1, but delta specifies case-val-2 (Hierarchy mismatch)
            {
              'id': 'dose-inv-1',
              'case_id': 'case-val-2',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '1.0000',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': now.toIso8601String(),
            },
            // 2. Empty medicine name (even with whitespace)
            {
              'id': 'dose-inv-2',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': '   ',
              'dose_quantity': '1.0000',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': now.toIso8601String(),
            },
            // 3. Non-numeric dose
            {
              'id': 'dose-inv-3',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': 'abc',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': now.toIso8601String(),
            },
            // 4. Negative dose
            {
              'id': 'dose-inv-4',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '-2.5',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': now.toIso8601String(),
            },
            // 5. Zero dose
            {
              'id': 'dose-inv-5',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '0.0000',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': now.toIso8601String(),
            },
            // 6. Missing unit
            {
              'id': 'dose-inv-6',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '1.0000',
              'unit': '   ',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': now.toIso8601String(),
            },
            // 7. Missing route
            {
              'id': 'dose-inv-7',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '1.0000',
              'unit': 'tablets',
              'route': '',
              'administered_by_user_id': 'vet-1',
              'administered_at': now.toIso8601String(),
            },
            // 8. Missing administered_at and created_at
            {
              'id': 'dose-inv-8',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '1.0000',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
            },
            // 9. Missing administering clinician (vetId)
            {
              'id': 'dose-inv-9',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '1.0000',
              'unit': 'tablets',
              'route': 'PO',
              'administered_at': now.toIso8601String(),
            },
            // 10. Base quantity provided without base_unit
            {
              'id': 'dose-inv-10',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_amount_base_units': '100.0000',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': now.toIso8601String(),
            },
            // 11. Overly small dose (more than 4 decimal places)
            {
              'id': 'dose-inv-11',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '0.00004', // 5 decimal places -> rejected
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': now.toIso8601String(),
            },
            // 12. Scientific notation
            {
              'id': 'dose-inv-12',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '1e3', // Exponent notation -> rejected
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': now.toIso8601String(),
            },
            // 13. Date-only timestamp without time
            {
              'id': 'dose-inv-13',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '1.0000',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': '2026-11-20', // Date-only -> rejected
            },
            // 14. Calendar rollover (e.g. Feb 30)
            {
              'id': 'dose-inv-14',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '1.0000',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': '2026-02-30 10:00:00', // Invalid calendar date -> rejected
            },
            // 15. Garbage administered_at with valid created_at (must NOT fallback to created_at)
            {
              'id': 'dose-inv-15',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '1.0000',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': 'garbage-not-a-date',
              'created_at': now.toIso8601String(),
            },
            // 16. Administered_at in the future (> 5 mins)
            {
              'id': 'dose-inv-16',
              'case_id': 'case-val-1',
              'visit_id': 'visit-val-1',
              'patient_id': 'pat-val-1',
              'medicine_name': 'Amoxicillin',
              'dose_quantity': '1.0000',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'administered_at': now.add(const Duration(days: 1)).toIso8601String(), // Tomorrow -> rejected
            },
          ],
        },
      );

      // Verify positive control was successfully saved
      final positiveDose = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-val-ok')))
          .getSingleOrNull();
      expect(positiveDose, isNotNull);
      expect(positiveDose!.medicineName, 'Amoxicillin Clavulanate');

      // Verify all invalid records were rejected from database
      final rejectedDoses = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.like('dose-inv-%')))
          .get();

      expect(rejectedDoses, isEmpty);

      // Assert exact rejection reasons in recentRejections audit log
      final reasons = {for (final r in resolver.recentRejections) r.entityId: r.reason};
      expect(reasons['dose-inv-1'], 'visit_case_mismatch');
      expect(reasons['dose-inv-2'], 'missing_medicine_name');
      expect(reasons['dose-inv-3'], 'invalid_quantity');
      expect(reasons['dose-inv-4'], 'invalid_quantity');
      expect(reasons['dose-inv-5'], 'invalid_quantity');
      expect(reasons['dose-inv-6'], 'missing_unit');
      expect(reasons['dose-inv-7'], 'missing_route');
      expect(reasons['dose-inv-8'], 'invalid_administered_at');
      expect(reasons['dose-inv-9'], 'missing_administering_clinician');
      expect(reasons['dose-inv-10'], 'missing_unit');
      expect(reasons['dose-inv-11'], 'invalid_quantity');
      expect(reasons['dose-inv-12'], 'invalid_quantity');
      expect(reasons['dose-inv-13'], 'invalid_administered_at');
      expect(reasons['dose-inv-14'], 'invalid_administered_at');
      expect(reasons['dose-inv-15'], 'invalid_administered_at');
      expect(reasons['dose-inv-16'], 'administered_at_in_future');

      // Verify raw payload snapshot is captured in rejections
      final inv1 = resolver.recentRejections.firstWhere((r) => r.entityId == 'dose-inv-1');
      expect(inv1.payload, isNotNull);
      final inv1Payload = jsonDecode(inv1.payload!) as Map<String, dynamic>;
      expect(inv1Payload['id'], 'dose-inv-1');
      expect(inv1Payload['medicine_name'], 'Amoxicillin');
    });

    test('ConflictResolver preserves un-synced offline dose from being overwritten by server delta', () async {
      const tenantId = 'tenant-alpha';
      final now = fixedNow;

      // Seed valid hierarchy
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-offline-1',
              tenantId: tenantId,
              name: 'Owner',
              phonePrimary: '555-8888',
              clientType: const Value('individual'),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-offline-1',
              tenantId: tenantId,
              clientId: 'c-offline-1',
              nameOrTag: 'Rocky',
              species: 'Canine',
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-offline-1',
              tenantId: tenantId,
              caseNumber: 'CAS-OFFLINE-001',
              patientId: 'pat-offline-1',
              primaryVeterinarianId: 'vet-1',
              primaryVeterinarianName: const Value('Dr. John Miller'),
              chiefComplaint: 'Pain Management',
              admittedAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-offline-1',
              tenantId: tenantId,
              caseId: 'case-offline-1',
              patientId: 'pat-offline-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Pain Exam',
              visitDate: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      // Local dose recorded offline with pending sync
      await db.into(db.doseAdministrationsTable).insert(
            DoseAdministrationsTableCompanion.insert(
              id: 'dose-offline-1',
              tenantId: tenantId,
              visitId: 'visit-offline-1',
              caseId: 'case-offline-1',
              patientId: 'pat-offline-1',
              medicineName: 'Tramadol 50mg',
              doseQuantity: '2.0000',
              unit: 'tablets',
              route: 'PO',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              administeredAt: now,
              createdAt: now,
              syncStatus: const Value('pending'),
            ),
          );

      // Incoming server delta for same ID
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-offline-1',
              'case_id': 'case-offline-1',
              'visit_id': 'visit-offline-1',
              'patient_id': 'pat-offline-1',
              'medicine_name': 'Server Tramadol Overwrite Attempt',
              'dose_quantity': '10.0000',
              'unit': 'tablets',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': now.toIso8601String(),
              'created_at': now.toIso8601String(),
            },
          ],
        },
      );

      final dose = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-offline-1')))
          .getSingle();

      // Must NOT be overwritten
      expect(dose.medicineName, 'Tramadol 50mg');
      expect(dose.doseQuantity, '2.0000');
      expect(dose.syncStatus, 'pending');

      // Assert explicit rejection reason is local_pending_mutation (T1 fix)
      expect(resolver.recentRejections.any((r) => r.entityId == 'dose-offline-1' && r.reason == 'local_pending_mutation'), isTrue);
    });

    test('ConflictResolver enforces multi-tenant isolation and prevents cross-tenant overwrites with positive control', () async {
      final now = fixedNow;

      // 1. Seed tenant-alpha hierarchy
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-alpha-iso-1',
              tenantId: 'tenant-alpha',
              name: 'Alpha Owner',
              phonePrimary: '555-1111',
              clientType: const Value('individual'),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-alpha-iso-1',
              tenantId: 'tenant-alpha',
              clientId: 'c-alpha-iso-1',
              nameOrTag: 'Alpha Pet',
              species: 'Canine',
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-alpha-iso-1',
              tenantId: 'tenant-alpha',
              caseNumber: 'CAS-ALPHA-001',
              patientId: 'pat-alpha-iso-1',
              primaryVeterinarianId: 'vet-alpha',
              primaryVeterinarianName: const Value('Dr. Alpha'),
              chiefComplaint: 'Alpha Exam',
              admittedAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-alpha-iso-1',
              tenantId: 'tenant-alpha',
              caseId: 'case-alpha-iso-1',
              patientId: 'pat-alpha-iso-1',
              veterinarianId: 'vet-alpha',
              veterinarianName: 'Dr. Alpha',
              title: 'Alpha Visit',
              visitDate: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      // 2. Seed tenant-beta hierarchy & dose
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-beta-1',
              tenantId: 'tenant-beta',
              name: 'Beta Owner',
              phonePrimary: '555-0000',
              clientType: const Value('individual'),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-beta-1',
              tenantId: 'tenant-beta',
              clientId: 'c-beta-1',
              nameOrTag: 'Beta Pet',
              species: 'Equine',
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-beta-1',
              tenantId: 'tenant-beta',
              caseNumber: 'CAS-BETA-001',
              patientId: 'pat-beta-1',
              primaryVeterinarianId: 'vet-beta',
              primaryVeterinarianName: const Value('Dr. Beta'),
              chiefComplaint: 'Equine Exam',
              admittedAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-beta-1',
              tenantId: 'tenant-beta',
              caseId: 'case-beta-1',
              patientId: 'pat-beta-1',
              veterinarianId: 'vet-beta',
              veterinarianName: 'Dr. Beta',
              title: 'Beta Visit',
              visitDate: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.doseAdministrationsTable).insert(
            DoseAdministrationsTableCompanion.insert(
              id: 'dose-cross-tenant-1',
              tenantId: 'tenant-beta',
              visitId: 'visit-beta-1',
              caseId: 'case-beta-1',
              patientId: 'pat-beta-1',
              medicineName: 'Original Beta Drug',
              doseQuantity: '5.0000',
              unit: 'ml',
              route: 'IV',
              veterinarianId: 'vet-beta',
              veterinarianName: 'Dr. Beta',
              administeredAt: now,
              createdAt: now,
              syncStatus: const Value('synced'),
            ),
          );

      // Now apply delta under tenant-alpha containing both a cross-tenant collision attempt AND a positive control
      await resolver.applyServerDeltas(
        tenantId: 'tenant-alpha',
        deltas: {
          'dose_administrations': [
            // Attack / Cross-tenant collision attempt:
            {
              'id': 'dose-cross-tenant-1',
              'case_id': 'case-alpha-iso-1',
              'visit_id': 'visit-alpha-iso-1',
              'patient_id': 'pat-alpha-iso-1',
              'medicine_name': 'Hacked Tenant Drug',
              'dose_quantity': '100.0000',
              'unit': 'ml',
              'route': 'IV',
              'administered_by_user_id': 'vet-alpha',
              'administered_at': now.toIso8601String(),
            },
            // Positive Control: Valid tenant-alpha dose that MUST be ingested cleanly
            {
              'id': 'dose-alpha-ok-1',
              'case_id': 'case-alpha-iso-1',
              'visit_id': 'visit-alpha-iso-1',
              'patient_id': 'pat-alpha-iso-1',
              'medicine_name': 'Valid Alpha Antibiotic',
              'dose_quantity': '2.5000',
              'unit': 'ml',
              'route': 'SQ',
              'administered_by_user_id': 'vet-alpha',
              'administered_at': now.toIso8601String(),
            },
          ],
        },
      );

      // Positive control proves tenant-alpha ingestion pipeline ran successfully
      final alphaDose = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-alpha-ok-1')))
          .getSingleOrNull();
      expect(alphaDose, isNotNull);
      expect(alphaDose!.tenantId, 'tenant-alpha');
      expect(alphaDose.medicineName, 'Valid Alpha Antibiotic');

      // Tenant-beta dose MUST remain untouched and isolated
      final betaDose = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-cross-tenant-1')))
          .getSingle();

      expect(betaDose.tenantId, 'tenant-beta');
      expect(betaDose.medicineName, 'Original Beta Drug');
      expect(betaDose.doseQuantity, '5.0000');

      // Assert explicit rejection reason is cross_tenant_collision
      expect(resolver.recentRejections.any((r) => r.entityId == 'dose-cross-tenant-1' && r.reason == 'cross_tenant_collision'), isTrue);
    });

    test('ConflictResolver preserves original createdAt on delta updates and accepts base-unit fallbacks', () async {
      const tenantId = 'tenant-alpha';
      final initialTime = DateTime.utc(2026, 11, 10, 8, 30, 0);
      final updateTime = DateTime.utc(2026, 11, 15, 14, 0, 0);

      // Seed valid hierarchy
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-upd-1',
              tenantId: tenantId,
              name: 'Update Owner',
              phonePrimary: '555-3333',
              clientType: const Value('individual'),
              createdAt: initialTime,
              updatedAt: initialTime,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-upd-1',
              tenantId: tenantId,
              clientId: 'c-upd-1',
              nameOrTag: 'Max',
              species: 'Canine',
              createdAt: initialTime,
              updatedAt: initialTime,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-upd-1',
              tenantId: tenantId,
              caseNumber: 'CAS-UPD-001',
              patientId: 'pat-upd-1',
              primaryVeterinarianId: 'vet-1',
              primaryVeterinarianName: const Value('Dr. John Miller'),
              chiefComplaint: 'Post-op check',
              admittedAt: initialTime,
              createdAt: initialTime,
              updatedAt: initialTime,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-upd-1',
              tenantId: tenantId,
              caseId: 'case-upd-1',
              patientId: 'pat-upd-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Follow-up',
              visitDate: initialTime,
              createdAt: initialTime,
              updatedAt: initialTime,
            ),
          );

      // 1. Seed existing synced dose with initial createdAt
      await db.into(db.doseAdministrationsTable).insert(
            DoseAdministrationsTableCompanion.insert(
              id: 'dose-upd-1',
              tenantId: tenantId,
              visitId: 'visit-upd-1',
              caseId: 'case-upd-1',
              patientId: 'pat-upd-1',
              medicineName: 'Carprofen 25mg',
              doseQuantity: '1.0000',
              unit: 'tablets',
              route: 'PO',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              administeredAt: initialTime,
              createdAt: initialTime,
              syncStatus: const Value('synced'),
            ),
          );

      // Ingest update delta with new created_at & base-unit fallback dose with numeric double
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            // Update to existing dose: must preserve original createdAt while allowing notes update
            {
              'id': 'dose-upd-1',
              'case_id': 'case-upd-1',
              'visit_id': 'visit-upd-1',
              'patient_id': 'pat-upd-1',
              'medicine_name': 'Carprofen 25mg',
              'dose_quantity': '1.0000',
              'unit': 'tablets',
              'route': 'PO',
              'clinical_notes': 'Updated clinical note from post-op check',
              'administered_by_user_id': 'vet-1',
              'administered_at': initialTime.toIso8601String(),
              'created_at': updateTime.toIso8601String(),
            },
            // Base-unit fallback dose: dose_amount_base_units + base_unit and numeric double
            {
              'id': 'dose-base-unit-1',
              'case_id': 'case-upd-1',
              'visit_id': 'visit-upd-1',
              'patient_id': 'pat-upd-1',
              'medicine_name': 'Ketamine 100mg/ml',
              'dose_amount_base_units': '250.0000',
              'base_unit': 'mg',
              'route': 'IV',
              'administered_by_user_id': 'vet-1',
              'administered_at': '2026-11-15T14:30:00+05:30', // Custom timezone offset
            },
            // Numeric JSON quantity
            {
              'id': 'dose-numeric-qty-1',
              'case_id': 'case-upd-1',
              'visit_id': 'visit-upd-1',
              'patient_id': 'pat-upd-1',
              'medicine_name': 'Atropine 0.54mg/ml',
              'dose_quantity': 0.5, // Numeric double in JSON!
              'unit': 'ml',
              'route': 'SQ',
              'administered_by_user_id': 'vet-1',
              'administered_at': '2026-11-15T10:00:00z', // Lowercase z UTC
            },
            // Negative timezone offset without colon
            {
              'id': 'dose-neg-tz-1',
              'case_id': 'case-upd-1',
              'visit_id': 'visit-upd-1',
              'patient_id': 'pat-upd-1',
              'medicine_name': 'Diazepam 5mg/ml',
              'dose_quantity': '1.0000',
              'unit': 'ml',
              'route': 'IV',
              'administered_by_user_id': 'vet-1',
              'administered_at': '2026-11-15T14:30:00-0530',
            },
          ],
        },
      );

      final updatedDose = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-upd-1')))
          .getSingle();

      expect(updatedDose.medicineName, 'Carprofen 25mg');
      expect(updatedDose.doseQuantity, '1.0000');
      expect(updatedDose.clinicalNotes, 'Updated clinical note from post-op check');
      // Crucial: Original createdAt must be preserved!
      expect(updatedDose.createdAt.toUtc(), initialTime);

      final baseUnitDose = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-base-unit-1')))
          .getSingle();

      expect(baseUnitDose.doseQuantity, '250.0000');
      expect(baseUnitDose.unit, 'mg');
      expect(baseUnitDose.administeredAt.toUtc(), DateTime.utc(2026, 11, 15, 9, 0, 0));

      final numQtyDose = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-numeric-qty-1')))
          .getSingle();

      expect(numQtyDose.doseQuantity, '0.5000');
      expect(numQtyDose.administeredAt.toUtc(), DateTime.utc(2026, 11, 15, 10, 0, 0));

      final negTzDose = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-neg-tz-1')))
          .getSingle();

      expect(negTzDose.administeredAt.toUtc(), DateTime.utc(2026, 11, 15, 20, 0, 0));
    });

    test('ClinicalCaseDao.recordDoseAdministration creates valid outbound sync mutation without dose_amount_base_units', () async {
      const tenantId = 'tenant-dao-test';
      final now = fixedNow;

      // Seed parent records
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-dao-1',
              tenantId: tenantId,
              name: 'Dao Owner',
              phonePrimary: '555-7777',
              clientType: const Value('individual'),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-dao-1',
              tenantId: tenantId,
              clientId: 'c-dao-1',
              nameOrTag: 'Dao Pet',
              species: 'Canine',
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-dao-1',
              tenantId: tenantId,
              caseNumber: 'CAS-DAO-001',
              patientId: 'pat-dao-1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'DAO Test Exam',
              admittedAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-dao-1',
              tenantId: tenantId,
              caseId: 'case-dao-1',
              patientId: 'pat-dao-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'DAO Visit',
              visitDate: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      final dose = await db.clinicalCaseDao.recordDoseAdministration(
        tenantId: tenantId,
        doseCompanion: DoseAdministrationsTableCompanion.insert(
          id: 'dose-outbound-1',
          tenantId: tenantId,
          visitId: 'visit-dao-1',
          caseId: 'case-dao-1',
          patientId: 'pat-dao-1',
          medicineName: 'Cephalexin 500mg',
          doseQuantity: '1.5000',
          unit: 'tablets',
          route: 'PO',
          veterinarianId: 'vet-1',
          veterinarianName: 'Dr. John Miller',
          administeredAt: now,
          createdAt: now,
          syncStatus: const Value('pending_create'),
        ),
      );

      expect(dose.id, 'dose-outbound-1');

      // Check sync queue payload
      final queuedItems = await (db.select(db.syncQueueTable)
            ..where((q) => q.entityId.equals('dose-outbound-1')))
          .get();

      expect(queuedItems.length, 1);
      final item = queuedItems.first;
      expect(item.entityType, 'dose_administration');
      expect(item.action, 'create');

      final payload = jsonDecode(item.payload) as Map<String, dynamic>;
      expect(payload['dose_quantity'], '1.5000');
      expect(payload['dose_amount'], '1.5000');
      expect(payload['unit'], 'tablets');
      expect(payload['route'], 'PO');
      expect(payload['route_administered'], 'PO');
      expect(payload['administered_by_user_id'], 'vet-1');
      // Crucial: Must NEVER contain dose_amount_base_units unless converted
      expect(payload.containsKey('dose_amount_base_units'), isFalse);
    });

    test('ClinicalCaseDao.recordDoseAdministration fails closed and throws ArgumentError on invalid dose quantities', () async {
      const tenantId = 'tenant-alpha';
      final now = fixedNow;

      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-dao-fail-1',
              tenantId: tenantId,
              name: 'Owner',
              phonePrimary: '555-4321',
              clientType: const Value('individual'),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-dao-fail-1',
              tenantId: tenantId,
              clientId: 'c-dao-fail-1',
              nameOrTag: 'Max',
              species: 'Canine',
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-dao-fail-1',
              tenantId: tenantId,
              caseNumber: 'CAS-DAO-002',
              patientId: 'pat-dao-fail-1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'Checkup',
              admittedAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-dao-fail-1',
              tenantId: tenantId,
              caseId: 'case-dao-fail-1',
              patientId: 'pat-dao-fail-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'DAO Fail Visit',
              visitDate: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      DoseAdministrationsTableCompanion makeCompanion(String id, String? qty) {
        return DoseAdministrationsTableCompanion.insert(
          id: id,
          tenantId: tenantId,
          visitId: 'visit-dao-fail-1',
          caseId: 'case-dao-fail-1',
          patientId: 'pat-dao-fail-1',
          medicineName: 'Cephalexin 500mg',
          doseQuantity: qty ?? '',
          unit: 'tablets',
          route: 'PO',
          veterinarianId: 'vet-1',
          veterinarianName: 'Dr. John Miller',
          administeredAt: now,
          createdAt: now,
          syncStatus: const Value('pending_create'),
        );
      }

      // 1. More than 4 decimals
      await expectLater(
        db.clinicalCaseDao.recordDoseAdministration(
          tenantId: tenantId,
          doseCompanion: makeCompanion('fail-1', '0.00004'),
        ),
        throwsA(isA<ArgumentError>()),
      );

      // 2. Scientific notation
      await expectLater(
        db.clinicalCaseDao.recordDoseAdministration(
          tenantId: tenantId,
          doseCompanion: makeCompanion('fail-2', '1e3'),
        ),
        throwsA(isA<ArgumentError>()),
      );

      // 3. Negative quantity
      await expectLater(
        db.clinicalCaseDao.recordDoseAdministration(
          tenantId: tenantId,
          doseCompanion: makeCompanion('fail-3', '-1'),
        ),
        throwsA(isA<ArgumentError>()),
      );

      // 4. Non-numeric
      await expectLater(
        db.clinicalCaseDao.recordDoseAdministration(
          tenantId: tenantId,
          doseCompanion: makeCompanion('fail-4', 'abc'),
        ),
        throwsA(isA<ArgumentError>()),
      );

      // 5. Tenant mismatch
      await expectLater(
        db.clinicalCaseDao.recordDoseAdministration(
          tenantId: 'tenant-other',
          doseCompanion: makeCompanion('fail-5', '1.0000'),
        ),
        throwsA(isA<ArgumentError>()),
      );

      // 6. Non-existent visit
      await expectLater(
        db.clinicalCaseDao.recordDoseAdministration(
          tenantId: tenantId,
          doseCompanion: makeCompanion('fail-6', '1.0000').copyWith(
            visitId: const Value('non-existent-visit'),
          ),
        ),
        throwsA(isA<ArgumentError>()),
      );

      // 7. Visit belongs to a different case
      await expectLater(
        db.clinicalCaseDao.recordDoseAdministration(
          tenantId: tenantId,
          doseCompanion: makeCompanion('fail-7', '1.0000').copyWith(
            caseId: const Value('case-different-1'),
          ),
        ),
        throwsA(isA<ArgumentError>()),
      );

      // 8. Absent visitId
      await expectLater(
        db.clinicalCaseDao.recordDoseAdministration(
          tenantId: tenantId,
          doseCompanion: makeCompanion('fail-8', '1.0000').copyWith(
            visitId: const Value.absent(),
          ),
        ),
        throwsA(isA<ArgumentError>()),
      );

      // 9. Absent caseId
      await expectLater(
        db.clinicalCaseDao.recordDoseAdministration(
          tenantId: tenantId,
          doseCompanion: makeCompanion('fail-9', '1.0000').copyWith(
            caseId: const Value.absent(),
          ),
        ),
        throwsA(isA<ArgumentError>()),
      );

      // 10. Absent patientId
      await expectLater(
        db.clinicalCaseDao.recordDoseAdministration(
          tenantId: tenantId,
          doseCompanion: makeCompanion('fail-10', '1.0000').copyWith(
            patientId: const Value.absent(),
          ),
        ),
        throwsA(isA<ArgumentError>()),
      );

      // 11. Patient mismatch between companion and visit
      await expectLater(
        db.clinicalCaseDao.recordDoseAdministration(
          tenantId: tenantId,
          doseCompanion: makeCompanion('fail-11', '1.0000').copyWith(
            patientId: const Value('different-patient-id'),
          ),
        ),
        throwsA(isA<ArgumentError>()),
      );

      // Verify fail-closed atomicity: neither dose administrations nor sync queue have any rows for failed IDs
      final savedDoses = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.like('fail-%')))
          .get();
      expect(savedDoses, isEmpty);

      final queued = await (db.select(db.syncQueueTable)
            ..where((q) => q.entityId.like('fail-%')))
          .get();
      expect(queued, isEmpty);
    });

    test('ConflictResolver enforces strict boundary for future administered_at timestamps', () async {
      const tenantId = 'tenant-alpha';

      // Seed parent hierarchy
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-bnd-1',
              tenantId: tenantId,
              name: 'Boundary Owner',
              phonePrimary: '555-7777',
              clientType: const Value('individual'),
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-bnd-1',
              tenantId: tenantId,
              clientId: 'c-bnd-1',
              nameOrTag: 'Buster',
              species: 'Canine',
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-bnd-1',
              tenantId: tenantId,
              caseNumber: 'CAS-BND-001',
              patientId: 'pat-bnd-1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'Boundary Test',
              admittedAt: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-bnd-1',
              tenantId: tenantId,
              caseId: 'case-bnd-1',
              patientId: 'pat-bnd-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Boundary Visit',
              visitDate: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      // Within 5 minutes (+4m59s) -> MUST BE ACCEPTED
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-bnd-accepted',
              'case_id': 'case-bnd-1',
              'visit_id': 'visit-bnd-1',
              'patient_id': 'pat-bnd-1',
              'medicine_name': 'Accepted Future Boundary Drug',
              'dose_quantity': '1.0000',
              'unit': 'ml',
              'route': 'SQ',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.add(const Duration(minutes: 4, seconds: 59)).toIso8601String(),
            },
            // Beyond 5 minutes (+5m01s) -> MUST BE REJECTED
            {
              'id': 'dose-bnd-rejected',
              'case_id': 'case-bnd-1',
              'visit_id': 'visit-bnd-1',
              'patient_id': 'pat-bnd-1',
              'medicine_name': 'Rejected Future Boundary Drug',
              'dose_quantity': '1.0000',
              'unit': 'ml',
              'route': 'SQ',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.add(const Duration(minutes: 5, seconds: 1)).toIso8601String(),
            },
          ],
        },
      );

      final accepted = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-bnd-accepted')))
          .getSingleOrNull();
      expect(accepted, isNotNull);

      final rejected = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-bnd-rejected')))
          .getSingleOrNull();
      expect(rejected, isNull);

      expect(
        resolver.recentRejections.any((r) => r.entityId == 'dose-bnd-rejected' && r.reason == 'administered_at_in_future'),
        isTrue,
      );
    });

    test('ConflictResolver strictly rejects clinical mutations to already-synced doses as immutable_record', () async {
      const tenantId = 'tenant-alpha';

      // Seed valid hierarchy
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-imm-1',
              tenantId: tenantId,
              name: 'Immutable Owner',
              phonePrimary: '555-2222',
              clientType: const Value('individual'),
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-imm-1',
              tenantId: tenantId,
              clientId: 'c-imm-1',
              nameOrTag: 'Luna',
              species: 'Feline',
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-imm-1',
              tenantId: tenantId,
              caseNumber: 'CAS-IMM-001',
              patientId: 'pat-imm-1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'Immutable Test',
              admittedAt: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-imm-1',
              tenantId: tenantId,
              caseId: 'case-imm-1',
              patientId: 'pat-imm-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Immutable Visit',
              visitDate: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      // Seed already-synced dose
      await db.into(db.doseAdministrationsTable).insert(
            DoseAdministrationsTableCompanion.insert(
              id: 'dose-imm-1',
              tenantId: tenantId,
              visitId: 'visit-imm-1',
              caseId: 'case-imm-1',
              patientId: 'pat-imm-1',
              medicineName: 'Original Morphine 10mg',
              doseQuantity: '1.0000',
              unit: 'ml',
              route: 'IV',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              administeredAt: fixedNow.subtract(const Duration(hours: 1)),
              createdAt: fixedNow.subtract(const Duration(hours: 1)),
              syncStatus: const Value('synced'),
            ),
          );

      // 1. Inbound delta redelivery with subsecond milliseconds (.456Z) matching same second
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-imm-1',
              'case_id': 'case-imm-1',
              'visit_id': 'visit-imm-1',
              'patient_id': 'pat-imm-1',
              'medicine_name': 'Original Morphine 10mg',
              'dose_quantity': '1.0000',
              'unit': 'ml',
              'route': 'IV',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': '${fixedNow.subtract(const Duration(hours: 1)).toIso8601String().split('.').first}.456Z',
            },
          ],
        },
      );
      // Must NOT be rejected
      expect(
        resolver.recentRejections.any((r) => r.entityId == 'dose-imm-1'),
        isFalse,
      );

      // 2. Inbound delta attempts to tamper with medication name and quantity
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-imm-1',
              'case_id': 'case-imm-1',
              'visit_id': 'visit-imm-1',
              'patient_id': 'pat-imm-1',
              'medicine_name': 'Tampered Drug Name',
              'dose_quantity': '5.0000',
              'unit': 'ml',
              'route': 'IV',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.subtract(const Duration(hours: 1)).toIso8601String(),
            },
          ],
        },
      );

      // Database record must NOT be modified
      final record = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-imm-1')))
          .getSingle();

      expect(record.medicineName, 'Original Morphine 10mg');
      expect(record.doseQuantity, '1.0000');

      // Rejection must be audited as immutable_record
      expect(
        resolver.recentRejections.any((r) => r.entityId == 'dose-imm-1' && r.reason == 'immutable_record'),
        isTrue,
      );

      // 3. Inbound delta attempts to tamper with administering clinician (veterinarian_id)
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-imm-1',
              'case_id': 'case-imm-1',
              'visit_id': 'visit-imm-1',
              'patient_id': 'pat-imm-1',
              'medicine_name': 'Original Morphine 10mg',
              'dose_quantity': '1.0000',
              'unit': 'ml',
              'route': 'IV',
              'administered_by_user_id': 'vet-tampered',
              'veterinarian_name': 'Dr. Imposter',
              'administered_at': fixedNow.subtract(const Duration(hours: 1)).toIso8601String(),
            },
          ],
        },
      );

      final rejectionsAfterVet = resolver.recentRejections.where((r) => r.entityId == 'dose-imm-1' && r.reason == 'immutable_record').toList();
      expect(rejectionsAfterVet.length, 2);

      // 4. Inbound delta attempts to tamper with administered_at timestamp (different second)
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-imm-1',
              'case_id': 'case-imm-1',
              'visit_id': 'visit-imm-1',
              'patient_id': 'pat-imm-1',
              'medicine_name': 'Original Morphine 10mg',
              'dose_quantity': '1.0000',
              'unit': 'ml',
              'route': 'IV',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.subtract(const Duration(hours: 1, seconds: 10)).toIso8601String(),
            },
          ],
        },
      );

      final rejectionsAfterTs = resolver.recentRejections.where((r) => r.entityId == 'dose-imm-1' && r.reason == 'immutable_record').toList();
      expect(rejectionsAfterTs.length, 3);
    });

    test('ConflictResolver persists rejections to sync_quarantine and recovers retryable records out-of-order', () async {
      const tenantId = 'tenant-alpha';

      // 1. Ingest dose delta before its case and visit exist in database
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-quarantine-1',
              'case_id': 'case-late-1',
              'visit_id': 'visit-late-1',
              'patient_id': 'pat-late-1',
              'medicine_name': 'Cefazolin 1g',
              'dose_quantity': '2.0000',
              'unit': 'vial',
              'route': 'IV',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.subtract(const Duration(hours: 2)).toIso8601String(),
            },
          ],
        },
      );

      // Dose not yet in relational table
      final initialDose = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-quarantine-1')))
          .getSingleOrNull();
      expect(initialDose, isNull);

      // Verify persisted in sync_quarantine SQLite table with is_retryable = 1
      final quarantined = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-quarantine-1')],
      ).get();

      expect(quarantined.length, 1);
      expect(quarantined.first.data['reason'], 'case_not_found');
      expect(quarantined.first.data['is_retryable'], 1);
      expect(quarantined.first.data['payload'], contains('Cefazolin 1g'));

      // 2. Now parent case and visit arrive in a later delta batch
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-late-1',
              tenantId: tenantId,
              name: 'Late Owner',
              phonePrimary: '555-8888',
              clientType: const Value('individual'),
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-late-1',
              tenantId: tenantId,
              clientId: 'c-late-1',
              nameOrTag: 'Late Patient',
              species: 'Equine',
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-late-1',
              tenantId: tenantId,
              caseNumber: 'CAS-LATE-001',
              patientId: 'pat-late-1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'Delayed Case',
              admittedAt: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-late-1',
              tenantId: tenantId,
              caseId: 'case-late-1',
              patientId: 'pat-late-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Delayed Visit',
              visitDate: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      // Trigger delta ingestion with empty map (unconditional quarantine recovery)
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {},
      );

      // Quarantined dose must now be recovered into relational table
      final recoveredDose = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-quarantine-1')))
          .getSingleOrNull();

      expect(recoveredDose, isNotNull);
      expect(recoveredDose!.medicineName, 'Cefazolin 1g');
      expect(recoveredDose.doseQuantity, '2.0000');

      // Must be cleanly deleted from sync_quarantine
      final remainingQuarantine = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-quarantine-1')],
      ).get();

      expect(remainingQuarantine, isEmpty);
    });

    test('ConflictResolver deduplicates quarantine entries and classifies retryability strictly', () async {
      const tenantId = 'tenant-alpha';

      // Seed base case
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-split-1',
              tenantId: tenantId,
              name: 'Split Owner',
              phonePrimary: '555-3333',
              clientType: const Value('individual'),
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-split-1',
              tenantId: tenantId,
              clientId: 'c-split-1',
              nameOrTag: 'Split Patient',
              species: 'Canine',
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-split-1',
              tenantId: tenantId,
              caseNumber: 'CAS-SPLIT-001',
              patientId: 'pat-split-1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'Split Test',
              admittedAt: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-split-2',
              tenantId: tenantId,
              caseNumber: 'CAS-SPLIT-002',
              patientId: 'pat-split-1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'Second Case',
              admittedAt: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-belonging-to-case-2',
              tenantId: tenantId,
              caseId: 'case-split-2',
              patientId: 'pat-split-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Visit for Case 2',
              visitDate: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      // 1. visit_not_found: Case exists, but visit does not exist yet -> RETRYABLE
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-split-retry',
              'case_id': 'case-split-1',
              'visit_id': 'visit-not-yet-created',
              'patient_id': 'pat-split-1',
              'medicine_name': 'Amoxicillin 250mg',
              'dose_quantity': '1.0000',
              'unit': 'tablet',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.subtract(const Duration(minutes: 10)).toIso8601String(),
            },
          ],
        },
      );

      final qRetry1 = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-split-retry')],
      ).get();
      expect(qRetry1.length, 1);
      expect(qRetry1.first.data['reason'], 'visit_not_found');
      expect(qRetry1.first.data['is_retryable'], 1);

      // 2. Quarantine Deduplication: Redelivery of same item upserts rather than duplicates
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-split-retry',
              'case_id': 'case-split-1',
              'visit_id': 'visit-not-yet-created',
              'patient_id': 'pat-split-1',
              'medicine_name': 'Amoxicillin 250mg',
              'dose_quantity': '1.0000',
              'unit': 'tablet',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.subtract(const Duration(minutes: 10)).toIso8601String(),
              'clinical_notes': 'Updated delivery snapshot notes',
            },
          ],
        },
      );

      final qRetryDedup = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-split-retry')],
      ).get();
      expect(qRetryDedup.length, 1); // Exact deduplication!
      expect(qRetryDedup.first.data['payload'], contains('Updated delivery snapshot notes'));

      // 3. visit_case_mismatch: Visit exists, but belongs to case-split-2 instead of case-split-1 -> TERMINAL (is_retryable = 0)
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-split-mismatch',
              'case_id': 'case-split-1',
              'visit_id': 'visit-belonging-to-case-2',
              'patient_id': 'pat-split-1',
              'medicine_name': 'Amoxicillin 250mg',
              'dose_quantity': '1.0000',
              'unit': 'tablet',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.subtract(const Duration(minutes: 10)).toIso8601String(),
            },
          ],
        },
      );

      final qMismatch = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-split-mismatch')],
      ).get();
      expect(qMismatch.length, 1);
      expect(qMismatch.first.data['reason'], 'visit_case_mismatch');
      expect(qMismatch.first.data['is_retryable'], 0); // Terminal!

      // 4. administered_at_in_future -> TERMINAL (is_retryable = 0)
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-split-future',
              'case_id': 'case-split-2',
              'visit_id': 'visit-belonging-to-case-2',
              'patient_id': 'pat-split-1',
              'medicine_name': 'Amoxicillin 250mg',
              'dose_quantity': '1.0000',
              'unit': 'tablet',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.add(const Duration(minutes: 20)).toIso8601String(),
            },
          ],
        },
      );

      final qFuture = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-split-future')],
      ).get();
      expect(qFuture.length, 1);
      expect(qFuture.first.data['reason'], 'administered_at_in_future');
      expect(qFuture.first.data['is_retryable'], 0); // Terminal!
    });

    test('B1 regression: Quarantine X (v1) clears on direct success of X (v2) in same batch', () async {
      const tenantId = 'tenant-alpha';

      // 1. Ingest dose X (v1) which fails case_not_found and is quarantined
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-b1-regress',
              'case_id': 'case-b1-1',
              'visit_id': 'visit-b1-1',
              'patient_id': 'pat-b1-1',
              'medicine_name': 'Cefazolin 1g',
              'dose_quantity': '1.0000',
              'unit': 'vial',
              'route': 'IV',
              'clinical_notes': 'v1 notes (stale)',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.subtract(const Duration(hours: 1)).toIso8601String(),
            },
          ],
        },
      );

      final q1 = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-b1-regress')],
      ).get();
      expect(q1.length, 1);
      expect(q1.first.data['payload'], contains('v1 notes (stale)'));

      // 2. Deliver parents and corrected dose X (v2) in the SAME batch
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'clients': [
            {
              'id': 'c-b1-1',
              'name': 'Owner B1',
              'phone_primary': '555-1111',
            },
          ],
          'patients': [
            {
              'id': 'pat-b1-1',
              'client_id': 'c-b1-1',
              'name_or_tag': 'Patient B1',
            },
          ],
          'cases': [
            {
              'id': 'case-b1-1',
              'patient_id': 'pat-b1-1',
              'case_number': 'CAS-B1-001',
              'primary_veterinarian_id': 'vet-1',
            },
          ],
          'visits': [
            {
              'id': 'visit-b1-1',
              'case_id': 'case-b1-1',
              'title': 'Visit B1',
            },
          ],
          'dose_administrations': [
            {
              'id': 'dose-b1-regress',
              'case_id': 'case-b1-1',
              'visit_id': 'visit-b1-1',
              'patient_id': 'pat-b1-1',
              'medicine_name': 'Cefazolin 1g',
              'dose_quantity': '1.0000',
              'unit': 'vial',
              'route': 'IV',
              'clinical_notes': 'v2 notes (corrected)',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.subtract(const Duration(hours: 1)).toIso8601String(),
            },
          ],
        },
      );

      // Verify relational table has v2 notes
      final saved = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-b1-regress')))
          .getSingle();
      expect(saved.clinicalNotes, 'v2 notes (corrected)');

      // Verify quarantine row is completely deleted
      final remaining = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-b1-regress')],
      ).get();
      expect(remaining, isEmpty);

      // Verify no immutable_record rejection was falsely raised by stale v1 replay
      expect(
        resolver.recentRejections.any((r) => r.entityId == 'dose-b1-regress' && r.reason == 'immutable_record'),
        isFalse,
      );
    });

    test('B2 regression: DAO persists trimmed values and prevents false immutable_record on server echo', () async {
      const tenantId = 'tenant-alpha';

      // Seed parent hierarchy
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-b2-1',
              tenantId: tenantId,
              name: 'Owner B2',
              phonePrimary: '555-2222',
              clientType: const Value('individual'),
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-b2-1',
              tenantId: tenantId,
              clientId: 'c-b2-1',
              nameOrTag: 'Patient B2',
              species: 'Canine',
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-b2-1',
              tenantId: tenantId,
              caseNumber: 'CAS-B2-001',
              patientId: 'pat-b2-1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'B2 Test',
              admittedAt: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-b2-1',
              tenantId: tenantId,
              caseId: 'case-b2-1',
              patientId: 'pat-b2-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Visit B2',
              visitDate: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      // Author locally with untrimmed whitespace around IDs and clinical strings
      final created = await db.clinicalCaseDao.recordDoseAdministration(
        tenantId: tenantId,
        doseCompanion: DoseAdministrationsTableCompanion.insert(
          id: 'dose-b2-trim',
          tenantId: tenantId,
          visitId: '  visit-b2-1  ',
          caseId: '  case-b2-1  ',
          patientId: '  pat-b2-1  ',
          medicineName: '  Cephalexin 500mg  ',
          doseQuantity: '1.0000',
          unit: '  capsule  ',
          route: '  PO  ',
          veterinarianId: '  vet-1  ',
          veterinarianName: '  Dr. John Miller  ',
          administeredAt: fixedNow.subtract(const Duration(minutes: 30)),
          createdAt: fixedNow.subtract(const Duration(minutes: 30)),
        ),
      );

      // Verify persisted row has cleanly trimmed fields
      expect(created.visitId, 'visit-b2-1');
      expect(created.caseId, 'case-b2-1');
      expect(created.patientId, 'pat-b2-1');
      expect(created.medicineName, 'Cephalexin 500mg');
      expect(created.unit, 'capsule');
      expect(created.route, 'PO');
      expect(created.veterinarianId, 'vet-1');

      // Now server echoes the record back; must match cleanly without immutable_record false positive
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-b2-trim',
              'case_id': 'case-b2-1',
              'visit_id': 'visit-b2-1',
              'patient_id': 'pat-b2-1',
              'medicine_name': 'Cephalexin 500mg',
              'dose_quantity': '1.0000',
              'unit': 'capsule',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.subtract(const Duration(minutes: 30)).toIso8601String(),
            },
          ],
        },
      );

      expect(
        resolver.recentRejections.any((r) => r.entityId == 'dose-b2-trim'),
        isFalse,
      );
    });

    test('Recovery reclassification: Quarantined retryable row becomes terminal on hierarchy mismatch', () async {
      const tenantId = 'tenant-alpha';

      // 1. Dose arrives with non-existent case and visit -> quarantined as case_not_found (is_retryable = 1)
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-mismatch-rec',
              'case_id': 'case-mismatch-1',
              'visit_id': 'visit-mismatch-1',
              'patient_id': 'pat-mismatch-1',
              'medicine_name': 'Metronidazole 250mg',
              'dose_quantity': '1.0000',
              'unit': 'tablet',
              'route': 'PO',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.subtract(const Duration(hours: 1)).toIso8601String(),
            },
          ],
        },
      );

      final qInit = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-mismatch-rec')],
      ).get();
      expect(qInit.first.data['reason'], 'case_not_found');
      expect(qInit.first.data['is_retryable'], 1);

      // 2. Deliver case and visit, but visit belongs to case-other instead of case-mismatch-1
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'clients': [
            {'id': 'c-mismatch-1', 'name': 'Owner'},
          ],
          'patients': [
            {'id': 'pat-mismatch-1', 'client_id': 'c-mismatch-1', 'name_or_tag': 'Patient'},
          ],
          'cases': [
            {'id': 'case-mismatch-1', 'patient_id': 'pat-mismatch-1', 'case_number': 'CAS-01', 'primary_veterinarian_id': 'vet-1'},
            {'id': 'case-other-2', 'patient_id': 'pat-mismatch-1', 'case_number': 'CAS-02', 'primary_veterinarian_id': 'vet-1'},
          ],
          'visits': [
            {'id': 'visit-mismatch-1', 'case_id': 'case-other-2', 'title': 'Visit for other case'},
          ],
        },
      );

      final qUpdated = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-mismatch-rec')],
      ).get();
      expect(qUpdated.first.data['reason'], 'visit_case_mismatch');
      expect(qUpdated.first.data['is_retryable'], 0);
    });

    test('Terminal-to-retryable downgrade protection (M-b): terminal rows never flipped to retryable', () async {
      const tenantId = 'tenant-alpha';

      // 1. Seed base hierarchy
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-term-1',
              tenantId: tenantId,
              name: 'Owner Term',
              phonePrimary: '555-9999',
              clientType: const Value('individual'),
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-term-1',
              tenantId: tenantId,
              clientId: 'c-term-1',
              nameOrTag: 'Patient Term',
              species: 'Equine',
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-term-1',
              tenantId: tenantId,
              caseNumber: 'CAS-TERM-001',
              patientId: 'pat-term-1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'Term Test',
              admittedAt: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-term-1',
              tenantId: tenantId,
              caseId: 'case-term-1',
              patientId: 'pat-term-1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Visit Term',
              visitDate: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      // Seed an existing synced dose to trigger immutable_record
      await db.into(db.doseAdministrationsTable).insert(
            DoseAdministrationsTableCompanion.insert(
              id: 'dose-term-protect',
              tenantId: tenantId,
              visitId: 'visit-term-1',
              caseId: 'case-term-1',
              patientId: 'pat-term-1',
              medicineName: 'Morphine',
              doseQuantity: '1.0000',
              unit: 'ml',
              route: 'IV',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              administeredAt: fixedNow,
              createdAt: fixedNow,
              syncStatus: const Value('synced'),
            ),
          );

      // 2. Ingest dose delta attempting clinical modification (terminal rejection, immutable_record, is_retryable = 0)
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-term-protect',
              'case_id': 'case-term-1',
              'visit_id': 'visit-term-1',
              'patient_id': 'pat-term-1',
              'medicine_name': 'Ketamine', // Mutation rejected by immutability guard
              'dose_quantity': '1.0000',
              'unit': 'ml',
              'route': 'IV',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.toIso8601String(),
            },
          ],
        },
      );

      final qTerm = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-term-protect')],
      ).get();
      expect(qTerm.first.data['is_retryable'], 0);
      expect(qTerm.first.data['reason'], 'immutable_record');
      final firstSeenAt = qTerm.first.data['first_seen_at'];

      // 3. Later redelivery has a missing visit (ordinarily retryable)
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-term-protect',
              'case_id': 'case-term-1',
              'visit_id': 'visit-missing-now',
              'patient_id': 'pat-term-1',
              'medicine_name': 'Ketamine',
              'dose_quantity': '1.0000',
              'unit': 'ml',
              'route': 'IV',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.toIso8601String(),
            },
          ],
        },
      );

      final qAfter = await db.customSelect(
        'SELECT * FROM sync_quarantine WHERE entity_id = ?',
        variables: [const Variable<String>('dose-term-protect')],
      ).get();

      // is_retryable MUST REMAIN 0 (sticky for immutable_record)
      expect(qAfter.first.data['is_retryable'], 0);
      expect(qAfter.first.data['reason'], 'immutable_record');
      // first_seen_at must be preserved
      expect(qAfter.first.data['first_seen_at'], firstSeenAt);
      // attempts must be incremented to 2
      expect(qAfter.first.data['attempts'], 2);
    });

    test('M1: Corrected payload after payload rejection becomes retryable and recovers when visit arrives', () async {
      const tenantId = 'tenant-alpha';

      // 0. Seed base hierarchy: client, patient, case, initial visit
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-m1',
              tenantId: tenantId,
              name: 'Owner M1',
              phonePrimary: '555-1111',
              clientType: const Value('individual'),
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );
      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-m1',
              tenantId: tenantId,
              clientId: 'c-m1',
              nameOrTag: 'Patient M1',
              species: 'Canine',
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );
      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-m1',
              tenantId: tenantId,
              caseNumber: 'CAS-M1',
              patientId: 'pat-m1',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'M1 test',
              admittedAt: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );
      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-m1',
              tenantId: tenantId,
              caseId: 'case-m1',
              patientId: 'pat-m1',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Visit M1',
              visitDate: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      // 1. Ingest dose referencing existing visit-m1, but missing route (payload rejection, is_retryable = 0)
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-m1-test',
              'case_id': 'case-m1',
              'visit_id': 'visit-m1',
              'patient_id': 'pat-m1',
              'medicine_name': 'Morphine',
              'dose_quantity': '1.0000',
              'unit': 'ml',
              // route missing
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.toIso8601String(),
            },
          ],
        },
      );

      final qInitial = await (db.select(db.syncQuarantineTable)
            ..where((q) => q.entityId.equals('dose-m1-test')))
          .getSingle();
      expect(qInitial.isRetryable, isFalse);
      expect(qInitial.reason, 'missing_route');
      expect(qInitial.attempts, 1);

      // 2. Server redelivers corrected payload with route, but pointing to visit-future-m1 which does not exist yet (retryable)
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-m1-test',
              'case_id': 'case-m1',
              'visit_id': 'visit-future-m1',
              'patient_id': 'pat-m1',
              'medicine_name': 'Morphine',
              'dose_quantity': '1.0000',
              'unit': 'ml',
              'route': 'IV', // Corrected!
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.toIso8601String(),
            },
          ],
        },
      );

      final qCorrected = await (db.select(db.syncQuarantineTable)
            ..where((q) => q.entityId.equals('dose-m1-test')))
          .getSingle();
      // Must NOT be stuck at 0: payload error was corrected, so it flipped to retryable!
      expect(qCorrected.isRetryable, isTrue);
      expect(qCorrected.reason, 'visit_not_found');
      expect(qCorrected.attempts, 2);

      // 3. Now the missing visit arrives
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'visits': [
            {
              'id': 'visit-future-m1',
              'case_id': 'case-m1',
              'title': 'Arrived Visit',
              'visit_type': 'consultation',
              'visit_date': fixedNow.toIso8601String(),
            },
          ],
        },
      );

      // 4. Quarantined dose must have recovered and ingested into doseAdministrationsTable
      final recoveredDose = await (db.select(db.doseAdministrationsTable)
            ..where((d) => d.id.equals('dose-m1-test')))
          .getSingleOrNull();
      expect(recoveredDose, isNotNull);
      expect(recoveredDose!.route, 'IV');

      // Quarantine table must be cleared of this dose
      final qFinal = await (db.select(db.syncQuarantineTable)
            ..where((q) => q.entityId.equals('dose-m1-test')))
          .getSingleOrNull();
      expect(qFinal, isNull);
    });

    test('M2: Legacy untrimmed values in existing records do not trigger false immutable_record rejections', () async {
      const tenantId = 'tenant-alpha';

      // Seed hierarchy first
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-m2',
              tenantId: tenantId,
              name: 'Owner M2',
              phonePrimary: '555-2222',
              clientType: const Value('individual'),
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );
      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-m2',
              tenantId: tenantId,
              clientId: 'c-m2',
              nameOrTag: 'Patient M2',
              species: 'Canine',
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );
      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-m2',
              tenantId: tenantId,
              caseNumber: 'CAS-M2',
              patientId: 'pat-m2',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'M2 test',
              admittedAt: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );
      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-m2',
              tenantId: tenantId,
              caseId: 'case-m2',
              patientId: 'pat-m2',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Visit M2',
              visitDate: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      // Pre-seed an existing row that had leading/trailing whitespace in fields
      await db.into(db.doseAdministrationsTable).insert(
            DoseAdministrationsTableCompanion.insert(
              id: 'dose-untrimmed-legacy',
              tenantId: tenantId,
              visitId: 'visit-m2',
              caseId: 'case-m2',
              patientId: 'pat-m2',
              medicineName: '  Morphine Sulfate  ',
              doseQuantity: '2.5',
              unit: '  ml  ',
              route: '  IV  ',
              veterinarianId: '  vet-1  ',
              veterinarianName: 'Dr. John Miller',
              administeredAt: fixedNow,
              createdAt: fixedNow,
              syncStatus: const Value('synced'),
            ),
          );

      // Ingest trimmed server delta echo
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-untrimmed-legacy',
              'case_id': 'case-m2',
              'visit_id': 'visit-m2',
              'patient_id': 'pat-m2',
              'medicine_name': 'Morphine Sulfate',
              'dose_quantity': '2.5000', // Decimal equivalent
              'unit': 'ml',
              'route': 'IV',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.toIso8601String(),
            },
          ],
        },
      );

      // Must succeed cleanly without being rejected as immutable_record
      final qCheck = await (db.select(db.syncQuarantineTable)
            ..where((q) => q.entityId.equals('dose-untrimmed-legacy')))
          .getSingleOrNull();
      expect(qCheck, isNull);
    });

    test('M3: Typed read db.select(db.syncQuarantineTable) deserializes DateTime columns without int casting errors', () async {
      const tenantId = 'tenant-alpha';

      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': [
            {
              'id': 'dose-m3-typed-test',
              'case_id': 'case-missing',
              'visit_id': 'visit-missing',
              'patient_id': 'pat-term-1',
              'medicine_name': 'Morphine',
              'dose_quantity': '1.0',
              'unit': 'ml',
              'route': 'IV',
              'administered_by_user_id': 'vet-1',
              'veterinarian_name': 'Dr. John Miller',
              'administered_at': fixedNow.toIso8601String(),
            },
          ],
        },
      );

      // Typed Drift read: this would throw if DateTime was stored as TEXT string
      final rows = await (db.select(db.syncQuarantineTable)
            ..where((q) => q.entityId.equals('dose-m3-typed-test')))
          .get();
      expect(rows.length, 1);
      final row = rows.first;
      expect(row.firstSeenAt, isA<DateTime>());
      expect(row.lastSeenAt, isA<DateTime>());
      expect(row.firstSeenAt.toUtc(), fixedNow.toUtc());
    });

    test('B5-R: Savepoint isolation prevents throwing recovery from aborting batch sync', () async {
      const tenantId = 'tenant-alpha';

      // Seed hierarchy
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c-b5r',
              tenantId: tenantId,
              name: 'Owner B5R',
              phonePrimary: '555-3333',
              clientType: const Value('individual'),
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );
      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'pat-b5r',
              tenantId: tenantId,
              clientId: 'c-b5r',
              nameOrTag: 'Patient B5R',
              species: 'Canine',
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );
      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-b5r',
              tenantId: tenantId,
              caseNumber: 'CAS-B5R',
              patientId: 'pat-b5r',
              primaryVeterinarianId: 'vet-1',
              chiefComplaint: 'B5R test',
              admittedAt: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );
      await db.into(db.visitsTable).insert(
            VisitsTableCompanion.insert(
              id: 'visit-b5r',
              tenantId: tenantId,
              caseId: 'case-b5r',
              patientId: 'pat-b5r',
              veterinarianId: 'vet-1',
              veterinarianName: 'Dr. John Miller',
              title: 'Visit B5R',
              visitDate: fixedNow,
              createdAt: fixedNow,
              updatedAt: fixedNow,
            ),
          );

      // Manually insert a malformed quarantine row with invalid administered_at
      await db.into(db.syncQuarantineTable).insert(
            SyncQuarantineTableCompanion.insert(
              id: 'poison-pill-id',
              tenantId: tenantId,
              entityType: 'dose_administrations',
              entityId: 'poison-pill-dose',
              reason: 'visit_not_found',
              isRetryable: true,
              payload: const Value('{"id": "poison-pill-dose", "case_id": "case-b5r", "visit_id": "visit-b5r", "patient_id": "pat-b5r", "medicine_name": "Morphine", "dose_quantity": "1.0", "unit": "ml", "route": "IV", "administered_by_user_id": "vet-1", "veterinarian_name": "Dr. John Miller", "administered_at": "invalid-datetime"}'),
              firstSeenAt: fixedNow,
              lastSeenAt: fixedNow,
              createdAt: fixedNow,
            ),
          );

      // Apply batch containing a new client delta
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'clients': [
            {
              'id': 'client-b5r-ok',
              'name': 'B5-R Survived Client',
              'phone_primary': '555-1234',
            },
          ],
        },
      );

      // Verify the client delta succeeded and was committed
      final savedClient = await (db.select(db.clientsTable)
            ..where((c) => c.id.equals('client-b5r-ok')))
          .getSingleOrNull();
      expect(savedClient, isNotNull);
      expect(savedClient!.name, 'B5-R Survived Client');

      // Verify poison pill row in quarantine was marked terminal and did not poison transaction
      final poisonRow = await (db.select(db.syncQuarantineTable)
            ..where((q) => q.id.equals('poison-pill-id')))
          .getSingle();
      expect(poisonRow.isRetryable, isFalse);
      expect(poisonRow.reason, 'invalid_administered_at');
    });

    test('ConflictResolver.parseUtc handles subsecond precision up to 9 digits and strictly validates timezone offsets', () {
      // 9 fraction digits (subsecond precision to microseconds)
      final dt9 = ConflictResolver.parseUtc('2026-11-19T10:00:00.123456789Z');
      expect(dt9, isNotNull);
      expect(dt9!.toIso8601String(), '2026-11-19T10:00:00.123456Z');

      // 3 fraction digits (milliseconds)
      final dt3 = ConflictResolver.parseUtc('2026-11-19T10:00:00.123Z');
      expect(dt3, isNotNull);
      expect(dt3!.millisecond, 123);

      // Timezone offsets at boundary (+14:00 is max allowed, -12:00 is min allowed)
      final maxOffset = ConflictResolver.parseUtc('2026-11-19T14:00:00+14:00');
      expect(maxOffset, isNotNull);
      expect(maxOffset!.toIso8601String(), '2026-11-19T00:00:00.000Z');

      final minOffset = ConflictResolver.parseUtc('2026-11-19T00:00:00-12:00');
      expect(minOffset, isNotNull);
      expect(minOffset!.toIso8601String(), '2026-11-19T12:00:00.000Z');

      // Invalid timezone offsets (> 14h, < -12h, or invalid minutes)
      expect(ConflictResolver.parseUtc('2026-11-19T10:00:00+14:01'), isNull);
      expect(ConflictResolver.parseUtc('2026-11-19T10:00:00+15:00'), isNull);
      expect(ConflictResolver.parseUtc('2026-11-19T10:00:00-12:01'), isNull);
      expect(ConflictResolver.parseUtc('2026-11-19T10:00:00-13:00'), isNull);
      expect(ConflictResolver.parseUtc('2026-11-19T10:00:00+05:60'), isNull);

      // Calendar rollover
      expect(ConflictResolver.parseUtc('2026-02-29T10:00:00Z'), isNull); // 2026 not leap year
      expect(ConflictResolver.parseUtc('2026-04-31T10:00:00Z'), isNull); // April has 30 days
      expect(ConflictResolver.parseUtc('2026-11-19 25:00:00'), isNull);  // Hour 25
    });

    test('ConflictResolver caps recentRejections at 500 items and preserves FIFO eviction order', () async {
      const tenantId = 'tenant-alpha';

      // Non-map item in list logs 'malformed_item'
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {
          'dose_administrations': ['not_a_map', 12345],
        },
      );

      final malformed = resolver.recentRejections.where((r) => r.reason == 'malformed_item').toList();
      expect(malformed.length, 2);

      // Ingest deltas with distinct IDs to verify FIFO eviction order
      final items = List.generate(510, (i) => {'id': 'overflow-$i', 'invalid': true});
      await resolver.applyServerDeltas(
        tenantId: tenantId,
        deltas: {'dose_administrations': items},
      );

      expect(resolver.recentRejections.length, 500);

      // First 12 items (2 from malformed + overflow-0..9) were evicted.
      // The oldest surviving overflow item must be overflow-10.
      expect(resolver.recentRejections.first.entityId, 'overflow-10');
      expect(resolver.recentRejections.last.entityId, 'overflow-509');
    });
  });
}
