import 'dart:convert';
import 'dart:ffi';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:vet_manager_mobile/database/app_database.dart';
import 'package:vet_manager_mobile/database/daos/reproductive_dao.dart';

void main() {
  late AppDatabase db;
  late ReproductiveDao dao;

  const tenantId = 'tenant-alpha';
  const clientId = 'client-1';

  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  Future<String> seedPatient({required String id, required String species}) async {
    final now = DateTime.now().toUtc();
    await db.into(db.patientsTable).insert(
      PatientsTableCompanion(
        id: Value(id),
        tenantId: const Value(tenantId),
        clientId: const Value(clientId),
        nameOrTag: Value('Patient-$id'),
        species: Value(species),
        gender: const Value('intact_female'),
        createdAt: Value(now),
        updatedAt: Value(now),
      ),
    );
    return id;
  }

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    dao = db.reproductiveDao;
    final now = DateTime.now().toUtc();
    await db.into(db.clientsTable).insert(
      ClientsTableCompanion(
        id: const Value(clientId),
        tenantId: const Value(tenantId),
        name: const Value('Alzain Stable'),
        phonePrimary: const Value('+971500000000'),
        createdAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  });

  tearDown(() async {
    await db.close();
  });

  test('auto-calculates expected delivery date by species and enqueues sync', () async {
    final mareId = await seedPatient(id: 'mare-1', species: 'equine');
    final camelId = await seedPatient(id: 'camel-1', species: 'camel');
    final cowId = await seedPatient(id: 'cow-1', species: 'bovine');
    final catId = await seedPatient(id: 'cat-1', species: 'feline');

    final insemDate = DateTime.utc(2026, 1, 1);

    final mareCase = await dao.createCase(tenantId: tenantId, patientId: mareId, inseminationDate: insemDate);
    final camelCase = await dao.createCase(tenantId: tenantId, patientId: camelId, inseminationDate: insemDate);
    final cowCase = await dao.createCase(tenantId: tenantId, patientId: cowId, inseminationDate: insemDate);
    final catCase = await dao.createCase(tenantId: tenantId, patientId: catId, inseminationDate: insemDate);

    expect(mareCase.expectedDeliveryDate?.toIso8601String().substring(0, 10), '2026-12-07');
    expect(camelCase.expectedDeliveryDate?.toIso8601String().substring(0, 10), '2027-01-21');
    expect(cowCase.expectedDeliveryDate?.toIso8601String().substring(0, 10), '2026-10-11');
    expect(catCase.expectedDeliveryDate?.toIso8601String().substring(0, 10), '2026-03-05');

    final queued = await (db.select(db.syncQueueTable)..where((q) => q.entityType.equals('reproductive_case'))).get();
    expect(queued.length, 4);
  });

  test('visit rollup updates parent case, handles older edits, and enforces sign lock', () async {
    final mareId = await seedPatient(id: 'mare-2', species: 'equine');
    final rc = await dao.createCase(tenantId: tenantId, patientId: mareId, status: 'inseminated');

    final v1 = await dao.createVisit(
      tenantId: tenantId,
      reproductiveCaseId: rc.id,
      visitDate: DateTime.utc(2026, 4, 1, 9, 0),
      pregnancyCheck: 'non_pregnant',
      cervix: ['open', 'relaxed'],
      inseminationTimeAdvice: ['tonight', 'day_after_tomorrow_morning'],
      nextVisitDate: DateTime.utc(2026, 4, 15),
    );
    expect(v1.visitNumber, 1);
    expect(jsonDecode(v1.cervix!), ['open', 'relaxed']);

    final v2 = await dao.createVisit(
      tenantId: tenantId,
      reproductiveCaseId: rc.id,
      visitDate: DateTime.utc(2026, 4, 15, 9, 0),
      pregnancyCheck: 'pregnant',
      nextVisitDate: DateTime.utc(2026, 4, 29),
    );
    expect(v2.visitNumber, 2);

    var refreshedCase = await (db.select(db.reproductiveCasesTable)..where((c) => c.id.equals(rc.id))).getSingle();
    expect(refreshedCase.latestPregnancyStatus, 'pregnant');
    expect(refreshedCase.status, 'pregnant');
    expect(refreshedCase.nextVisitDate?.toIso8601String().substring(0, 10), '2026-04-29');

    // Editing older v1 does not overwrite v2 rollup
    await dao.updateVisit(visitId: v1.id, nextVisitDate: DateTime.utc(2026, 4, 10));
    refreshedCase = await (db.select(db.reproductiveCasesTable)..where((c) => c.id.equals(rc.id))).getSingle();
    expect(refreshedCase.latestPregnancyStatus, 'pregnant');
    expect(refreshedCase.nextVisitDate?.toIso8601String().substring(0, 10), '2026-04-29');

    // Sign v2 and verify lock
    await dao.signVisit(visitId: v2.id, signerId: 'vet-1');
    await expectLater(
      () => dao.updateVisit(visitId: v2.id, notes: 'Tamper'),
      throwsStateError,
    );
    await expectLater(
      () => dao.deleteCase(rc.id),
      throwsStateError,
    );
  });

  test('records reproductive dose and enqueues dose_administration mutation', () async {
    final mareId = await seedPatient(id: 'mare-3', species: 'equine');
    final rc = await dao.createCase(tenantId: tenantId, patientId: mareId);
    final v1 = await dao.createVisit(
      tenantId: tenantId,
      reproductiveCaseId: rc.id,
      visitDate: DateTime.utc(2026, 5, 1),
    );

    final dose = await dao.recordDose(
      tenantId: tenantId,
      reproductiveCaseId: rc.id,
      reproductiveVisitId: v1.id,
      patientId: mareId,
      productId: 'prod-hcg',
      medicineName: 'hCG 1500 IU',
      doseQuantity: '2.5',
      unit: 'ml',
      route: 'IV',
    );

    expect(dose.reproductiveVisitId, v1.id);
    final queuedDoses = await (db.select(db.syncQueueTable)..where((q) => q.entityType.equals('dose_administration'))).get();
    expect(queuedDoses.length, 1);
    final payload = jsonDecode(queuedDoses.first.payload) as Map<String, dynamic>;
    expect(payload['reproductive_case_id'], rc.id);
    expect(payload['reproductive_visit_id'], v1.id);
  });
}
