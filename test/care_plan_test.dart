import 'dart:convert';
import 'dart:ffi';
import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:vet_manager_mobile/database/app_database.dart';
import 'package:vet_manager_mobile/database/daos/care_plan_dao.dart';
import 'package:vet_manager_mobile/features/notifications/data/services/care_plan_reminder_service.dart';
import 'package:vet_manager_mobile/features/notifications/data/services/unsigned_visit_reminder_service.dart';
import 'package:vet_manager_mobile/sync/conflict_resolver.dart';

class _FakeLocalNotificationDriver implements ILocalNotificationDriver {
  final Map<int, ({String title, String body, DateTime scheduledAt, String? payload})>
      scheduled = {};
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

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;
  late CarePlanDao dao;
  const tenantId = 'tenant-1';
  const clientId = 'client-1';
  const patientId = 'patient-1';
  const caseId = 'case-1';
  const vetId = 'vet-1';
  const otherVetId = 'vet-2';

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    dao = db.carePlanDao;
    final now = DateTime.now().toUtc();

    await db.into(db.clientsTable).insert(
          ClientsTableCompanion.insert(
            id: clientId,
            tenantId: tenantId,
            name: 'Ahmed Owner',
            phonePrimary: '01000000000',
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.patientsTable).insert(
          PatientsTableCompanion.insert(
            id: patientId,
            tenantId: tenantId,
            clientId: clientId,
            nameOrTag: 'Bella',
            species: 'Canine',
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.clinicalCasesTable).insert(
          ClinicalCasesTableCompanion.insert(
            id: caseId,
            tenantId: tenantId,
            caseNumber: 'C-2026-0001',
            patientId: patientId,
            primaryVeterinarianId: vetId,
            primaryVeterinarianName: const Value('Dr. Ali'),
            chiefComplaint: 'Post-op paw laceration',
            admittedAt: now,
            createdAt: now,
            updatedAt: now,
          ),
        );
  });

  tearDown(() async {
    await db.close();
  });

  test('creates ClinicService offline and recurring every_2_days care tasks with single create mutation', () async {
    final svc = await dao.createService(
      tenantId: tenantId,
      name: 'Wound Dressing Change',
      code: 'WDC-01',
      category: 'wound_care',
      defaultPrice: 120.0,
    );
    expect(svc.defaultPrice, 120.0);
    expect(svc.category, 'wound_care');

    final tasks = await dao.createTasks(
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      title: svc.name,
      clinicServiceId: svc.id,
      assignedToUserId: vetId,
      createdByUserId: vetId,
      dueDate: '2026-12-26',
      dueTime: '10:00',
      recurrence: 'every_2_days',
      occurrences: 3,
    );

    expect(tasks.length, 3);
    expect(tasks[0].dueDate, '2026-12-26');
    expect(tasks[1].dueDate, '2026-12-28');
    expect(tasks[2].dueDate, '2026-12-30');
    expect(tasks[0].unitPrice, 120.0);
    expect(tasks[0].category, 'wound_care');
    expect(tasks[0].recurrenceGroupId, isNotNull);
    expect(tasks[1].recurrenceGroupId, tasks[0].recurrenceGroupId);

    final queue = await (db.select(db.syncQueueTable)).get();
    final careCreates = queue.where((q) => q.entityType == 'care_task' && q.action == 'create').toList();
    expect(careCreates.length, 1);
    final payload = jsonDecode(careCreates.first.payload) as Map<String, dynamic>;
    expect(payload['occurrences'], 3);
    expect(payload['recurrence'], 'every_2_days');
    expect((payload['task_ids'] as List).length, 3);
    expect(payload['recurrence_group_id'], tasks[0].recurrenceGroupId);
  });

