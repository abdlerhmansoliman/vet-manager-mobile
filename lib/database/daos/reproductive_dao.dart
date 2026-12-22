import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../app_database.dart';
import '../tables/clients_table.dart';
import '../tables/inventory_products_table.dart';
import '../tables/media_upload_queue_table.dart';
import '../tables/patients_table.dart';
import '../tables/reproductive_cases_table.dart';
import '../tables/reproductive_doses_table.dart';
import '../tables/reproductive_visits_table.dart';
import '../tables/sync_queue_table.dart';

part 'reproductive_dao.g.dart';

class ReproductiveCaseBundle {
  final ReproductiveCaseData reproductiveCase;
  final PatientData patient;
  final ClientData client;
  final int visitsCount;

  const ReproductiveCaseBundle({
    required this.reproductiveCase,
    required this.patient,
    required this.client,
    this.visitsCount = 0,
  });
}

class ReproductiveCaseDetailBundle {
  final ReproductiveCaseData reproductiveCase;
  final PatientData patient;
  final ClientData client;
  final List<ReproductiveVisitData> visits;
  final Map<String, List<ReproductiveDoseData>> dosesByVisit;
  final Map<String, List<MediaUploadQueueData>> mediaByVisit;

  const ReproductiveCaseDetailBundle({
    required this.reproductiveCase,
    required this.patient,
    required this.client,
    required this.visits,
    required this.dosesByVisit,
    required this.mediaByVisit,
  });
}

class ReproductiveKpisData {
  final int dueToday;
  final int overdue;
  final int activeMonitoring;
  final int confirmedPregnant;

  const ReproductiveKpisData({
    required this.dueToday,
    required this.overdue,
    required this.activeMonitoring,
    required this.confirmedPregnant,
  });
}

@DriftAccessor(tables: [
  ReproductiveCasesTable,
  ReproductiveVisitsTable,
  ReproductiveDosesTable,
  PatientsTable,
  ClientsTable,
  MediaUploadQueueTable,
  SyncQueueTable,
  InventoryProductsTable,
])
class ReproductiveDao extends DatabaseAccessor<AppDatabase> with _$ReproductiveDaoMixin {
  ReproductiveDao(super.db);

  static const _uuid = Uuid();

  static const Set<String> _activeStatuses = {
    'monitoring',
    'inseminated',
    'pregnant',
    'empty',
  };

  static const Map<String, int> _gestationDays = {
    'equine': 340,
    'horse': 340,
    'camel': 385,
    'bovine': 283,
    'cattle': 283,
    'cow': 283,
    'ovine': 150,
    'sheep': 150,
    'caprine': 150,
    'goat': 150,
    'canine': 63,
    'dog': 63,
    'feline': 63,
    'cat': 63,
  };

  static DateTime? calculateExpectedDeliveryDate(DateTime? inseminationDate, String? species) {
    if (inseminationDate == null || species == null || species.trim().isEmpty) {
      return null;
    }
    final days = _gestationDays[species.trim().toLowerCase()];
    if (days == null) return null;
    final base = DateTime.utc(inseminationDate.year, inseminationDate.month, inseminationDate.day);
    return base.add(Duration(days: days));
  }

  static String _dateOnly(DateTime dt) => dt.toIso8601String().substring(0, 10);

