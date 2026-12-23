import 'dart:convert';
import 'dart:ffi';
import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:vet_manager_mobile/core/storage/secure_storage_service.dart';
import 'package:vet_manager_mobile/database/app_database.dart';
import 'package:vet_manager_mobile/database/daos/medication_schedule_dao.dart';
import 'package:vet_manager_mobile/features/medications/data/medication_schedule_repository.dart';
import 'package:vet_manager_mobile/features/notifications/data/services/medication_reminder_service.dart';
import 'package:vet_manager_mobile/features/notifications/data/services/unsigned_visit_reminder_service.dart';
import 'package:vet_manager_mobile/sync/conflict_resolver.dart';

class _FakeLocalNotificationDriver implements ILocalNotificationDriver {
  final Map<int, ({String title, String body, DateTime scheduledAt, String? payload})> scheduled = {};
  final List<int> cancelled = [];

  @override
  Future<void> initialize({void Function(String? payload)? onNotificationTap}) async {}

  @override
  Future<void> scheduleAt({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
    String? payload,
  }) async {
    scheduled[id] = (
      title: title,
      body: body,
      scheduledAt: scheduledAt,
      payload: payload,
    );
  }

  @override
  Future<void> cancel(int id) async {
    scheduled.remove(id);
    cancelled.add(id);
  }
}

class _InMemoryStorage implements ISecureStorageService {
  final Map<String, String> _store = {};