  test('supports zero-price free/included tasks and complete/reschedule/skip/cancelSeries actions', () async {
    final tasks = await dao.createTasks(
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      title: 'Free Suture Check',
      category: 'suture_removal',
      dueDate: '2026-12-26',
      unitPrice: 0.0,
      recurrence: 'daily',
      occurrences: 4,
    );
    expect(tasks.first.unitPrice, 0.0);

    final completed = await dao.completeTask(
      tenantId: tenantId,
      taskId: tasks[0].id,
      userId: vetId,
      unitPrice: 0.0,
      completionNotes: 'Clean incision',
    );
    expect(completed.status, 'completed');
    expect(completed.unitPrice, 0.0);

    final rescheduled = await dao.rescheduleTask(
      tenantId: tenantId,
      taskId: tasks[1].id,
      dueDate: '2026-12-29',
      dueTime: '14:30',
    );
    expect(rescheduled.dueDate, '2026-12-29');
    expect(rescheduled.dueTime, '14:30');

    final skipped = await dao.skipTask(
      tenantId: tenantId,
      taskId: tasks[2].id,
      userId: vetId,
      reason: 'Owner delayed visit',
    );
    expect(skipped.status, 'skipped');
    expect(skipped.skipReason, 'Owner delayed visit');

    final cancelledCount = await dao.cancelSeries(
      tenantId: tenantId,
      recurrenceGroupId: tasks.first.recurrenceGroupId!,
    );
    // tasks[0] is completed, tasks[2] is skipped -> only tasks[1] & tasks[3] were pending
    expect(cancelledCount, 2);

    final t0 = await (db.select(db.clinicalCareTasksTable)
          ..where((t) => t.id.equals(tasks[0].id)))
        .getSingle();
    expect(t0.status, 'completed');
    final t3 = await (db.select(db.clinicalCareTasksTable)
          ..where((t) => t.id.equals(tasks[3].id)))
        .getSingle();
    expect(t3.status, 'cancelled');

    final queue = await (db.select(db.syncQueueTable)).get();
    expect(queue.any((q) => q.action == 'complete'), isTrue);
    expect(queue.any((q) => q.action == 'reschedule'), isTrue);
    expect(queue.any((q) => q.action == 'skip'), isTrue);
    expect(queue.any((q) => q.action == 'cancel_series'), isTrue);
  });

  test('closing or discharging a case auto-cancels pending care tasks while keeping completed history', () async {
    final tasks = await dao.createTasks(
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      title: 'Daily Wound Flush',
      dueDate: '2026-12-26',
      recurrence: 'daily',
      occurrences: 2,
    );

    await dao.completeTask(
      tenantId: tenantId,
      taskId: tasks[0].id,
      userId: vetId,
    );

    await db.clinicalCaseDao.updateCaseStatus(
      caseId,
      'discharged',
      tenantId: tenantId,
    );

    final t0 = await (db.select(db.clinicalCareTasksTable)
          ..where((t) => t.id.equals(tasks[0].id)))
        .getSingle();
    final t1 = await (db.select(db.clinicalCareTasksTable)
          ..where((t) => t.id.equals(tasks[1].id)))
        .getSingle();
    expect(t0.status, 'completed');
    expect(t1.status, 'cancelled');
  });

  test('getDayPlan and getWeeklySummary aggregate tasks, visits, med badges, and reproductive follow-ups with scope filter', () async {
    final now = DateTime.now().toUtc();
    const targetDate = '2026-12-29';
    final targetDayUtc = DateTime(2026, 12, 29, 10, 0).toUtc();

    await dao.createTasks(
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      title: 'Suture Removal',
      assignedToUserId: vetId,
      dueDate: targetDate,
    );

    await db.into(db.visitsTable).insert(
          VisitsTableCompanion.insert(
            id: 'visit-1',
            tenantId: tenantId,
            caseId: caseId,
            patientId: patientId,
            veterinarianId: vetId,
            veterinarianName: 'Dr. Ali',
            title: 'Scheduled Recheck',
            isSigned: const Value(false),
            visitDate: targetDayUtc,
            createdAt: now,
            updatedAt: now,
          ),
        );

    await db.into(db.reproductiveCasesTable).insert(
          ReproductiveCasesTableCompanion.insert(
            id: 'repro-1',
            tenantId: tenantId,
            caseNumber: 'REP-2026-01',
            patientId: patientId,
            attendingVetId: const Value(vetId),
            title: const Value('Pregnancy Ultrasound'),
            nextVisitDate: Value(targetDayUtc),
            createdAt: now,
            updatedAt: now,
          ),
        );

    final allPlan = await dao.getDayPlan(
      tenantId: tenantId,
      dateStr: targetDate,
      scope: 'all',
    );
    expect(allPlan.caseGroups.length, 1);
    expect(allPlan.caseGroups.first.tasks.length, 1);
    expect(allPlan.caseGroups.first.scheduledVisits.length, 1);
    expect(allPlan.reproductiveFollowups.length, 1);

    final otherMinePlan = await dao.getDayPlan(
      tenantId: tenantId,
      dateStr: targetDate,
      scope: 'mine',
      currentUserId: otherVetId,
    );
    expect(otherMinePlan.caseGroups, isEmpty);
    expect(otherMinePlan.reproductiveFollowups, isEmpty);

    final weekly = await dao.getWeeklySummary(
      tenantId: tenantId,
      weekStartDateStr: '2026-12-26',
      scope: 'all',
    );
    expect(weekly.length, 7);
    final tuesday = weekly.firstWhere((d) => d.date == targetDate);
    expect(tuesday.caseCount, 2); // 1 clinical case + 1 reproductive followup
    expect(tuesday.pendingTasksCount, 1);
  });