  Stream<List<ReproductiveCaseBundle>> watchCases({
    required String tenantId,
    String? patientId,
    String? status,
    String? cycleType,
    String? pregnancyStatus,
    String? due,
    String? search,
  }) {
    final query = select(reproductiveCasesTable).join([
      innerJoin(patientsTable, patientsTable.id.equalsExp(reproductiveCasesTable.patientId)),
      innerJoin(clientsTable, clientsTable.id.equalsExp(patientsTable.clientId)),
    ])
      ..where(reproductiveCasesTable.tenantId.equals(tenantId))
      ..where(reproductiveCasesTable.deletedAt.isNull())
      ..where(reproductiveCasesTable.isPlaceholder.equals(false));

    if (patientId != null && patientId.isNotEmpty) {
      query.where(reproductiveCasesTable.patientId.equals(patientId));
    }
    if (status != null && status.isNotEmpty) {
      query.where(reproductiveCasesTable.status.equals(status));
    }
    if (cycleType != null && cycleType.isNotEmpty) {
      query.where(reproductiveCasesTable.cycleType.equals(cycleType));
    }
    if (pregnancyStatus != null && pregnancyStatus.isNotEmpty) {
      query.where(reproductiveCasesTable.latestPregnancyStatus.equals(pregnancyStatus));
    }

    query.orderBy([OrderingTerm.desc(reproductiveCasesTable.createdAt)]);

    return query.watch().asyncMap((rows) async {
      final todayStr = _dateOnly(DateTime.now());
      final searchLower = search?.trim().toLowerCase() ?? '';
      final caseIds = rows.map((r) => r.readTable(reproductiveCasesTable).id).toList();

      final visitCounts = <String, int>{};
      if (caseIds.isNotEmpty) {
        final visits = await (select(reproductiveVisitsTable)
              ..where((v) => v.reproductiveCaseId.isIn(caseIds) & v.deletedAt.isNull()))
            .get();
        for (final v in visits) {
          visitCounts[v.reproductiveCaseId] = (visitCounts[v.reproductiveCaseId] ?? 0) + 1;
        }
      }

      final bundles = <ReproductiveCaseBundle>[];
      for (final row in rows) {
        final rc = row.readTable(reproductiveCasesTable);
        final patient = row.readTable(patientsTable);
        final client = row.readTable(clientsTable);

        if (due != null && due.isNotEmpty) {
          if (!_activeStatuses.contains(rc.status) || rc.nextVisitDate == null) {
            continue;
          }
          final nextStr = _dateOnly(rc.nextVisitDate!);
          if (due == 'today' && nextStr != todayStr) continue;
          if (due == 'overdue' && nextStr.compareTo(todayStr) >= 0) continue;
          if (due == 'upcoming' && nextStr.compareTo(todayStr) < 0) continue;
        }

        if (searchLower.isNotEmpty) {
          final matches = rc.caseNumber.toLowerCase().contains(searchLower) ||
              (rc.title?.toLowerCase().contains(searchLower) ?? false) ||
              (rc.sireName?.toLowerCase().contains(searchLower) ?? false) ||
              patient.nameOrTag.toLowerCase().contains(searchLower) ||
              client.name.toLowerCase().contains(searchLower);
          if (!matches) continue;
        }

        bundles.add(ReproductiveCaseBundle(
          reproductiveCase: rc,
          patient: patient,
          client: client,
          visitsCount: visitCounts[rc.id] ?? 0,
        ));
      }
      return bundles;
    });
  }

  Future<ReproductiveKpisData> getKpis(String tenantId) async {
    final cases = await (select(reproductiveCasesTable)
          ..where((c) => c.tenantId.equals(tenantId) & c.deletedAt.isNull() & c.isPlaceholder.equals(false)))
        .get();

    final todayStr = _dateOnly(DateTime.now());
    int dueToday = 0;
    int overdue = 0;
    int activeMonitoring = 0;
    int confirmedPregnant = 0;

    for (final c in cases) {
      if (c.status == 'monitoring' || c.status == 'inseminated') {
        activeMonitoring++;
      }
      if (c.status == 'pregnant') {
        confirmedPregnant++;
      }
      if (_activeStatuses.contains(c.status) && c.nextVisitDate != null) {
        final nextStr = _dateOnly(c.nextVisitDate!);
        if (nextStr == todayStr) {
          dueToday++;
        } else if (nextStr.compareTo(todayStr) < 0) {
          overdue++;
        }
      }
    }

    return ReproductiveKpisData(
      dueToday: dueToday,
      overdue: overdue,
      activeMonitoring: activeMonitoring,
      confirmedPregnant: confirmedPregnant,
    );
  }