  @override
  Future<String?> read(String key) async => _store[key];
  @override
  Future<void> write(String key, String value) async => _store[key] = value;
  @override
  Future<void> delete(String key) async => _store.remove(key);
  @override
  Future<String?> getAuthToken() async => _store['auth_token'];
  @override
  Future<void> setAuthToken(String token) async => _store['auth_token'] = token;
  @override
  Future<void> clearAuthToken() async => _store.remove('auth_token');
  @override
  Future<String?> getTenantId() async => _store['tenant_id'];
  @override
  Future<void> setTenantId(String tenantId) async => _store['tenant_id'] = tenantId;
  @override
  Future<void> clearTenantId() async => _store.remove('tenant_id');
  @override
  Future<String?> getRefreshToken() async => _store['refresh_token'];
  @override
  Future<void> setRefreshToken(String token) async => _store['refresh_token'] = token;
  @override
  Future<String?> getDoctorPin() async => _store['doctor_pin'];
  @override
  Future<void> setDoctorPin(String pin) async => _store['doctor_pin'] = pin;
  @override
  Future<bool> isBiometricEnabled() async => _store['biometric_enabled'] == 'true';
  @override
  Future<void> setBiometricEnabled(bool enabled) async => _store['biometric_enabled'] = enabled.toString();
  @override
  Future<void> clearSession() async => _store.clear();
  @override
  Future<void> deleteAll() async => _store.clear();
}

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;

  const tenantId = 'tenant-1';
  const clientId = 'client-1';
  const patientId = 'patient-1';
  const caseId = 'case-1';
  const productId = 'prod-1';
  const userId = 'vet-1';

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    final now = DateTime.now().toUtc();

    await db.into(db.clientsTable).insert(ClientsTableCompanion.insert(
          id: clientId,
          tenantId: tenantId,
          name: 'Test Owner',
          phonePrimary: '01000000000',
          createdAt: now,
          updatedAt: now,
        ));
    await db.into(db.patientsTable).insert(PatientsTableCompanion.insert(
          id: patientId,
          tenantId: tenantId,
          clientId: clientId,
          nameOrTag: 'Thunder',
          species: 'equine',
          gender: const Value('intact_male'),
          createdAt: now,
          updatedAt: now,
        ));
    await db.into(db.clinicalCasesTable).insert(ClinicalCasesTableCompanion.insert(
          id: caseId,
          tenantId: tenantId,
          caseNumber: 'CAS-001',
          patientId: patientId,
          primaryVeterinarianId: userId,
          chiefComplaint: 'Wound',
          admittedAt: now,
          createdAt: now,
          updatedAt: now,
        ));
  });

  tearDown(() async {
    await db.close();
  });

  test('createCourseOffline administers dose #1 at T0 and schedules remaining pending doses', () async {
    final t0 = DateTime.utc(2026, 12, 23, 14, 30);
    final bundle = await db.medicationScheduleDao.createCourseOffline(
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      productId: productId,
      productName: 'Penicillin G',
      baseUnit: 'ml',
      userId: userId,
      userName: 'Dr. Ali',
      doseAmountBaseUnits: '10.0000',
      frequency: 'q24h',
      durationDays: 5,
      route: 'IM',
      startedAt: t0,
    );

    expect(bundle.order.status, 'active');
    expect(bundle.order.totalDoses, 5);
    expect(bundle.doses.length, 5);
    expect(bundle.doses[0].status, 'administered');
    expect(bundle.doses[0].scheduledAt.toUtc(), t0);

    for (var i = 1; i < 5; i++) {
      expect(bundle.doses[i].status, 'pending');
      expect(bundle.doses[i].scheduledAt.toUtc(), t0.add(Duration(hours: 24 * i)));
    }

    final queued = await db.select(db.syncQueueTable).get();
    expect(queued.length, 1);
    expect(queued.first.entityType, 'medication_order');
    expect(queued.first.action, 'create');
    final payload = jsonDecode(queued.first.payload) as Map<String, dynamic>;
    expect((payload['scheduled_dose_ids'] as List).length, 5);
  });

  test('administerDoseOffline, skipDoseOffline, and discontinueOrderOffline update state cleanly', () async {
    final bundle = await db.medicationScheduleDao.createCourseOffline(
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      productId: productId,
      productName: 'Flunixin',
      baseUnit: 'ml',
      userId: userId,
      userName: 'Dr. Ali',
      doseAmountBaseUnits: '5.0000',
      frequency: 'q24h',
      durationDays: 4,
      route: 'IV',
    );

    final dose2 = bundle.doses[1];
    final dose3 = bundle.doses[2];
    final dose4 = bundle.doses[3];

    await db.medicationScheduleDao.administerDoseOffline(
      tenantId: tenantId,
      doseId: dose2.id,
      userId: userId,
      userName: 'Dr. Ali',
    );
    await db.medicationScheduleDao.skipDoseOffline(
      tenantId: tenantId,
      doseId: dose3.id,
      userId: userId,
      userName: 'Dr. Ali',
      reason: 'Resting',
    );
    final cancelledIds = await db.medicationScheduleDao.discontinueOrderOffline(
      tenantId: tenantId,
      orderId: bundle.order.id,
      userId: userId,
      reason: 'Recovered early',
    );

    expect(cancelledIds, [dose4.id]);

    final updatedDoses = await (db.select(db.scheduledDosesTable)
          ..where((d) => d.medicationOrderId.equals(bundle.order.id))
          ..orderBy([(d) => OrderingTerm.asc(d.sequenceNumber)]))
        .get();
    expect(updatedDoses[0].status, 'administered');
    expect(updatedDoses[1].status, 'administered');
    expect(updatedDoses[2].status, 'skipped');
    expect(updatedDoses[2].skipReason, 'Resting');
    expect(updatedDoses[3].status, 'cancelled');

    final updatedOrder = await (db.select(db.medicationOrdersTable)
          ..where((o) => o.id.equals(bundle.order.id)))
        .getSingle();
    expect(updatedOrder.status, 'discontinued');
  });

  test('ConflictResolver upserts medication_orders and scheduled_doses from server deltas', () async {
    final resolver = ConflictResolver(db: db);
    await resolver.applyServerDeltas(
      tenantId: tenantId,
      deltas: {
        'medication_orders': [
          {
            'id': 'order-srv-1',
            'case_id': caseId,
            'patient_id': patientId,
            'product_id': productId,
            'product_name': 'Gentamicin',
            'base_unit': 'ml',
            'prescribed_by_user_id': userId,
            'dose_amount_base_units': '8.0000',
            'frequency': 'q12h',
            'interval_hours': 12,
            'duration_days': 2,
            'total_doses': 4,
            'started_at': '2026-12-23T10:00:00Z',
            'status': 'active',
          },
        ],
        'scheduled_doses': [
          {
            'id': 'dose-srv-1',
            'medication_order_id': 'order-srv-1',
            'case_id': caseId,
            'patient_id': patientId,
            'product_id': productId,
            'sequence_number': 1,
            'scheduled_at': '2026-12-23T10:00:00Z',
            'status': 'administered',
          },
          {
            'id': 'dose-srv-2',
            'medication_order_id': 'order-srv-1',
            'case_id': caseId,
            'patient_id': patientId,
            'product_id': productId,
            'sequence_number': 2,
            'scheduled_at': '2026-12-23T22:00:00Z',
            'status': 'pending',
          },
        ],
      },
    );

    final active = await db.medicationScheduleDao.getActiveOrdersForPatient(
      tenantId: tenantId,
      patientId: patientId,
    );
    expect(active.length, 1);
    expect(active.first.order.productName, 'Gentamicin');
    expect(active.first.doses.length, 2);
    expect(active.first.pendingCount, 1);
  });

  test('MedicationReminderService schedules lead-time alerts and cancels non-pending doses', () async {
    final driver = _FakeLocalNotificationDriver();
    final reminderService = MedicationReminderService(driver: driver);

    final futureDoseTime = DateTime.now().add(const Duration(hours: 2));
    final bundle = await db.medicationScheduleDao.createCourseOffline(
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      productId: productId,
      productName: 'Oxytetracycline',
      baseUnit: 'ml',
      userId: userId,
      userName: 'Dr. Ali',
      doseAmountBaseUnits: '10.0000',
      frequency: 'q24h',
      durationDays: 2,
      startedAt: futureDoseTime.subtract(const Duration(hours: 24)),
    );

    await reminderService.reconcilePendingDoses(
      db: db,
      tenantId: tenantId,
      leadMinutes: 5,
      enabled: true,
      localeCode: 'ar',
    );

    final pendingDoseId = bundle.doses[1].id;
    final notifId = MedicationReminderService.notificationIdForDose(pendingDoseId);
    expect(driver.scheduled.containsKey(notifId), isTrue);
    expect(
      driver.scheduled[notifId]!.scheduledAt.difference(futureDoseTime.toLocal()).inMinutes,
      -5,
    );

    await reminderService.reconcilePendingDoses(
      db: db,
      tenantId: tenantId,
      enabled: false,
    );
    expect(driver.scheduled.containsKey(notifId), isFalse);
    expect(driver.cancelled, contains(notifId));
  });

  test('Edge cases: once/q48h math, double-administer guard, and offline-first sync protection', () async {
    // 1. once completes immediately
    final onceBundle = await db.medicationScheduleDao.createCourseOffline(
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      productId: productId,
      productName: 'Single Shot',
      baseUnit: 'ml',
      userId: userId,
      userName: 'Dr. Ali',
      doseAmountBaseUnits: '2.0000',
      frequency: 'once',
      durationDays: 5,
    );
    expect(onceBundle.order.status, 'completed');
    expect(onceBundle.doses.length, 1);
    expect(onceBundle.doses.first.status, 'administered');

    // 2. q48h for 5 days = 3 doses
    final q48Bundle = await db.medicationScheduleDao.createCourseOffline(
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      productId: productId,
      productName: 'Long Acting',
      baseUnit: 'ml',
      userId: userId,
      userName: 'Dr. Ali',
      doseAmountBaseUnits: '5.0000',
      frequency: 'q48h',
      durationDays: 5,
    );
    expect(q48Bundle.doses.length, 3);

    // 3. Administering or skipping an already administered dose throws StateError
    await expectLater(
      () => db.medicationScheduleDao.administerDoseOffline(
        tenantId: tenantId,
        doseId: onceBundle.doses.first.id,
        userId: userId,
        userName: 'Dr. Ali',
      ),
      throwsStateError,
    );
    await expectLater(
      () => db.medicationScheduleDao.skipDoseOffline(
        tenantId: tenantId,
        doseId: onceBundle.doses.first.id,
        userId: userId,
        userName: 'Dr. Ali',
        reason: 'Invalid',
      ),
      throwsStateError,
    );

    // 4. ConflictResolver must NOT overwrite unsynced local pending_create order/dose
    final resolver = ConflictResolver(db: db);
    await resolver.applyServerDeltas(
      tenantId: tenantId,
      deltas: {
        'medication_orders': [
          {
            'id': q48Bundle.order.id,
            'case_id': caseId,
            'patient_id': patientId,
            'product_id': productId,
            'prescribed_by_user_id': userId,
            'dose_amount_base_units': '99.0000',
            'frequency': 'q48h',
            'status': 'discontinued',
          },
        ],
      },
    );
    final localOrder = await (db.select(db.medicationOrdersTable)
          ..where((o) => o.id.equals(q48Bundle.order.id)))
        .getSingle();
    expect(localOrder.status, 'active');
    expect(localOrder.doseAmountBaseUnits, '5.0000');

    // 5. Reminder service skips past doses or doses within leadMinutes
    final driver = _FakeLocalNotificationDriver();
    final reminderService = MedicationReminderService(driver: driver);
    await reminderService.scheduleForPendingDose(
      scheduledDoseId: 'too-soon-dose',
      caseId: caseId,
      patientName: 'Thunder',
      productName: 'Med',
      doseLabel: '5 ml',
      scheduledAt: DateTime.now().add(const Duration(minutes: 2)),
      leadMinutes: 5,
    );
    expect(driver.scheduled.isEmpty, isTrue);
  });

  test('watchOrdersForCase emits reactively on order & dose updates, and repo parses auth_session with real patientName', () async {
    final storage = _InMemoryStorage();
    await storage.setTenantId(tenantId);
    await storage.write(
      'auth_session',
      jsonEncode({
        'user': {'id': userId, 'name': 'Dr. Mona'},
        'tenant': {'id': tenantId},
      }),
    );

    final driver = _FakeLocalNotificationDriver();
    final reminderService = MedicationReminderService(driver: driver);
    final repo = MedicationScheduleRepositoryImpl(
      dao: db.medicationScheduleDao,
      storageService: storage,
      reminderService: reminderService,
    );

    final emissions = <List<MedicationOrderWithDoses>>[];
    final sub = repo.watchOrdersForCase(caseId).listen(emissions.add);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(emissions.last, isEmpty);

    // Seed a visit so createCourse logs Dose #1 locally in dose_administrations too
    const visitId = 'visit-local-1';
    final now = DateTime.now().toUtc();
    await db.into(db.visitsTable).insert(VisitsTableCompanion.insert(
      id: visitId,
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      title: 'Consultation - Today',
      veterinarianId: userId,
      veterinarianName: 'Dr. Mona',
      visitDate: now,
      createdAt: now,
      updatedAt: now,
    ));

    final created = await repo.createCourse(
      caseId: caseId,
      patientId: patientId,
      productId: productId,
      productName: 'Amoxicillin',
      baseUnit: 'ml',
      doseAmountBaseUnits: '10.0000',
      frequency: 'q24h',
      durationDays: 3,
      route: 'IM',
      visitId: visitId,
      localeCode: 'en',
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(created.patientName, 'Thunder');
    expect(created.order.prescribedByUserId, userId);
    expect(created.order.prescribedByName, 'Dr. Mona');
    expect(emissions.last.length, 1);
    expect(emissions.last.first.pendingCount, 2);

    // Local notification body must contain real patient name 'Thunder', not generic 'Patient'
    final dose2Id = created.doses[1].id;
    final notif2 = driver.scheduled[MedicationReminderService.notificationIdForDose(dose2Id)];
    expect(notif2, isNotNull);
    expect(notif2!.body, contains('Thunder'));

    // Dose #1 must also exist in local dose_administrations for VisitDetailScreen
    final localVisitDoses = await (db.select(db.doseAdministrationsTable)
          ..where((d) => d.visitId.equals(visitId)))
        .get();
    expect(localVisitDoses.length, 1);
    expect(localVisitDoses.first.medicineName, 'Amoxicillin');

    // Discontinue course -> stream must reactively emit updated discontinued status
    await repo.discontinueOrder(orderId: created.order.id, reason: 'Switched med');
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(emissions.last.first.order.status, 'discontinued');
    expect(emissions.last.first.pendingCount, 0);

    await sub.cancel();
  });
}
