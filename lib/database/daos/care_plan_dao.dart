import 'dart:async';
import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../app_database.dart';
import '../tables/clients_table.dart';
import '../tables/clinic_services_table.dart';
import '../tables/clinical_care_tasks_table.dart';
import '../tables/clinical_cases_table.dart';
import '../tables/patients_table.dart';
import '../tables/reproductive_cases_table.dart';
import '../tables/scheduled_doses_table.dart';
import '../tables/sync_queue_table.dart';
import '../tables/visits_table.dart';

part 'care_plan_dao.g.dart';

enum CarePlanErrorCode {
  taskNotFound,
  taskNotPending,
  serviceNotFound,
  invalidRecurrenceDates,
}

class CarePlanException extends StateError {
  final CarePlanErrorCode code;

  CarePlanException(this.code, super.message);
}

class ClinicalPlanCaseGroup {
  final String caseId;
  final String caseNumber;
  final String patientId;
  final String patientName;
  final String species;
  final String clientName;
  final String priority;
  final String status;
  final String primaryVeterinarianId;
  final String? primaryVeterinarianName;
  final String chiefComplaint;
  final List<ClinicalCareTaskData> tasks;
  final List<VisitData> scheduledVisits;
  final int pendingMedicationDosesCount;

  const ClinicalPlanCaseGroup({
    required this.caseId,
    required this.caseNumber,
    required this.patientId,
    required this.patientName,
    required this.species,
    required this.clientName,
    required this.priority,
    required this.status,
    required this.primaryVeterinarianId,
    this.primaryVeterinarianName,
    required this.chiefComplaint,
    required this.tasks,
    required this.scheduledVisits,
    required this.pendingMedicationDosesCount,
  });

  int get pendingTasksCount =>
      tasks.where((t) => t.status == 'pending').length;

  int get completedTasksCount =>
      tasks.where((t) => t.status == 'completed').length;
}

class ReproductivePlanFollowup {
  final String id;
  final String caseNumber;
  final String patientId;
  final String patientName;
  final String? title;
  final DateTime? nextVisitDate;
  final String? attendingVetId;

  const ReproductivePlanFollowup({
    required this.id,
    required this.caseNumber,
    required this.patientId,
    required this.patientName,
    this.title,
    this.nextVisitDate,
    this.attendingVetId,
  });
}

class ClinicalPlanDayBundle {
  final String selectedDate;
  final List<ClinicalPlanCaseGroup> caseGroups;
  final List<ReproductivePlanFollowup> reproductiveFollowups;

  const ClinicalPlanDayBundle({
    required this.selectedDate,
    required this.caseGroups,
    required this.reproductiveFollowups,
  });

  int get totalCasesCount => caseGroups.length;

  int get pendingTasksCount =>
      caseGroups.fold(0, (sum, g) => sum + g.pendingTasksCount);

  int get completedTasksCount =>
      caseGroups.fold(0, (sum, g) => sum + g.completedTasksCount);
}

class WeeklyDayCount {
  final String date;
  final int caseCount;
  final int pendingTasksCount;

  const WeeklyDayCount({
    required this.date,
    required this.caseCount,
    required this.pendingTasksCount,
  });
}