  Stream<ReproductiveCaseDetailBundle?> watchCaseDetail(String caseId) {
    final caseQuery = select(reproductiveCasesTable).join([
      innerJoin(patientsTable, patientsTable.id.equalsExp(reproductiveCasesTable.patientId)),
      innerJoin(clientsTable, clientsTable.id.equalsExp(patientsTable.clientId)),
    ])
      ..where(reproductiveCasesTable.id.equals(caseId))
      ..where(reproductiveCasesTable.deletedAt.isNull());

    return caseQuery.watchSingleOrNull().asyncMap((row) async {
      if (row == null) return null;

      final rc = row.readTable(reproductiveCasesTable);
      final patient = row.readTable(patientsTable);
      final client = row.readTable(clientsTable);

      final visits = await (select(reproductiveVisitsTable)
            ..where((v) => v.reproductiveCaseId.equals(caseId) & v.deletedAt.isNull())
            ..orderBy([(v) => OrderingTerm.asc(v.visitNumber)]))
          .get();

      final visitIds = visits.map((v) => v.id).toList();
      final dosesByVisit = <String, List<ReproductiveDoseData>>{};
      final mediaByVisit = <String, List<MediaUploadQueueData>>{};

      if (visitIds.isNotEmpty) {
        final doses = await (select(reproductiveDosesTable)
              ..where((d) => d.reproductiveVisitId.isIn(visitIds))
              ..orderBy([(d) => OrderingTerm.desc(d.administeredAt)]))
            .get();
        for (final d in doses) {
          dosesByVisit.putIfAbsent(d.reproductiveVisitId, () => []).add(d);
        }

        final media = await (select(mediaUploadQueueTable)
              ..where((m) => m.reproductiveVisitId.isIn(visitIds))
              ..orderBy([(m) => OrderingTerm.desc(m.createdAt)]))
            .get();
        for (final m in media) {
          if (m.reproductiveVisitId != null) {
            mediaByVisit.putIfAbsent(m.reproductiveVisitId!, () => []).add(m);
          }
        }
      }

      return ReproductiveCaseDetailBundle(
        reproductiveCase: rc,
        patient: patient,
        client: client,
        visits: visits,
        dosesByVisit: dosesByVisit,
        mediaByVisit: mediaByVisit,
      );
    });
  }