  test('ConflictResolver ingests clinic_services and clinical_care_tasks and protects unsynced local edits', () async {
    final resolver = ConflictResolver(db: db);

    await dao.createTasks(
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      title: 'Local Unsynced Task',
      dueDate: '2026-12-26',
    );
    final localTask = (await (db.select(db.clinicalCareTasksTable)).get()).single;

    await resolver.applyServerDeltas(
      tenantId: tenantId,
      deltas: {
        'clinic_services': [
          {
            'id': 'svc-server-1',
            'name': 'Laser Therapy',
            'category': 'procedure',
            'default_price': '250.00',
            'is_active': true,
          },
        ],
        'clinical_care_tasks': [
          {
            'id': localTask.id,
            'case_id': caseId,
            'patient_id': patientId,
            'title': 'Server Overwrite Attempt',
            'due_date': '2026-12-27',
            'unit_price': '99.00',
            'status': 'pending',
          },
          {
            'id': 'task-server-2',
            'case_id': caseId,
            'patient_id': patientId,
            'title': 'Server Synced Task',
            'due_date': '2026-12-28',
            'unit_price': '50.00',
            'status': 'pending',
          },
        ],
      },
    );

    final svc = await (db.select(db.clinicServicesTable)
          ..where((s) => s.id.equals('svc-server-1')))
        .getSingle();
    expect(svc.name, 'Laser Therapy');

    final preservedLocal = await (db.select(db.clinicalCareTasksTable)
          ..where((t) => t.id.equals(localTask.id)))
        .getSingle();
    expect(preservedLocal.title, 'Local Unsynced Task');

    final syncedServer = await (db.select(db.clinicalCareTasksTable)
          ..where((t) => t.id.equals('task-server-2')))
        .getSingle();
    expect(syncedServer.title, 'Server Synced Task');
    expect(syncedServer.syncStatus, 'synced');
  });

  test('UnsignedVisitReminderService anchors 24h reminder to future visitDate and CarePlanReminderService schedules offline', () async {
    final driver = _FakeLocalNotificationDriver();
    final visitReminder = UnsignedVisitReminderService(driver: driver);
    final createdAt = DateTime.now();
    final futureVisitDate = createdAt.add(const Duration(days: 3));

    await visitReminder.scheduleForUnsignedVisit(
      visitId: 'v-future-1',
      caseId: caseId,
      visitTitle: 'Future Follow-up',
      createdAt: createdAt,
      visitDate: futureVisitDate,
    );

    final expectedId = UnsignedVisitReminderService.notificationIdForVisit('v-future-1');
    expect(driver.scheduled.containsKey(expectedId), isTrue);
    final scheduledAt = driver.scheduled[expectedId]!.scheduledAt;
    expect(
      scheduledAt.difference(futureVisitDate.toLocal()).inHours,
      24,
    );

    final careDriver = _FakeLocalNotificationDriver();
    final careReminder = CarePlanReminderService(driver: careDriver);
    final todayStr = CarePlanDao.formatDateYmd(DateTime.now());
    final tomorrowStr = CarePlanDao.formatDateYmd(DateTime.now().add(const Duration(days: 1)));

    await dao.createTasks(
      tenantId: tenantId,
      caseId: caseId,
      patientId: patientId,
      title: 'Tomorrow Morning Dressing',
      dueDate: tomorrowStr,
      dueTime: '09:30',
    );

    await careReminder.reconcileCarePlanReminders(
      db: db,
      tenantId: tenantId,
      reminderTimes: const ['08:00', '18:00'],
      enabled: true,
      localeCode: 'ar',
    );

    expect(
      careDriver.scheduled.containsKey(CarePlanReminderService.notificationIdForSlot(tomorrowStr, '08:00')),
      isTrue,
    );
    expect(
      careDriver.scheduled.containsKey(CarePlanReminderService.notificationIdForSlot(todayStr, '08:00')),
      isFalse,
    );
  });
}
