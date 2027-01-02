import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../app_database.dart';
import '../tables/clinical_cases_table.dart';
import '../tables/inventory_products_table.dart';
import '../tables/medication_orders_table.dart';
import '../tables/patients_table.dart';
import '../tables/scheduled_doses_table.dart';
import '../tables/sync_queue_table.dart';

part 'medication_schedule_dao.g.dart';

enum MedicationScheduleErrorCode {
  doseNotPending,
  orderNotActive,
}

class MedicationScheduleException extends StateError {
  final MedicationScheduleErrorCode code;

  MedicationScheduleException(this.code, super.message);
}

class MedicationOrderWithDoses {
  final MedicationOrderData order;
  final List<ScheduledDoseData> doses;
  final String? caseNumber;
  final String? patientName;
  final String? patientSpecies;
  final String? casePrimaryVetId;
  final List<String> caseAssignedVetIds;

  const MedicationOrderWithDoses({
    required this.order,
    required this.doses,
    this.caseNumber,
    this.patientName,
    this.patientSpecies,
    this.casePrimaryVetId,
    this.caseAssignedVetIds = const [],
  });

  int get pendingCount => doses.where((d) => d.status == 'pending').length;

  int get administeredCount => doses.where((d) => d.status == 'administered').length;

  int get skippedCount => doses.where((d) => d.status == 'skipped').length;

  int get overdueCount {
    final now = DateTime.now().toUtc();
    return doses
        .where((d) => d.status == 'pending' && d.scheduledAt.toUtc().isBefore(now))
        .length;
  }

  int dueTodayCount([DateTime? reference]) {
    final nowLocal = (reference ?? DateTime.now()).toLocal();
    return doses.where((d) {
      if (d.status != 'pending') return false;
      final local = d.scheduledAt.toLocal();
      return local.year == nowLocal.year &&
          local.month == nowLocal.month &&
          local.day == nowLocal.day;
    }).length;
  }

  bool hasDueToday([DateTime? reference]) => dueTodayCount(reference) > 0;

  DateTime get endsAt {
    if (doses.isNotEmpty) {
      var maxAt = doses.first.scheduledAt;
      for (final d in doses.skip(1)) {
        if (d.scheduledAt.isAfter(maxAt)) {
          maxAt = d.scheduledAt;
        }
      }
      return maxAt;
    }
    return order.startedAt.add(Duration(days: math.max(0, order.durationDays - 1)));
  }

  DateTime? get nextDueAt {
    DateTime? earliest;
    for (final d in doses) {
      if (d.status != 'pending') continue;
      if (earliest == null || d.scheduledAt.isBefore(earliest)) {
        earliest = d.scheduledAt;
      }
    }
    return earliest;
  }
}