  Future<ReproductiveCaseData> createCase({
    required String tenantId,
    required String patientId,
    String? attendingVetId,
    String? title,
    String cycleType = 'breeding_tracking',
    String status = 'monitoring',
    String? breedingMethod,
    String? sirePatientId,
    String? sireName,
    DateTime? inseminationDate,
    DateTime? expectedDeliveryDate,
    String? notes,
  }) async {
    return transaction(() async {
      final now = DateTime.now().toUtc();
      final id = _uuid.v7();

      final patient = await (select(patientsTable)..where((p) => p.id.equals(patientId))).getSingle();
      final effectiveEdd = expectedDeliveryDate ?? calculateExpectedDeliveryDate(inseminationDate, patient.species);

      final existingCount = await (select(reproductiveCasesTable)
            ..where((c) => c.tenantId.equals(tenantId)))
          .get();
      final seq = (existingCount.length + 1).toString().padLeft(4, '0');
      final caseNumber = 'REP-${now.year}-$seq';

      final saved = await into(reproductiveCasesTable).insertReturning(
        ReproductiveCasesTableCompanion(
          id: Value(id),
          tenantId: Value(tenantId),
          caseNumber: Value(caseNumber),
          patientId: Value(patientId),
          attendingVetId: Value(attendingVetId),
          title: Value(title),
          cycleType: Value(cycleType),
          status: Value(status),
          breedingMethod: Value(breedingMethod),
          sirePatientId: Value(sirePatientId),
          sireName: Value(sireName),
          inseminationDate: Value(inseminationDate),
          expectedDeliveryDate: Value(effectiveEdd),
          notes: Value(notes),
          isPlaceholder: const Value(false),
          createdAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending_create'),
        ),
      );

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'reproductive_case',
        entityId: id,
        action: 'create',
        payload: {
          'id': id,
          'case_number': caseNumber,
          'patient_id': patientId,
          'attending_vet_id': attendingVetId,
          'title': title,
          'cycle_type': cycleType,
          'status': status,
          'breeding_method': breedingMethod,
          'sire_patient_id': sirePatientId,
          'sire_name': sireName,
          'insemination_date': inseminationDate != null ? _dateOnly(inseminationDate) : null,
          'expected_delivery_date': effectiveEdd != null ? _dateOnly(effectiveEdd) : null,
          'notes': notes,
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
        },
        createdAt: now,
      );

      return saved;
    });
  }

  Future<ReproductiveCaseData> updateCase({
    required String caseId,
    String? attendingVetId,
    String? title,
    String? cycleType,
    String? status,
    String? breedingMethod,
    String? sirePatientId,
    String? sireName,
    DateTime? inseminationDate,
    DateTime? expectedDeliveryDate,
    String? notes,
  }) async {
    return transaction(() async {
      final now = DateTime.now().toUtc();
      final existing = await (select(reproductiveCasesTable)..where((c) => c.id.equals(caseId))).getSingle();
      final patient = await (select(patientsTable)..where((p) => p.id.equals(existing.patientId))).getSingle();

      final effectiveEdd = expectedDeliveryDate ??
          (inseminationDate != null && existing.expectedDeliveryDate == null
              ? calculateExpectedDeliveryDate(inseminationDate, patient.species)
              : existing.expectedDeliveryDate);

      await (update(reproductiveCasesTable)..where((c) => c.id.equals(caseId))).write(
        ReproductiveCasesTableCompanion(
          attendingVetId: Value(attendingVetId),
          title: Value(title),
          cycleType: Value(cycleType ?? existing.cycleType),
          status: Value(status ?? existing.status),
          breedingMethod: Value(breedingMethod),
          sirePatientId: Value(sirePatientId),
          sireName: Value(sireName),
          inseminationDate: Value(inseminationDate),
          expectedDeliveryDate: Value(effectiveEdd),
          notes: Value(notes),
          updatedAt: Value(now),
          syncStatus: Value(existing.syncStatus == 'pending_create' ? 'pending_create' : 'pending_update'),
        ),
      );

      await _enqueueMutation(
        tenantId: existing.tenantId,
        entityType: 'reproductive_case',
        entityId: caseId,
        action: 'update',
        payload: {
          'id': caseId,
          'attending_vet_id': attendingVetId,
          'title': title,
          'cycle_type': cycleType ?? existing.cycleType,
          'status': status ?? existing.status,
          'breeding_method': breedingMethod,
          'sire_patient_id': sirePatientId,
          'sire_name': sireName,
          'insemination_date': inseminationDate != null ? _dateOnly(inseminationDate) : null,
          'expected_delivery_date': effectiveEdd != null ? _dateOnly(effectiveEdd) : null,
          'notes': notes,
          'updated_at': now.toIso8601String(),
        },
        createdAt: now,
      );

      return (select(reproductiveCasesTable)..where((c) => c.id.equals(caseId))).getSingle();
    });
  }

  Future<void> deleteCase(String caseId) async {
    await transaction(() async {
      final existing = await (select(reproductiveCasesTable)..where((c) => c.id.equals(caseId))).getSingle();
      final signedVisits = await (select(reproductiveVisitsTable)
            ..where((v) => v.reproductiveCaseId.equals(caseId) & v.isSigned.equals(true) & v.deletedAt.isNull()))
          .get();
      if (signedVisits.isNotEmpty) {
        throw StateError('Cannot delete a reproductive case that contains signed visits.');
      }

      final now = DateTime.now().toUtc();
      await (update(reproductiveVisitsTable)..where((v) => v.reproductiveCaseId.equals(caseId))).write(
        ReproductiveVisitsTableCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );
      await (update(reproductiveCasesTable)..where((c) => c.id.equals(caseId))).write(
        ReproductiveCasesTableCompanion(deletedAt: Value(now), updatedAt: Value(now), syncStatus: const Value('pending_delete')),
      );

      await _enqueueMutation(
        tenantId: existing.tenantId,
        entityType: 'reproductive_case',
        entityId: caseId,
        action: 'delete',
        payload: {'id': caseId, 'updated_at': now.toIso8601String()},
        createdAt: now,
      );
    });
  }

  Future<ReproductiveVisitData> createVisit({
    required String tenantId,
    required String reproductiveCaseId,
    required DateTime visitDate,
    String? vetId,
    String? pregnancyCheck,
    String? rightOvary,
    String? leftOvary,
    String? uterineEdema,
    List<String>? cervix,
    String? uterineTone,
    String? uterus,
    List<String>? inseminationTimeAdvice,
    String? medicationsNotes,
    String? notes,
    DateTime? nextVisitDate,
  }) async {
    return transaction(() async {
      final now = DateTime.now().toUtc();
      final id = _uuid.v7();

      final existingVisits = await (select(reproductiveVisitsTable)
            ..where((v) => v.reproductiveCaseId.equals(reproductiveCaseId)))
          .get();
      int maxNum = 0;
      for (final v in existingVisits) {
        if (v.visitNumber > maxNum) maxNum = v.visitNumber;
      }
      final visitNumber = maxNum + 1;

      final cervixJson = cervix != null ? jsonEncode(cervix) : null;
      final adviceJson = inseminationTimeAdvice != null ? jsonEncode(inseminationTimeAdvice) : null;

      final saved = await into(reproductiveVisitsTable).insertReturning(
        ReproductiveVisitsTableCompanion(
          id: Value(id),
          tenantId: Value(tenantId),
          reproductiveCaseId: Value(reproductiveCaseId),
          visitNumber: Value(visitNumber),
          visitDate: Value(visitDate),
          vetId: Value(vetId),
          pregnancyCheck: Value(pregnancyCheck),
          rightOvary: Value(rightOvary),
          leftOvary: Value(leftOvary),
          uterineEdema: Value(uterineEdema),
          cervix: Value(cervixJson),
          uterineTone: Value(uterineTone),
          uterus: Value(uterus),
          inseminationTimeAdvice: Value(adviceJson),
          medicationsNotes: Value(medicationsNotes),
          notes: Value(notes),
          nextVisitDate: Value(nextVisitDate),
          isSigned: const Value(false),
          isPlaceholder: const Value(false),
          createdAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending_create'),
        ),
      );

      await _recalculateCaseRollup(reproductiveCaseId);

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'reproductive_visit',
        entityId: id,
        action: 'create',
        payload: {
          'id': id,
          'reproductive_case_id': reproductiveCaseId,
          'visit_number': visitNumber,
          'visit_date': visitDate.toUtc().toIso8601String(),
          'vet_id': vetId,
          'pregnancy_check': pregnancyCheck,
          'right_ovary': rightOvary,
          'left_ovary': leftOvary,
          'uterine_edema': uterineEdema,
          'cervix': cervix ?? [],
          'uterine_tone': uterineTone,
          'uterus': uterus,
          'insemination_time_advice': inseminationTimeAdvice ?? [],
          'medications_notes': medicationsNotes,
          'notes': notes,
          'next_visit_date': nextVisitDate != null ? _dateOnly(nextVisitDate) : null,
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
        },
        createdAt: now,
      );

      return saved;
    });
  }

  Future<ReproductiveVisitData> updateVisit({
    required String visitId,
    DateTime? visitDate,
    String? vetId,
    String? pregnancyCheck,
    String? rightOvary,
    String? leftOvary,
    String? uterineEdema,
    List<String>? cervix,
    String? uterineTone,
    String? uterus,
    List<String>? inseminationTimeAdvice,
    String? medicationsNotes,
    String? notes,
    DateTime? nextVisitDate,
  }) async {
    return transaction(() async {
      final existing = await (select(reproductiveVisitsTable)..where((v) => v.id.equals(visitId))).getSingle();
      if (existing.isSigned) {
        throw StateError('Reproductive visit is signed and locked.');
      }

      final now = DateTime.now().toUtc();
      final cervixJson = cervix != null ? jsonEncode(cervix) : null;
      final adviceJson = inseminationTimeAdvice != null ? jsonEncode(inseminationTimeAdvice) : null;

      await (update(reproductiveVisitsTable)..where((v) => v.id.equals(visitId))).write(
        ReproductiveVisitsTableCompanion(
          visitDate: visitDate != null ? Value(visitDate) : const Value.absent(),
          vetId: Value(vetId),
          pregnancyCheck: Value(pregnancyCheck),
          rightOvary: Value(rightOvary),
          leftOvary: Value(leftOvary),
          uterineEdema: Value(uterineEdema),
          cervix: Value(cervixJson),
          uterineTone: Value(uterineTone),
          uterus: Value(uterus),
          inseminationTimeAdvice: Value(adviceJson),
          medicationsNotes: Value(medicationsNotes),
          notes: Value(notes),
          nextVisitDate: Value(nextVisitDate),
          updatedAt: Value(now),
          syncStatus: Value(existing.syncStatus == 'pending_create' ? 'pending_create' : 'pending_update'),
        ),
      );

      await _recalculateCaseRollup(existing.reproductiveCaseId);

      await _enqueueMutation(
        tenantId: existing.tenantId,
        entityType: 'reproductive_visit',
        entityId: visitId,
        action: 'update',
        payload: {
          'id': visitId,
          'visit_date': (visitDate ?? existing.visitDate).toUtc().toIso8601String(),
          'vet_id': vetId,
          'pregnancy_check': pregnancyCheck,
          'right_ovary': rightOvary,
          'left_ovary': leftOvary,
          'uterine_edema': uterineEdema,
          'cervix': cervix ?? [],
          'uterine_tone': uterineTone,
          'uterus': uterus,
          'insemination_time_advice': inseminationTimeAdvice ?? [],
          'medications_notes': medicationsNotes,
          'notes': notes,
          'next_visit_date': nextVisitDate != null ? _dateOnly(nextVisitDate) : null,
          'updated_at': now.toIso8601String(),
        },
        createdAt: now,
      );

      return (select(reproductiveVisitsTable)..where((v) => v.id.equals(visitId))).getSingle();
    });
  }

  Future<ReproductiveVisitData> signVisit({
    required String visitId,
    required String signerId,
  }) async {
    return transaction(() async {
      final existing = await (select(reproductiveVisitsTable)..where((v) => v.id.equals(visitId))).getSingle();
      if (existing.isSigned) return existing;

      final now = DateTime.now().toUtc();
      await (update(reproductiveVisitsTable)..where((v) => v.id.equals(visitId))).write(
        ReproductiveVisitsTableCompanion(
          isSigned: const Value(true),
          signedAt: Value(now),
          signedBy: Value(signerId),
          updatedAt: Value(now),
          syncStatus: const Value('pending_update'),
        ),
      );

      await _enqueueMutation(
        tenantId: existing.tenantId,
        entityType: 'reproductive_visit',
        entityId: visitId,
        action: 'sign',
        payload: {
          'id': visitId,
          'is_signed': true,
          'updated_at': now.toIso8601String(),
        },
        createdAt: now,
      );

      return (select(reproductiveVisitsTable)..where((v) => v.id.equals(visitId))).getSingle();
    });
  }

  Future<void> deleteVisit(String visitId) async {
    await transaction(() async {
      final existing = await (select(reproductiveVisitsTable)..where((v) => v.id.equals(visitId))).getSingle();
      if (existing.isSigned) {
        throw StateError('Reproductive visit is signed and locked.');
      }

      final now = DateTime.now().toUtc();
      await (update(reproductiveVisitsTable)..where((v) => v.id.equals(visitId))).write(
        ReproductiveVisitsTableCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending_delete'),
        ),
      );

      await _recalculateCaseRollup(existing.reproductiveCaseId);

      await _enqueueMutation(
        tenantId: existing.tenantId,
        entityType: 'reproductive_visit',
        entityId: visitId,
        action: 'delete',
        payload: {'id': visitId, 'updated_at': now.toIso8601String()},
        createdAt: now,
      );
    });
  }

  Future<ReproductiveDoseData> recordDose({
    required String tenantId,
    required String reproductiveCaseId,
    required String reproductiveVisitId,
    required String patientId,
    String? productId,
    required String medicineName,
    required String doseQuantity,
    required String unit,
    String? route,
    String? clinicalNotes,
    String? veterinarianId,
    String? veterinarianName,
  }) async {
    return transaction(() async {
      final visit = await (select(reproductiveVisitsTable)..where((v) => v.id.equals(reproductiveVisitId))).getSingle();
      if (visit.isSigned) {
        throw StateError('Reproductive visit is signed and locked.');
      }

      final now = DateTime.now().toUtc();
      final id = _uuid.v7();

      final saved = await into(reproductiveDosesTable).insertReturning(
        ReproductiveDosesTableCompanion(
          id: Value(id),
          tenantId: Value(tenantId),
          reproductiveCaseId: Value(reproductiveCaseId),
          reproductiveVisitId: Value(reproductiveVisitId),
          patientId: Value(patientId),
          productId: Value(productId),
          medicineName: Value(medicineName),
          doseQuantity: Value(doseQuantity),
          unit: Value(unit),
          route: Value(route),
          clinicalNotes: Value(clinicalNotes),
          veterinarianId: Value(veterinarianId),
          veterinarianName: Value(veterinarianName),
          administeredAt: Value(now),
          createdAt: Value(now),
          syncStatus: const Value('pending_create'),
        ),
      );

      await _enqueueMutation(
        tenantId: tenantId,
        entityType: 'dose_administration',
        entityId: id,
        action: 'create',
        payload: {
          'id': id,
          'reproductive_case_id': reproductiveCaseId,
          'reproductive_visit_id': reproductiveVisitId,
          'patient_id': patientId,
          'product_id': productId,
          'dose_amount_base_units': doseQuantity,
          'route_administered': route,
          'clinical_notes': clinicalNotes,
          'administered_by_user_id': veterinarianId,
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
        },
        createdAt: now,
      );

      return saved;
    });
  }

  Future<void> _recalculateCaseRollup(String caseId) async {
    final latestList = await (select(reproductiveVisitsTable)
          ..where((v) => v.reproductiveCaseId.equals(caseId) & v.deletedAt.isNull())
          ..orderBy([
            (v) => OrderingTerm.desc(v.visitDate),
            (v) => OrderingTerm.desc(v.visitNumber),
          ])
          ..limit(1))
        .get();

    final latest = latestList.isNotEmpty ? latestList.first : null;
    final parentCase = await (select(reproductiveCasesTable)..where((c) => c.id.equals(caseId))).getSingleOrNull();
    if (parentCase == null) return;

    String nextStatus = parentCase.status;
    if (latest?.pregnancyCheck == 'pregnant' &&
        (parentCase.status == 'monitoring' || parentCase.status == 'inseminated')) {
      nextStatus = 'pregnant';
    }

    await (update(reproductiveCasesTable)..where((c) => c.id.equals(caseId))).write(
      ReproductiveCasesTableCompanion(
        latestPregnancyStatus: Value(latest?.pregnancyCheck),
        nextVisitDate: Value(latest?.nextVisitDate),
        status: Value(nextStatus),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> _enqueueMutation({
    required String tenantId,
    required String entityType,
    required String entityId,
    required String action,
    required Map<String, dynamic> payload,
    required DateTime createdAt,
  }) async {
    final mutationId = _uuid.v7();
    await into(syncQueueTable).insert(
      SyncQueueTableCompanion(
        id: Value(mutationId),
        tenantId: Value(tenantId),
        entityType: Value(entityType),
        entityId: Value(entityId),
        action: Value(action),
        payload: Value(jsonEncode(payload)),
        clientTimestamp: Value(createdAt),
        idempotencyKey: Value(mutationId),
        status: const Value('pending'),
        attempts: const Value(0),
        createdAt: Value(createdAt),
      ),
    );
  }
}
