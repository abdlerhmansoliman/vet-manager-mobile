import 'dart:convert';
import 'dart:ffi';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:vet_manager_mobile/database/app_database.dart';
import 'package:vet_manager_mobile/sync/conflict_resolver.dart';

void main() {
  late AppDatabase db;
  late ConflictResolver resolver;
  const tenantId = 'tenant-alpha';

  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    resolver = ConflictResolver(db: db);
  });

  tearDown(() async {
    await db.close();
  });

  test('applies server deltas for reproductive cases, visits, and doses', () async {
    await resolver.applyServerDeltas(
      tenantId: tenantId,
      deltas: {
        'reproductive_cases': [
          {
            'id': 'rc-1',
            'case_number': 'REP-2026-0001',
            'patient_id': 'pat-1',
            'cycle_type': 'breeding_tracking',
            'status': 'pregnant',
            'latest_pregnancy_status': 'pregnant',
          },
        ],
        'reproductive_visits': [
          {
            'id': 'rv-1',
            'reproductive_case_id': 'rc-1',
            'visit_number': 1,
            'visit_date': '2026-05-10T09:00:00Z',
            'cervix': ['closed', 'rigid'],
            'insemination_time_advice': ['tonight'],
            'is_signed': true,
          },
        ],
        'dose_administrations': [
          {
            'id': 'dose-1',
            'reproductive_case_id': 'rc-1',
            'reproductive_visit_id': 'rv-1',
            'patient_id': 'pat-1',
            'product_name': 'Oxytocin',
            'dose_amount_base_units': '2.0000',
            'base_unit': 'ml',
            'route_administered': 'IM',
          },
        ],
      },
    );

    final rc = await (db.select(db.reproductiveCasesTable)..where((c) => c.id.equals('rc-1'))).getSingle();
    expect(rc.caseNumber, 'REP-2026-0001');
    expect(rc.status, 'pregnant');

    final rv = await (db.select(db.reproductiveVisitsTable)..where((v) => v.id.equals('rv-1'))).getSingle();
    expect(jsonDecode(rv.cervix!), ['closed', 'rigid']);
    expect(jsonDecode(rv.inseminationTimeAdvice!), ['tonight']);
    expect(rv.isSigned, isTrue);

    final dose = await (db.select(db.reproductiveDosesTable)..where((d) => d.id.equals('dose-1'))).getSingle();
    expect(dose.medicineName, 'Oxytocin');
    expect(dose.doseQuantity, '2.0000');
  });

  test('resolves push acknowledgments for reproductive entities', () async {
    await resolver.applyServerDeltas(
      tenantId: tenantId,
      deltas: {
        'reproductive_cases': [
          {'id': 'rc-2', 'case_number': 'REP-2026-0002', 'patient_id': 'pat-2'},
        ],
        'reproductive_visits': [
          {'id': 'rv-2', 'reproductive_case_id': 'rc-2', 'visit_number': 1, 'visit_date': '2026-05-10T09:00:00Z'},
        ],
      },
    );

    await resolver.resolvePushAck(const PushAckResult(
      mutationId: 'm1',
      entityType: 'reproductive_visit',
      entityId: 'rv-2',
      status: PushAckStatus.rejected,
      message: 'Locked',
    ));

    final rv = await (db.select(db.reproductiveVisitsTable)..where((v) => v.id.equals('rv-2'))).getSingle();
    expect(rv.syncStatus, 'failed');

    await resolver.resolvePushAck(const PushAckResult(
      mutationId: 'm2',
      entityType: 'reproductive_visit',
      entityId: 'rv-2',
      status: PushAckStatus.applied,
    ));

    final rvSynced = await (db.select(db.reproductiveVisitsTable)..where((v) => v.id.equals('rv-2'))).getSingle();
    expect(rvSynced.syncStatus, 'synced');
  });
}