@DriftAccessor(tables: [
  ClinicServicesTable,
  ClinicalCareTasksTable,
  ClinicalCasesTable,
  PatientsTable,
  ClientsTable,
  VisitsTable,
  ScheduledDosesTable,
  ReproductiveCasesTable,
  SyncQueueTable,
])
class CarePlanDao extends DatabaseAccessor<AppDatabase>
    with _$CarePlanDaoMixin {
  CarePlanDao(super.db);

  static const _uuid = Uuid();

  static String formatDateYmd(DateTime dt) {
    final local = dt.toLocal();
    final y = local.year.toString().padLeft(4, '0');
    final m = local.month.toString().padLeft(2, '0');
    final d = local.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  static DateTime parseDateYmd(String ymd) {
    final parts = ymd.split('-');
    return DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }

  Stream<List<ClinicServiceData>> watchActiveServices(String tenantId) {
    return (select(clinicServicesTable)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.deletedAt.isNull() &
              t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();
  }

  Future<List<ClinicServiceData>> getAllServices(String tenantId) {
    return (select(clinicServicesTable)
          ..where((t) => t.tenantId.equals(tenantId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
  }

  Stream<List<ClinicalCareTaskData>> watchTasksForCase(
    String tenantId,
    String caseId,
  ) {
    return (select(clinicalCareTasksTable)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.caseId.equals(caseId) &
              t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.asc(t.dueDate),
            (t) => OrderingTerm.asc(t.dueTime),
            (t) => OrderingTerm.asc(t.sequenceNumber),
          ]))
        .watch();
  }

  Future<List<ClinicalCareTaskData>> getPendingTasksDueOnDate(
    String tenantId,
    String dateStr,
  ) {
    return (select(clinicalCareTasksTable)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.deletedAt.isNull() &
              t.status.equals('pending') &
              t.dueDate.equals(dateStr))
          ..orderBy([(t) => OrderingTerm.asc(t.dueTime)]))
        .get();
  }

  Stream<ClinicalPlanDayBundle> watchDayPlan({
    required String tenantId,
    required String dateStr,
    String scope = 'all',
    String? currentUserId,
  }) {
    late StreamController<ClinicalPlanDayBundle> controller;
    final subs = <StreamSubscription<dynamic>>[];

    Future<void> emit() async {
      if (controller.isClosed) return;
      try {
        final bundle = await getDayPlan(
          tenantId: tenantId,
          dateStr: dateStr,
          scope: scope,
          currentUserId: currentUserId,
        );
        if (!controller.isClosed) {
          controller.add(bundle);
        }
      } catch (e, st) {
        if (!controller.isClosed) {
          controller.addError(e, st);
        }
      }
    }

    controller = StreamController<ClinicalPlanDayBundle>(
      onListen: () {
        emit();
        subs.add(
          (select(clinicalCareTasksTable)
                ..where((t) =>
                    t.tenantId.equals(tenantId) &
                    t.dueDate.equals(dateStr) &
                    t.deletedAt.isNull()))
              .watch()
              .listen((_) => emit()),
        );
        subs.add(
          (select(visitsTable)
                ..where((t) =>
                    t.tenantId.equals(tenantId) & t.deletedAt.isNull()))
              .watch()
              .listen((_) => emit()),
        );
        subs.add(
          (select(scheduledDosesTable)
                ..where((t) => t.tenantId.equals(tenantId)))
              .watch()
              .listen((_) => emit()),
        );
        subs.add(
          (select(reproductiveCasesTable)
                ..where((t) =>
                    t.tenantId.equals(tenantId) & t.deletedAt.isNull()))
              .watch()
              .listen((_) => emit()),
        );
        subs.add(
          (select(clinicalCasesTable)
                ..where((t) =>
                    t.tenantId.equals(tenantId) & t.deletedAt.isNull()))
              .watch()
              .listen((_) => emit()),
        );
      },
      onCancel: () async {
        for (final s in subs) {
          await s.cancel();
        }
        subs.clear();
      },
    );

    return controller.stream;
  }

  Future<ClinicalPlanDayBundle> getDayPlan({
    required String tenantId,
    required String dateStr,
    String scope = 'all',
    String? currentUserId,
  }) async {
    final dayLocal = parseDateYmd(dateStr);
    final dayStartUtc =
        DateTime(dayLocal.year, dayLocal.month, dayLocal.day).toUtc();
    final dayEndUtc = DateTime(
      dayLocal.year,
      dayLocal.month,
      dayLocal.day,
      23,
      59,
      59,
      999,
    ).toUtc();

    final isMine = scope == 'mine' && currentUserId != null;

    // 1. Care tasks for dateStr
    final allTasks = await (select(clinicalCareTasksTable)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.deletedAt.isNull() &
              t.dueDate.equals(dateStr))
          ..orderBy([
            (t) => OrderingTerm.asc(t.dueTime),
            (t) => OrderingTerm.asc(t.sequenceNumber),
          ]))
        .get();

    // 2. Open scheduled visits on dateStr
    final allVisits = await (select(visitsTable)
          ..where((v) =>
              v.tenantId.equals(tenantId) &
              v.deletedAt.isNull() &
              v.isSigned.equals(false) &
              v.visitDate.isBetweenValues(dayStartUtc, dayEndUtc))
          ..orderBy([(v) => OrderingTerm.asc(v.visitDate)]))
        .get();

    // 3. Pending medication doses on dateStr
    final allPendingDoses = await (select(scheduledDosesTable)
          ..where((d) =>
              d.tenantId.equals(tenantId) &
              d.status.equals('pending') &
              d.scheduledAt.isBetweenValues(dayStartUtc, dayEndUtc)))
        .get();

    final medCountsByCase = <String, int>{};
    for (final d in allPendingDoses) {
      medCountsByCase[d.caseId] = (medCountsByCase[d.caseId] ?? 0) + 1;
    }

    // Collect relevant case IDs
    final caseIds = <String>{};
    for (final t in allTasks) {
      caseIds.add(t.caseId);
    }
    for (final v in allVisits) {
      caseIds.add(v.caseId);
    }

    final caseGroups = <ClinicalPlanCaseGroup>[];

    if (caseIds.isNotEmpty) {
      final cases = await (select(clinicalCasesTable)
            ..where((c) =>
                c.tenantId.equals(tenantId) &
                c.deletedAt.isNull() &
                c.id.isIn(caseIds.toList())))
          .get();

      final patientIds = cases.map((c) => c.patientId).toSet().toList();
      final patients = patientIds.isEmpty
          ? <PatientData>[]
          : await (select(patientsTable)
                ..where((p) => p.id.isIn(patientIds)))
              .get();
      final patientMap = {for (final p in patients) p.id: p};

      final clientIds = patients.map((p) => p.clientId).toSet().toList();
      final clients = clientIds.isEmpty
          ? <ClientData>[]
          : await (select(clientsTable)..where((c) => c.id.isIn(clientIds)))
              .get();
      final clientMap = {for (final c in clients) c.id: c};

      for (final c in cases) {
        final caseTasks = allTasks.where((t) {
          if (t.caseId != c.id) return false;
          if (!isMine) return true;
          return t.assignedToUserId == currentUserId ||
              (t.assignedToUserId == null &&
                  _caseBelongsToUser(c, currentUserId));
        }).toList();

        final caseVisits = allVisits.where((v) {
          if (v.caseId != c.id) return false;
          if (!isMine) return true;
          return _caseBelongsToUser(c, currentUserId);
        }).toList();

        if (caseTasks.isEmpty && caseVisits.isEmpty) {
          continue;
        }

        final patient = patientMap[c.patientId];
        final client = patient != null ? clientMap[patient.clientId] : null;

        caseGroups.add(ClinicalPlanCaseGroup(
          caseId: c.id,
          caseNumber: c.caseNumber,
          patientId: c.patientId,
          patientName: patient?.nameOrTag ?? 'Unknown',
          species: patient?.species ?? '',
          clientName: client?.name ?? '',
          priority: c.priority,
          status: c.status,
          primaryVeterinarianId: c.primaryVeterinarianId,
          primaryVeterinarianName: c.primaryVeterinarianName,
          chiefComplaint: c.chiefComplaint,
          tasks: caseTasks,
          scheduledVisits: caseVisits,
          pendingMedicationDosesCount: medCountsByCase[c.id] ?? 0,
        ));
      }

      // Sort: emergency_critical / critical -> urgent -> routine
      int priorityRank(String p) {
        switch (p) {
          case 'emergency_critical':
          case 'critical':
            return 0;
          case 'urgent':
            return 1;
          default:
            return 2;
        }
      }

      caseGroups.sort((a, b) {
        final cmp = priorityRank(a.priority).compareTo(priorityRank(b.priority));
        if (cmp != 0) return cmp;
        return a.caseNumber.compareTo(b.caseNumber);
      });
    }

    // 4. Reproductive follow-ups
    final reproRows = await (select(reproductiveCasesTable)
          ..where((r) =>
              r.tenantId.equals(tenantId) &
              r.deletedAt.isNull() &
              r.nextVisitDate.isBetweenValues(dayStartUtc, dayEndUtc)))
        .get();

    final filteredRepro = reproRows.where((r) {
      if (r.status == 'closed' || r.status == 'cancelled') return false;
      if (!isMine) return true;
      return r.attendingVetId == currentUserId;
    }).toList();

    final reproPatientIds = filteredRepro.map((r) => r.patientId).toSet().toList();
    final reproPatients = reproPatientIds.isEmpty
        ? <PatientData>[]
        : await (select(patientsTable)
              ..where((p) => p.id.isIn(reproPatientIds)))
            .get();
    final reproPatientMap = {for (final p in reproPatients) p.id: p};

    final reproFollowups = filteredRepro
        .map((r) => ReproductivePlanFollowup(
              id: r.id,
              caseNumber: r.caseNumber,
              patientId: r.patientId,
              patientName: reproPatientMap[r.patientId]?.nameOrTag ?? 'Unknown',
              title: r.title,
              nextVisitDate: r.nextVisitDate,
              attendingVetId: r.attendingVetId,
            ))
        .toList();

    return ClinicalPlanDayBundle(
      selectedDate: dateStr,
      caseGroups: caseGroups,
      reproductiveFollowups: reproFollowups,
    );
  }

  bool _caseBelongsToUser(ClinicalCaseData c, String userId) {
    if (c.primaryVeterinarianId == userId) return true;
    try {
      final list = jsonDecode(c.assignedVeterinarianIds);
      if (list is List && list.contains(userId)) return true;
    } catch (_) {}
    return false;
  }

  Stream<List<WeeklyDayCount>> watchWeeklySummary({
    required String tenantId,
    required String weekStartDateStr,
    String scope = 'all',
    String? currentUserId,
  }) {
    late StreamController<List<WeeklyDayCount>> controller;
    final subs = <StreamSubscription<dynamic>>[];

    Future<void> emit() async {
      if (controller.isClosed) return;
      try {
        final summary = await getWeeklySummary(
          tenantId: tenantId,
          weekStartDateStr: weekStartDateStr,
          scope: scope,
          currentUserId: currentUserId,
        );
        if (!controller.isClosed) {
          controller.add(summary);
        }
      } catch (e, st) {
        if (!controller.isClosed) {
          controller.addError(e, st);
        }
      }
    }

    controller = StreamController<List<WeeklyDayCount>>(
      onListen: () {
        emit();
        subs.add(
          (select(clinicalCareTasksTable)
                ..where((t) =>
                    t.tenantId.equals(tenantId) & t.deletedAt.isNull()))
              .watch()
              .listen((_) => emit()),
        );
        subs.add(
          (select(visitsTable)
                ..where((t) =>
                    t.tenantId.equals(tenantId) & t.deletedAt.isNull()))
              .watch()
              .listen((_) => emit()),
        );
      },
      onCancel: () async {
        for (final s in subs) {
          await s.cancel();
        }
        subs.clear();
      },
    );

    return controller.stream;
  }

  Future<List<WeeklyDayCount>> getWeeklySummary({
    required String tenantId,
    required String weekStartDateStr,
    String scope = 'all',
    String? currentUserId,
  }) async {
    final startLocal = parseDateYmd(weekStartDateStr);
    final result = <WeeklyDayCount>[];

    for (var i = 0; i < 7; i++) {
      final d = startLocal.add(Duration(days: i));
      final ymd = formatDateYmd(d);
      final dayBundle = await getDayPlan(
        tenantId: tenantId,
        dateStr: ymd,
        scope: scope,
        currentUserId: currentUserId,
      );
      result.add(WeeklyDayCount(
        date: ymd,
        caseCount:
            dayBundle.totalCasesCount + dayBundle.reproductiveFollowups.length,
        pendingTasksCount: dayBundle.pendingTasksCount,
      ));
    }

    return result;
  }

  Future<List<ClinicalCareTaskData>> createTasks({
    required String tenantId,
    required String caseId,
    required String patientId,
    required String title,
    String? clinicServiceId,
    String? assignedToUserId,
    String? createdByUserId,
    String category = 'other',
    required String dueDate,
    String? dueTime,
    double? unitPrice,
    String recurrence = 'once',
    int occurrences = 1,
    String? notes,
  }) async {
    final now = DateTime.now().toUtc();
    double resolvedPrice = unitPrice ?? 0.0;
    String resolvedCategory = category;

    if (clinicServiceId != null && clinicServiceId.isNotEmpty) {
      final svc = await (select(clinicServicesTable)
            ..where((s) =>
                s.id.equals(clinicServiceId) &
                s.tenantId.equals(tenantId) &
                s.deletedAt.isNull()))
          .getSingleOrNull();
      if (svc != null) {
        resolvedPrice = unitPrice ?? svc.defaultPrice;
        resolvedCategory = category == 'other' ? svc.category : category;
      }
    }

    final dates = _expandRecurrenceDates(
      dueDate: dueDate,
      recurrence: recurrence,
      occurrences: occurrences,
    );

    final recurrenceGroupId =
        (recurrence == 'once' && dates.length == 1) ? null : _uuid.v4();
    final createdTasks = <ClinicalCareTaskData>[];
    final taskIds = <String>[];

    await transaction(() async {
      for (var i = 0; i < dates.length; i++) {
        final taskId = _uuid.v4();
        taskIds.add(taskId);
        final companion = ClinicalCareTasksTableCompanion.insert(
          id: taskId,
          tenantId: tenantId,
          caseId: caseId,
          patientId: patientId,
          clinicServiceId: Value(clinicServiceId),
          assignedToUserId: Value(assignedToUserId),
          createdByUserId: Value(createdByUserId),
          recurrenceGroupId: Value(recurrenceGroupId),
          recurrence: Value(recurrence),
          sequenceNumber: Value(i + 1),
          totalOccurrences: Value(dates.length),
          title: title,
          category: Value(resolvedCategory),
          dueDate: dates[i],
          dueTime: Value(dueTime),
          unitPrice: Value(resolvedPrice),
          status: const Value('pending'),
          notes: Value(notes),
          createdAt: now,
          updatedAt: now,
          syncStatus: const Value('pending_push'),
        );

        await into(clinicalCareTasksTable).insert(companion);
        final inserted = await (select(clinicalCareTasksTable)
              ..where((t) => t.id.equals(taskId)))
            .getSingle();
        createdTasks.add(inserted);
      }

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'care_task',
        entityId: taskIds.first,
        action: 'create',
        payload: {
          'case_id': caseId,
          'clinic_service_id': clinicServiceId,
          'assigned_to_user_id': assignedToUserId,
          'recurrence_group_id': recurrenceGroupId,
          'recurrence': recurrence,
          'occurrences': dates.length,
          'task_ids': taskIds,
          'title': title,
          'category': resolvedCategory,
          'due_date': dueDate,
          'due_time': dueTime,
          'unit_price': resolvedPrice,
          'notes': notes,
        },
      );
    });

    return createdTasks;
  }

  List<String> _expandRecurrenceDates({
    required String dueDate,
    required String recurrence,
    required int occurrences,
  }) {
    if (recurrence == 'once' || occurrences <= 1) {
      return [dueDate];
    }

    final stepDays = switch (recurrence) {
      'every_2_days' => 2,
      'every_3_days' => 3,
      'weekly' => 7,
      _ => 1, // daily
    };

    final base = parseDateYmd(dueDate);
    return List.generate(occurrences, (i) {
      return formatDateYmd(base.add(Duration(days: i * stepDays)));
    });
  }

  Future<ClinicalCareTaskData> completeTask({
    required String tenantId,
    required String taskId,
    required String userId,
    double? unitPrice,
    String? completionNotes,
    String? linkedVisitId,
  }) async {
    return transaction(() async {
      final task = await (select(clinicalCareTasksTable)
            ..where((t) =>
                t.id.equals(taskId) &
                t.tenantId.equals(tenantId) &
                t.deletedAt.isNull()))
          .getSingleOrNull();

      if (task == null) {
        throw CarePlanException(
          CarePlanErrorCode.taskNotFound,
          'Care task not found.',
        );
      }
      if (task.status != 'pending') {
        throw CarePlanException(
          CarePlanErrorCode.taskNotPending,
          'Only pending care tasks can be completed.',
        );
      }

      final now = DateTime.now().toUtc();
      final finalPrice = unitPrice ?? task.unitPrice;

      await (update(clinicalCareTasksTable)..where((t) => t.id.equals(taskId)))
          .write(ClinicalCareTasksTableCompanion(
        status: const Value('completed'),
        unitPrice: Value(finalPrice),
        completedAt: Value(now),
        completedByUserId: Value(userId),
        completionNotes: Value(completionNotes),
        linkedVisitId: Value(linkedVisitId),
        updatedAt: Value(now),
        syncStatus: const Value('pending_push'),
      ));

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'care_task',
        entityId: taskId,
        action: 'complete',
        payload: {
          'unit_price': finalPrice,
          'completion_notes': completionNotes,
          'linked_visit_id': linkedVisitId,
        },
      );

      return (select(clinicalCareTasksTable)..where((t) => t.id.equals(taskId)))
          .getSingle();
    });
  }

  Future<ClinicalCareTaskData> rescheduleTask({
    required String tenantId,
    required String taskId,
    required String dueDate,
    String? dueTime,
  }) async {
    return transaction(() async {
      final task = await (select(clinicalCareTasksTable)
            ..where((t) =>
                t.id.equals(taskId) &
                t.tenantId.equals(tenantId) &
                t.deletedAt.isNull()))
          .getSingleOrNull();

      if (task == null) {
        throw CarePlanException(
          CarePlanErrorCode.taskNotFound,
          'Care task not found.',
        );
      }
      if (task.status != 'pending') {
        throw CarePlanException(
          CarePlanErrorCode.taskNotPending,
          'Only pending care tasks can be rescheduled.',
        );
      }

      final now = DateTime.now().toUtc();
      await (update(clinicalCareTasksTable)..where((t) => t.id.equals(taskId)))
          .write(ClinicalCareTasksTableCompanion(
        dueDate: Value(dueDate),
        dueTime: Value(dueTime),
        updatedAt: Value(now),
        syncStatus: const Value('pending_push'),
      ));

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'care_task',
        entityId: taskId,
        action: 'reschedule',
        payload: {
          'due_date': dueDate,
          'due_time': dueTime,
        },
      );

      return (select(clinicalCareTasksTable)..where((t) => t.id.equals(taskId)))
          .getSingle();
    });
  }

  Future<ClinicalCareTaskData> skipTask({
    required String tenantId,
    required String taskId,
    required String userId,
    required String reason,
  }) async {
    return transaction(() async {
      final task = await (select(clinicalCareTasksTable)
            ..where((t) =>
                t.id.equals(taskId) &
                t.tenantId.equals(tenantId) &
                t.deletedAt.isNull()))
          .getSingleOrNull();

      if (task == null) {
        throw CarePlanException(
          CarePlanErrorCode.taskNotFound,
          'Care task not found.',
        );
      }
      if (task.status != 'pending') {
        throw CarePlanException(
          CarePlanErrorCode.taskNotPending,
          'Only pending care tasks can be skipped.',
        );
      }

      final now = DateTime.now().toUtc();
      await (update(clinicalCareTasksTable)..where((t) => t.id.equals(taskId)))
          .write(ClinicalCareTasksTableCompanion(
        status: const Value('skipped'),
        skippedAt: Value(now),
        skippedByUserId: Value(userId),
        skipReason: Value(reason),
        updatedAt: Value(now),
        syncStatus: const Value('pending_push'),
      ));

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'care_task',
        entityId: taskId,
        action: 'skip',
        payload: {
          'reason': reason,
        },
      );

      return (select(clinicalCareTasksTable)..where((t) => t.id.equals(taskId)))
          .getSingle();
    });
  }

  Future<int> cancelSeries({
    required String tenantId,
    required String recurrenceGroupId,
  }) async {
    return transaction(() async {
      final pending = await (select(clinicalCareTasksTable)
            ..where((t) =>
                t.tenantId.equals(tenantId) &
                t.recurrenceGroupId.equals(recurrenceGroupId) &
                t.status.equals('pending') &
                t.deletedAt.isNull()))
          .get();

      if (pending.isEmpty) return 0;

      final now = DateTime.now().toUtc();
      for (final task in pending) {
        await (update(clinicalCareTasksTable)
              ..where((t) => t.id.equals(task.id)))
            .write(ClinicalCareTasksTableCompanion(
          status: const Value('cancelled'),
          updatedAt: Value(now),
          syncStatus: const Value('pending_push'),
        ));
      }

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'care_task',
        entityId: pending.first.id,
        action: 'cancel_series',
        payload: {
          'recurrence_group_id': recurrenceGroupId,
        },
      );
      return pending.length;
    });
  }

  Future<ClinicServiceData> createService({
    required String tenantId,
    required String name,
    String? code,
    String category = 'other',
    double defaultPrice = 0.0,
    String? description,
  }) async {
    final now = DateTime.now().toUtc();
    final id = _uuid.v4();
    await transaction(() async {
      await into(clinicServicesTable).insert(
        ClinicServicesTableCompanion.insert(
          id: id,
          tenantId: tenantId,
          name: name,
          code: Value(code),
          category: Value(category),
          defaultPrice: Value(defaultPrice),
          isActive: const Value(true),
          description: Value(description),
          createdAt: now,
          updatedAt: now,
          syncStatus: const Value('pending_push'),
        ),
      );

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'clinic_service',
        entityId: id,
        action: 'create',
        payload: {
          'id': id,
          'name': name,
          'code': code,
          'category': category,
          'default_price': defaultPrice,
          'is_active': true,
          'description': description,
        },
      );
    });

    return (select(clinicServicesTable)..where((s) => s.id.equals(id)))
        .getSingle();
  }

  Future<void> _enqueueMutation({
    required String tenantId,
    required String entityType,
    required String entityId,
    required String action,
    required Map<String, dynamic> payload,
  }) async {
    final now = DateTime.now().toUtc();
    await into(syncQueueTable).insert(
      SyncQueueTableCompanion.insert(
        id: _uuid.v7(),
        tenantId: tenantId,
        entityType: entityType,
        entityId: entityId,
        action: action,
        payload: jsonEncode(payload),
        clientTimestamp: now,
        idempotencyKey: _uuid.v7(),
        createdAt: now,
      ),
    );
  }
}