@DriftAccessor(tables: [
  MedicationOrdersTable,
  ScheduledDosesTable,
  InventoryProductsTable,
  ClinicalCasesTable,
  PatientsTable,
  SyncQueueTable,
])
class MedicationScheduleDao extends DatabaseAccessor<AppDatabase>
    with _$MedicationScheduleDaoMixin {
  MedicationScheduleDao(super.db);

  static const _uuid = Uuid();

  static int intervalHoursFor(String frequency) {
    switch (frequency) {
      case 'once':
        return 0;
      case 'q6h':
        return 6;
      case 'q8h':
        return 8;
      case 'q12h':
        return 12;
      case 'q48h':
        return 48;
      case 'q24h':
      default:
        return 24;
    }
  }

  static int totalDosesFor(String frequency, int durationDays) {
    final days = math.max(1, durationDays);
    switch (frequency) {
      case 'once':
        return 1;
      case 'q6h':
        return days * 4;
      case 'q8h':
        return days * 3;
      case 'q12h':
        return days * 2;
      case 'q48h':
        return (days / 2).ceil();
      case 'q24h':
      default:
        return days;
    }
  }

  /// Watch all medication orders and their scheduled doses for a clinical case.
  Stream<List<MedicationOrderWithDoses>> watchOrdersForCase({
    required String tenantId,
    required String caseId,
  }) {
    final ordersStream = (select(medicationOrdersTable)
          ..where((o) =>
              o.tenantId.equals(tenantId) &
              o.caseId.equals(caseId) &
              o.deletedAt.isNull())
          ..orderBy([(o) => OrderingTerm.desc(o.createdAt)]))
        .watch();

    final dosesStream = (select(scheduledDosesTable)
          ..where((d) => d.tenantId.equals(tenantId) & d.caseId.equals(caseId))
          ..orderBy([(d) => OrderingTerm.asc(d.sequenceNumber)]))
        .watch();

    late StreamController<List<MedicationOrderWithDoses>> controller;
    StreamSubscription<List<MedicationOrderData>>? ordersSub;
    StreamSubscription<List<ScheduledDoseData>>? dosesSub;
    List<MedicationOrderData>? latestOrders;
    List<ScheduledDoseData>? latestDoses;

    void emitIfReady() {
      if (controller.isClosed || latestOrders == null || latestDoses == null) {
        return;
      }
      final dosesByOrder = <String, List<ScheduledDoseData>>{};
      for (final dose in latestDoses!) {
        dosesByOrder.putIfAbsent(dose.medicationOrderId, () => []).add(dose);
      }
      controller.add(
        latestOrders!
            .map((order) => MedicationOrderWithDoses(
                  order: order,
                  doses: dosesByOrder[order.id] ?? const [],
                ))
            .toList(),
      );
    }

    controller = StreamController<List<MedicationOrderWithDoses>>(
      onListen: () {
        ordersSub = ordersStream.listen(
          (orders) {
            latestOrders = orders;
            emitIfReady();
          },
          onError: controller.addError,
        );
        dosesSub = dosesStream.listen(
          (doses) {
            latestDoses = doses;
            emitIfReady();
          },
          onError: controller.addError,
        );
      },
      onCancel: () async {
        await ordersSub?.cancel();
        await dosesSub?.cancel();
      },
    );

    return controller.stream;
  }

  static List<String> _parseAssignedVetIds(String rawJson) {
    if (rawJson.trim().isEmpty) return const [];
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
      }
    } catch (_) {}
    return const [];
  }

  /// Watch all clinic-wide medication orders joined with non-deleted cases and patients.
  Stream<List<MedicationOrderWithDoses>> watchAllClinicOrders({
    required String tenantId,
  }) {
    final ordersStream = (select(medicationOrdersTable)
          ..where((o) => o.tenantId.equals(tenantId) & o.deletedAt.isNull())
          ..orderBy([(o) => OrderingTerm.desc(o.startedAt)]))
        .watch();

    final dosesStream = (select(scheduledDosesTable)
          ..where((d) => d.tenantId.equals(tenantId))
          ..orderBy([(d) => OrderingTerm.asc(d.sequenceNumber)]))
        .watch();

    final casesStream = (select(clinicalCasesTable)
          ..where((c) => c.tenantId.equals(tenantId) & c.deletedAt.isNull()))
        .watch();

    final patientsStream = (select(patientsTable)
          ..where((p) => p.tenantId.equals(tenantId) & p.deletedAt.isNull()))
        .watch();

    late StreamController<List<MedicationOrderWithDoses>> controller;
    StreamSubscription<List<MedicationOrderData>>? ordersSub;
    StreamSubscription<List<ScheduledDoseData>>? dosesSub;
    StreamSubscription<List<ClinicalCaseData>>? casesSub;
    StreamSubscription<List<PatientData>>? patientsSub;

    List<MedicationOrderData>? latestOrders;
    List<ScheduledDoseData>? latestDoses;
    List<ClinicalCaseData>? latestCases;
    List<PatientData>? latestPatients;

    void emitIfReady() {
      if (controller.isClosed ||
          latestOrders == null ||
          latestDoses == null ||
          latestCases == null ||
          latestPatients == null) {
        return;
      }

      final caseById = <String, ClinicalCaseData>{
        for (final c in latestCases!) c.id: c,
      };
      final patientById = <String, PatientData>{
        for (final p in latestPatients!) p.id: p,
      };
      final dosesByOrder = <String, List<ScheduledDoseData>>{};
      for (final dose in latestDoses!) {
        dosesByOrder.putIfAbsent(dose.medicationOrderId, () => []).add(dose);
      }

      final results = <MedicationOrderWithDoses>[];
      for (final order in latestOrders!) {
        final caseRow = caseById[order.caseId];
        if (caseRow == null) continue;
        final patientRow = patientById[order.patientId];

        results.add(
          MedicationOrderWithDoses(
            order: order,
            doses: dosesByOrder[order.id] ?? const [],
            caseNumber: caseRow.caseNumber,
            patientName: patientRow?.nameOrTag,
            patientSpecies: patientRow?.species,
            casePrimaryVetId: caseRow.primaryVeterinarianId,
            caseAssignedVetIds: _parseAssignedVetIds(caseRow.assignedVeterinarianIds),
          ),
        );
      }
      controller.add(results);
    }

    controller = StreamController<List<MedicationOrderWithDoses>>(
      onListen: () {
        ordersSub = ordersStream.listen(
          (orders) {
            latestOrders = orders;
            emitIfReady();
          },
          onError: controller.addError,
        );
        dosesSub = dosesStream.listen(
          (doses) {
            latestDoses = doses;
            emitIfReady();
          },
          onError: controller.addError,
        );
        casesSub = casesStream.listen(
          (cases) {
            latestCases = cases;
            emitIfReady();
          },
          onError: controller.addError,
        );
        patientsSub = patientsStream.listen(
          (patients) {
            latestPatients = patients;
            emitIfReady();
          },
          onError: controller.addError,
        );
      },
      onCancel: () async {
        await ordersSub?.cancel();
        await dosesSub?.cancel();
        await casesSub?.cancel();
        await patientsSub?.cancel();
      },
    );

    return controller.stream;
  }

  /// Fetch active medication orders across all cases for a patient (duplicate-therapy safety alert).
  Future<List<MedicationOrderWithDoses>> getActiveOrdersForPatient({
    required String tenantId,
    required String patientId,
  }) async {
    final orders = await (select(medicationOrdersTable)
          ..where((o) =>
              o.tenantId.equals(tenantId) &
              o.patientId.equals(patientId) &
              o.status.equals('active') &
              o.deletedAt.isNull())
          ..orderBy([(o) => OrderingTerm.desc(o.createdAt)]))
        .get();

    if (orders.isEmpty) return [];

    final orderIds = orders.map((o) => o.id).toList();
    final caseIds = orders.map((o) => o.caseId).toSet().toList();

    final doses = await (select(scheduledDosesTable)
          ..where((d) => d.medicationOrderId.isIn(orderIds))
          ..orderBy([(d) => OrderingTerm.asc(d.sequenceNumber)]))
        .get();

    final cases = await (select(clinicalCasesTable)
          ..where((c) => c.id.isIn(caseIds) & c.deletedAt.isNull()))
        .get();
    final caseNumberById = {for (final c in cases) c.id: c.caseNumber};
    final validCaseIds = caseNumberById.keys.toSet();

    final dosesByOrder = <String, List<ScheduledDoseData>>{};
    for (final dose in doses) {
      dosesByOrder.putIfAbsent(dose.medicationOrderId, () => []).add(dose);
    }

    return orders
        .where((o) => validCaseIds.isEmpty || validCaseIds.contains(o.caseId))
        .map((o) => MedicationOrderWithDoses(
              order: o,
              doses: dosesByOrder[o.id] ?? const [],
              caseNumber: caseNumberById[o.caseId],
            ))
        .toList();
  }

  /// Fetch available inventory products for medication selection.
  Future<List<InventoryProductData>> getAvailableProducts({
    required String tenantId,
  }) {
    return (select(inventoryProductsTable)
          ..where((p) => p.tenantId.equals(tenantId))
          ..orderBy([(p) => OrderingTerm.asc(p.name)]))
        .get();
  }

  /// Create a medication course offline: Dose #1 is administered immediately at T0,
  /// remaining doses are scheduled as pending, and a sync_queue mutation is enqueued.
  Future<MedicationOrderWithDoses> createCourseOffline({
    required String tenantId,
    required String caseId,
    required String patientId,
    required String productId,
    required String productName,
    required String baseUnit,
    required String userId,
    required String userName,
    required String doseAmountBaseUnits,
    required String frequency,
    required int durationDays,
    String? route,
    String? visitId,
    String? instructions,
    DateTime? startedAt,
  }) async {
    return transaction(() async {
      final now = (startedAt ?? DateTime.now()).toUtc();
      final effectiveDays = frequency == 'once' ? 1 : math.max(1, durationDays);
      final intervalHours = intervalHoursFor(frequency);
      final totalDoses = totalDosesFor(frequency, effectiveDays);
      final orderId = _uuid.v4();
      final firstDoseAdminId = _uuid.v4();
      final orderStatus = totalDoses == 1 ? 'completed' : 'active';

      final patientRow = await (select(patientsTable)
            ..where((p) => p.id.equals(patientId)))
          .getSingleOrNull();

      final orderCompanion = MedicationOrdersTableCompanion.insert(
        id: orderId,
        tenantId: tenantId,
        caseId: caseId,
        patientId: patientId,
        productId: productId,
        productName: Value(productName),
        baseUnit: Value(baseUnit),
        prescribedByUserId: userId,
        prescribedByName: Value(userName),
        doseAmountBaseUnits: doseAmountBaseUnits,
        route: Value(route),
        frequency: frequency,
        intervalHours: Value(intervalHours),
        durationDays: Value(effectiveDays),
        totalDoses: Value(totalDoses),
        startedAt: now,
        status: Value(orderStatus),
        instructions: Value(instructions),
        createdAt: now,
        updatedAt: now,
        syncStatus: const Value('pending_create'),
      );

      await into(medicationOrdersTable).insert(orderCompanion);

      if (visitId != null && visitId.isNotEmpty) {
        await into(db.doseAdministrationsTable).insertOnConflictUpdate(
          DoseAdministrationsTableCompanion.insert(
            id: firstDoseAdminId,
            tenantId: tenantId,
            visitId: visitId,
            caseId: caseId,
            patientId: patientId,
            productId: Value(productId),
            medicineName: productName,
            doseQuantity: doseAmountBaseUnits,
            unit: baseUnit,
            route: route ?? 'IM',
            clinicalNotes: Value(instructions),
            veterinarianId: userId,
            veterinarianName: userName,
            administeredAt: now,
            createdAt: now,
            syncStatus: const Value('synced'),
          ),
        );
      }

      final doseIds = <String>[];
      final createdDoses = <ScheduledDoseData>[];

      for (var seq = 1; seq <= totalDoses; seq++) {
        final doseId = _uuid.v4();
        doseIds.add(doseId);
        final scheduledAt = seq == 1
            ? now
            : now.add(Duration(hours: (seq - 1) * intervalHours));
        final isFirst = seq == 1;

        final doseCompanion = ScheduledDosesTableCompanion.insert(
          id: doseId,
          tenantId: tenantId,
          medicationOrderId: orderId,
          caseId: caseId,
          patientId: patientId,
          productId: productId,
          sequenceNumber: seq,
          scheduledAt: scheduledAt,
          status: Value(isFirst ? 'administered' : 'pending'),
          doseAdministrationId: Value(isFirst ? firstDoseAdminId : null),
          administeredAt: Value(isFirst ? now : null),
          administeredByUserId: Value(isFirst ? userId : null),
          administeredByName: Value(isFirst ? userName : null),
          createdAt: now,
          updatedAt: now,
          syncStatus: const Value('pending_create'),
        );

        await into(scheduledDosesTable).insert(doseCompanion);
        createdDoses.add(ScheduledDoseData(
          id: doseId,
          tenantId: tenantId,
          medicationOrderId: orderId,
          caseId: caseId,
          patientId: patientId,
          productId: productId,
          sequenceNumber: seq,
          scheduledAt: scheduledAt,
          status: isFirst ? 'administered' : 'pending',
          doseAdministrationId: isFirst ? firstDoseAdminId : null,
          administeredAt: isFirst ? now : null,
          administeredByUserId: isFirst ? userId : null,
          administeredByName: isFirst ? userName : null,
          createdAt: now,
          updatedAt: now,
          syncStatus: 'pending_create',
        ));
      }

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'medication_order',
        entityId: orderId,
        action: 'create',
        payload: {
          'id': orderId,
          'first_dose_administration_id': firstDoseAdminId,
          'case_id': caseId,
          'product_id': productId,
          'dose_amount_base_units': doseAmountBaseUnits,
          'route': route,
          'frequency': frequency,
          'duration_days': effectiveDays,
          'started_at': now.toIso8601String(),
          if (visitId != null && visitId.isNotEmpty) 'visit_id': visitId,
          if (instructions != null && instructions.isNotEmpty)
            'instructions': instructions,
          'scheduled_dose_ids': doseIds,
        },
        now: now,
      );

      final savedOrder = await (select(medicationOrdersTable)
            ..where((o) => o.id.equals(orderId)))
          .getSingle();

      return MedicationOrderWithDoses(
        order: savedOrder,
        doses: createdDoses,
        patientName: patientRow?.nameOrTag,
      );
    });
  }

  /// Administer a pending scheduled dose offline and enqueue sync mutation.
  Future<void> administerDoseOffline({
    required String tenantId,
    required String doseId,
    required String userId,
    required String userName,
    String? visitId,
    String? clinicalNotes,
  }) async {
    await transaction(() async {
      final dose = await (select(scheduledDosesTable)
            ..where((d) => d.id.equals(doseId) & d.tenantId.equals(tenantId)))
          .getSingleOrNull();

      if (dose == null || dose.status != 'pending') {
        throw MedicationScheduleException(
          MedicationScheduleErrorCode.doseNotPending,
          'Scheduled dose is not pending.',
        );
      }

      final now = DateTime.now().toUtc();
      await (update(scheduledDosesTable)..where((d) => d.id.equals(doseId)))
          .write(ScheduledDosesTableCompanion(
        status: const Value('administered'),
        administeredAt: Value(now),
        administeredByUserId: Value(userId),
        administeredByName: Value(userName),
        updatedAt: Value(now),
        syncStatus: const Value('pending_update'),
      ));

      await _autoCompleteOrderIfDone(dose.medicationOrderId, now);

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'scheduled_dose',
        entityId: doseId,
        action: 'administer',
        payload: {
          'administered_at': now.toIso8601String(),
          if (visitId != null && visitId.isNotEmpty) 'visit_id': visitId,
          if (clinicalNotes != null && clinicalNotes.isNotEmpty)
            'clinical_notes': clinicalNotes,
        },
        now: now,
      );
    });
  }

  /// Skip a pending scheduled dose offline with reason and enqueue sync mutation.
  Future<void> skipDoseOffline({
    required String tenantId,
    required String doseId,
    required String userId,
    required String userName,
    required String reason,
  }) async {
    await transaction(() async {
      final dose = await (select(scheduledDosesTable)
            ..where((d) => d.id.equals(doseId) & d.tenantId.equals(tenantId)))
          .getSingleOrNull();

      if (dose == null || dose.status != 'pending') {
        throw MedicationScheduleException(
          MedicationScheduleErrorCode.doseNotPending,
          'Scheduled dose is not pending.',
        );
      }

      final now = DateTime.now().toUtc();
      await (update(scheduledDosesTable)..where((d) => d.id.equals(doseId)))
          .write(ScheduledDosesTableCompanion(
        status: const Value('skipped'),
        skippedAt: Value(now),
        skippedByUserId: Value(userId),
        skippedByName: Value(userName),
        skipReason: Value(reason.trim()),
        updatedAt: Value(now),
        syncStatus: const Value('pending_update'),
      ));

      await _autoCompleteOrderIfDone(dose.medicationOrderId, now);

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'scheduled_dose',
        entityId: doseId,
        action: 'skip',
        payload: {'reason': reason.trim()},
        now: now,
      );
    });
  }

  /// Discontinue an active medication order offline: cancels only remaining pending doses.
  Future<List<String>> discontinueOrderOffline({
    required String tenantId,
    required String orderId,
    required String userId,
    required String reason,
  }) async {
    return transaction(() async {
      final order = await (select(medicationOrdersTable)
            ..where((o) => o.id.equals(orderId) & o.tenantId.equals(tenantId)))
          .getSingleOrNull();

      if (order == null || order.status != 'active') {
        throw MedicationScheduleException(
          MedicationScheduleErrorCode.orderNotActive,
          'Medication order is not active.',
        );
      }

      final now = DateTime.now().toUtc();
      final pendingDoses = await (select(scheduledDosesTable)
            ..where((d) =>
                d.medicationOrderId.equals(orderId) &
                d.status.equals('pending')))
          .get();

      await (update(medicationOrdersTable)..where((o) => o.id.equals(orderId)))
          .write(MedicationOrdersTableCompanion(
        status: const Value('discontinued'),
        discontinuedAt: Value(now),
        discontinuedByUserId: Value(userId),
        discontinuationReason: Value(reason.trim()),
        updatedAt: Value(now),
        syncStatus: const Value('pending_update'),
      ));

      await (update(scheduledDosesTable)
            ..where((d) =>
                d.medicationOrderId.equals(orderId) &
                d.status.equals('pending')))
          .write(ScheduledDosesTableCompanion(
        status: const Value('cancelled'),
        updatedAt: Value(now),
        syncStatus: const Value('pending_update'),
      ));

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'medication_order',
        entityId: orderId,
        action: 'discontinue',
        payload: {'reason': reason.trim()},
        now: now,
      );

      return pendingDoses.map((d) => d.id).toList();
    });
  }

  Future<void> _autoCompleteOrderIfDone(String orderId, DateTime now) async {
    final remaining = await (select(scheduledDosesTable)
          ..where((d) =>
              d.medicationOrderId.equals(orderId) &
              d.status.equals('pending')))
        .get();
    if (remaining.isEmpty) {
      await (update(medicationOrdersTable)..where((o) => o.id.equals(orderId)))
          .write(MedicationOrdersTableCompanion(
        status: const Value('completed'),
        updatedAt: Value(now),
      ));
    }
  }

  Future<void> _enqueueMutation({
    required String tenantId,
    required String entityType,
    required String entityId,
    required String action,
    required Map<String, dynamic> payload,
    required DateTime now,
  }) async {
    await into(syncQueueTable).insert(SyncQueueTableCompanion.insert(
      id: _uuid.v4(),
      tenantId: tenantId,
      idempotencyKey: _uuid.v4(),
      entityType: entityType,
      entityId: entityId,
      action: action,
      payload: jsonEncode(payload),
      status: const Value('pending'),
      clientTimestamp: now,
      createdAt: now,
    ));
  }
}
