import 'dart:collection';
import 'dart:convert';
import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../core/validation/dose_validators.dart';
import '../database/app_database.dart';

/// Status of a server acknowledgment for an outbound push mutation.
enum PushAckStatus {
  /// The mutation was cleanly applied on the backend.
  applied,

  /// The physical container was already depleted on the server; the backend
  /// automatically attributed the deduction to the next available container (FEFO spillover).
  reconciledWithSpillover,

  /// Total physical inventory was depleted; the server committed the audit record
  /// without rolling back and raised a high-priority discrepancy alert for the clinic owner.
  discrepancyLogged,

  /// Request rejected due to authorization or validation failure.
  rejected,

  /// Mutation ignored by server (e.g. older than server record under LWW).
  ignored,

  /// Server-side execution failed (transient or schema error; eligible for retry).
  failed,
}

/// Server acknowledgment response payload for a single queued mutation.
class PushAckResult {
  final String mutationId;
  final String entityType;
  final String entityId;
  final PushAckStatus status;
  final String? newContainerId;
  final bool alertRaised;
  final String? message;

  const PushAckResult({
    required this.mutationId,
    required this.entityType,
    required this.entityId,
    required this.status,
    this.newContainerId,
    this.alertRaised = false,
    this.message,
  });

  factory PushAckResult.fromJson(Map<String, dynamic> json) {
    final statusStr = json['status']?.toString();
    PushAckStatus status;
    switch (statusStr) {
      case 'reconciled_with_spillover':
        status = PushAckStatus.reconciledWithSpillover;
        break;
      case 'discrepancy_logged':
        status = PushAckStatus.discrepancyLogged;
        break;
      case 'rejected':
        status = PushAckStatus.rejected;
        break;
      case 'ignored':
        status = PushAckStatus.ignored;
        break;
      case 'failed':
        status = PushAckStatus.failed;
        break;
      case 'applied':
      default:
        status = PushAckStatus.applied;
        break;
    }

    return PushAckResult(
      mutationId: json['mutation_id']?.toString() ?? json['id']?.toString() ?? '',
      entityType: json['entity_type']?.toString() ?? '',
      entityId: json['entity_id']?.toString() ?? '',
      status: status,
      newContainerId: json['new_container_id']?.toString(),
      alertRaised: json['alert_raised'] == true,
      message: json['message']?.toString(),
    );
  }
}

/// Record of a rejected or quarantined sync delta with raw payload snapshot and retry status.
class SyncRejection {
  final String entityType;
  final String? entityId;
  final String reason;
  final String tenantId;
  final DateTime timestamp;
  final String? payload;
  final bool isRetryable;

  const SyncRejection({
    required this.entityType,
    required this.entityId,
    required this.reason,
    required this.tenantId,
    required this.timestamp,
    this.payload,
    this.isRetryable = false,
  });
}

/// Outcome status of an attempt to ingest a dose delta into relational storage.
enum IngestStatus {
  success,
  retryable,
  terminal,
}

/// Detailed result of dose delta ingestion with failure classification.
class IngestOutcome {
  final IngestStatus status;
  final String? failureReason;

  const IngestOutcome.success()
      : status = IngestStatus.success,
        failureReason = null;

  const IngestOutcome.retryable(this.failureReason)
      : status = IngestStatus.retryable;

  const IngestOutcome.terminal(this.failureReason)
      : status = IngestStatus.terminal;

  bool get isSuccess => status == IngestStatus.success;
}

/// Force-Reconcile & Immutable Append-Only Conflict Resolver.
///
/// Ambulatory veterinarians work in rural environments where offline collisions occur.
/// Core Invariants:
/// 1. Never Drop Clinical Records: Physical doses administered and signed vitals occurred.
///    They must NEVER be rolled back or discarded due to server version conflicts.
/// 2. Automatic FEFO Spillover: Reattributes depleted vial deductions to next available container.
/// 3. Discrepancy Flagging: Logs stock discrepancy alerts while preserving full ledger audit trails.
/// 4. Append-Only SOAP Notes: Medical progress notes and addenda are strictly additive.
class ConflictResolver {
  static const _uuid = Uuid();
  final AppDatabase db;
  final DateTime Function() _clock;

  /// In-memory audit trail of rejected or quarantined sync mutations (FIFO capped to 500 to prevent leaks).
  final ListQueue<SyncRejection> _recentRejections = ListQueue();

  /// Immutable snapshot of recent sync rejections.
  List<SyncRejection> get recentRejections => List.unmodifiable(_recentRejections);

  ConflictResolver({
    required this.db,
    DateTime Function()? clock,
  }) : _clock = clock ?? (() => DateTime.now().toUtc());

  /// Clears an entity from sync_quarantine upon successful ingestion (B1).
  /// Blocker 1: Preserves security rejections (cross_tenant_collision, immutable_record) so forensic evidence is not erased by subsequent echos.
  Future<void> _clearQuarantine(String tenantId, String entityType, String entityId) async {
    await (db.delete(db.syncQuarantineTable)
          ..where((q) =>
              q.tenantId.equals(tenantId) &
              q.entityType.equals(entityType) &
              q.entityId.equals(entityId) &
              (q.reason.isNull() |
                  q.reason.isNotIn(const ['cross_tenant_collision', 'immutable_record']))))
        .go();
  }

  /// Records rejected or quarantined delta into transaction buffer and persists to sync_quarantine.
  /// Fails closed: does not swallow SQLite persistence errors so the transaction aborts rather than losing records.
  /// M1: Keeps terminal state, reason, and original payload sticky for identity/security rejections (cross_tenant_collision, immutable_record).
  /// M3: Encodes DateTime timestamps using Drift's type-mapped Variable<DateTime>(ts) to maintain integer epoch compatibility.
  Future<void> _recordReject({
    required String tenantId,
    required String entityType,
    required String? id,
    required String reason,
    required bool isRetryable,
    required List<SyncRejection> buffer,
    Map<String, dynamic>? payload,
  }) async {
    String? snap;
    try {
      snap = payload != null ? jsonEncode(payload) : null;
    } catch (_) {
      snap = '<unencodable>';
    }

    final ts = _clock();
    buffer.add(SyncRejection(
      entityType: entityType,
      entityId: id,
      reason: reason,
      tenantId: tenantId,
      timestamp: ts,
      payload: snap,
      isRetryable: isRetryable,
    ));

    final entityId = (id != null && id.trim().isNotEmpty) ? id.trim() : 'unidentified_${_uuid.v7()}';

    await db.customInsert(
      '''
      INSERT INTO sync_quarantine (id, tenant_id, entity_type, entity_id, reason, is_retryable, payload, attempts, first_seen_at, last_seen_at, created_at)
      VALUES (?, ?, ?, ?, ?, ?, ?, 1, ?, ?, ?)
      ON CONFLICT(tenant_id, entity_type, entity_id) DO UPDATE SET
        reason = CASE
          WHEN sync_quarantine.reason IN ('cross_tenant_collision', 'immutable_record')
            THEN sync_quarantine.reason
          ELSE excluded.reason END,
        payload = CASE
          WHEN sync_quarantine.reason IN ('cross_tenant_collision', 'immutable_record')
            THEN sync_quarantine.payload
          ELSE excluded.payload END,
        is_retryable = CASE
          WHEN sync_quarantine.reason IN ('cross_tenant_collision', 'immutable_record')
            THEN MIN(sync_quarantine.is_retryable, excluded.is_retryable)
          ELSE excluded.is_retryable END,
        attempts = sync_quarantine.attempts + 1,
        last_seen_at = excluded.last_seen_at;
      ''',
      variables: [
        Variable<String>(_uuid.v7()),
        Variable<String>(tenantId),
        Variable<String>(entityType),
        Variable<String>(entityId),
        Variable<String>(reason),
        Variable<bool>(isRetryable),
        Variable<String>(snap),
        Variable<DateTime>(ts),
        Variable<DateTime>(ts),
        Variable<DateTime>(ts),
      ],
    );
  }

  /// Second-level precision timestamp comparison for Drift/SQLite UTC dates
  static bool _sameInstant(DateTime a, DateTime b) =>
      a.toUtc().millisecondsSinceEpoch ~/ 1000 == b.toUtc().millisecondsSinceEpoch ~/ 1000;

  /// String trimming and normalization helper to guard against whitespace divergence (M2)
  static String _n(String? s) => (s ?? '').trim();

  /// Processes server acknowledgment for an outbound mutation.
  Future<void> resolvePushAck(PushAckResult ack) async {
    final now = _clock();

    switch (ack.status) {
      case PushAckStatus.applied:
        await _markEntitySynced(ack.entityType, ack.entityId, now);
        break;

      case PushAckStatus.reconciledWithSpillover:
        // Force-Reconcile: Reattribute container reference in the immutable ledger
        if (ack.entityType == 'inventory_movement_ledger' || ack.entityType == 'dose') {
          await (db.update(db.inventoryMovementLedgerTable)
                ..where((l) => l.id.equals(ack.entityId)))
              .write(
            InventoryMovementLedgerTableCompanion(
              containerId: ack.newContainerId != null ? Value(ack.newContainerId) : const Value.absent(),
              notes: Value(
                ack.newContainerId != null
                    ? 'Reconciled with FEFO spillover to container: ${ack.newContainerId}'
                    : 'Reconciled with FEFO spillover',
              ),
              syncStatus: const Value('synced'),
              lastSyncedAt: Value(now),
            ),
          );
        } else {
          await _markEntitySynced(ack.entityType, ack.entityId, now);
        }
        break;

      case PushAckStatus.discrepancyLogged:
        // Force-Reconcile: Commit dose record and flag discrepancy alert
        if (ack.entityType == 'inventory_movement_ledger' || ack.entityType == 'dose') {
          await (db.update(db.inventoryMovementLedgerTable)
                ..where((l) => l.id.equals(ack.entityId)))
              .write(
            InventoryMovementLedgerTableCompanion(
              notes: const Value(
                'ALERT: Stock discrepancy flagged by server — physical offline dose committed',
              ),
              syncStatus: const Value('synced'),
              lastSyncedAt: Value(now),
            ),
          );
        } else {
          await _markEntitySynced(ack.entityType, ack.entityId, now);
        }
        break;

      case PushAckStatus.rejected:
        // Mutation rejected by server (e.g. visit locked/signed, or validation failed).
        if (ack.entityType == 'visit' || ack.entityType == 'visits') {
          await (db.update(db.visitsTable)..where((v) => v.id.equals(ack.entityId))).write(
            const VisitsTableCompanion(syncStatus: Value('failed')),
          );
        } else if (ack.entityType == 'clinical_progress_note' || ack.entityType == 'progress_note') {
          await (db.update(db.clinicalProgressNotesTable)..where((n) => n.id.equals(ack.entityId))).write(
            const ClinicalProgressNotesTableCompanion(syncStatus: Value('failed')),
          );
        } else if (ack.entityType == 'reproductive_case' || ack.entityType == 'reproductive_cases') {
          await (db.update(db.reproductiveCasesTable)..where((c) => c.id.equals(ack.entityId))).write(
            const ReproductiveCasesTableCompanion(syncStatus: Value('failed')),
          );
        } else if (ack.entityType == 'reproductive_visit' || ack.entityType == 'reproductive_visits') {
          await (db.update(db.reproductiveVisitsTable)..where((v) => v.id.equals(ack.entityId))).write(
            const ReproductiveVisitsTableCompanion(syncStatus: Value('failed')),
          );
        } else if (ack.entityType == 'dose_administration' || ack.entityType == 'dose') {
          await (db.update(db.reproductiveDosesTable)..where((d) => d.id.equals(ack.entityId))).write(
            const ReproductiveDosesTableCompanion(syncStatus: Value('failed')),
          );
        } else if (ack.entityType == 'medication_order' || ack.entityType == 'medication_orders') {
          await (db.update(db.medicationOrdersTable)..where((o) => o.id.equals(ack.entityId))).write(
            const MedicationOrdersTableCompanion(syncStatus: Value('failed')),
          );
        } else if (ack.entityType == 'scheduled_dose' || ack.entityType == 'scheduled_doses') {
          await (db.update(db.scheduledDosesTable)..where((d) => d.id.equals(ack.entityId))).write(
            const ScheduledDosesTableCompanion(syncStatus: Value('failed')),
          );
        } else if (ack.entityType == 'clinic_service' || ack.entityType == 'clinic_services') {
          await (db.update(db.clinicServicesTable)..where((s) => s.id.equals(ack.entityId))).write(
            const ClinicServicesTableCompanion(syncStatus: Value('failed')),
          );
        } else if (ack.entityType == 'care_task' ||
            ack.entityType == 'clinical_care_task' ||
            ack.entityType == 'clinical_care_tasks') {
          await (db.update(db.clinicalCareTasksTable)..where((t) => t.id.equals(ack.entityId))).write(
            const ClinicalCareTasksTableCompanion(syncStatus: Value('failed')),
          );
        }
        break;

      case PushAckStatus.ignored:
        // Server record is newer under LWW; mark synced so next pull reconciles cleanly.
        await _markEntitySynced(ack.entityType, ack.entityId, now);
        break;

      case PushAckStatus.failed:
        // Transient/server error; leave entity pending for retry.
        break;
    }
  }

  /// Marks a specific entity as synced in local SQLite tables.
  Future<void> _markEntitySynced(String entityType, String entityId, DateTime now) async {
    switch (entityType) {
      case 'client':
        await (db.update(db.clientsTable)..where((c) => c.id.equals(entityId))).write(
          ClientsTableCompanion(syncStatus: const Value('synced'), lastSyncedAt: Value(now)),
        );
        break;

      case 'patient':
        await (db.update(db.patientsTable)..where((p) => p.id.equals(entityId))).write(
          PatientsTableCompanion(syncStatus: const Value('synced'), lastSyncedAt: Value(now)),
        );
        break;

      case 'clinical_case':
      case 'case':
        await (db.update(db.clinicalCasesTable)..where((c) => c.id.equals(entityId))).write(
          ClinicalCasesTableCompanion(syncStatus: const Value('synced'), lastSyncedAt: Value(now)),
        );
        break;

      case 'visit':
      case 'visits':
        await (db.update(db.visitsTable)..where((v) => v.id.equals(entityId))).write(
          const VisitsTableCompanion(syncStatus: Value('synced')),
        );
        break;

      case 'species':
        await (db.update(db.speciesTable)..where((s) => s.id.equals(entityId))).write(
          SpeciesTableCompanion(syncStatus: const Value('synced'), lastSyncedAt: Value(now)),
        );
        break;

      case 'clinical_progress_note':
      case 'progress_note':
        await (db.update(db.clinicalProgressNotesTable)..where((n) => n.id.equals(entityId))).write(
          const ClinicalProgressNotesTableCompanion(syncStatus: Value('synced')),
        );
        break;

      case 'diagnosis':
        await (db.update(db.diagnosesTable)..where((d) => d.id.equals(entityId))).write(
          const DiagnosesTableCompanion(syncStatus: Value('synced')),
        );
        break;

      case 'inventory_movement_ledger':
      case 'dose':
      case 'dose_administration':
      case 'dose_administrations':
        await (db.update(db.inventoryMovementLedgerTable)..where((l) => l.id.equals(entityId))).write(
          InventoryMovementLedgerTableCompanion(syncStatus: const Value('synced'), lastSyncedAt: Value(now)),
        );
        await (db.update(db.reproductiveDosesTable)..where((d) => d.id.equals(entityId))).write(
          const ReproductiveDosesTableCompanion(syncStatus: Value('synced')),
        );
        break;

      case 'reproductive_case':
      case 'reproductive_cases':
        await (db.update(db.reproductiveCasesTable)..where((c) => c.id.equals(entityId))).write(
          ReproductiveCasesTableCompanion(syncStatus: const Value('synced'), lastSyncedAt: Value(now)),
        );
        break;

      case 'reproductive_visit':
      case 'reproductive_visits':
        await (db.update(db.reproductiveVisitsTable)..where((v) => v.id.equals(entityId))).write(
          const ReproductiveVisitsTableCompanion(syncStatus: Value('synced')),
        );
        break;

      case 'medication_order':
      case 'medication_orders':
        await (db.update(db.medicationOrdersTable)..where((o) => o.id.equals(entityId))).write(
          const MedicationOrdersTableCompanion(syncStatus: Value('synced')),
        );
        await (db.update(db.scheduledDosesTable)..where((d) => d.medicationOrderId.equals(entityId))).write(
          const ScheduledDosesTableCompanion(syncStatus: Value('synced')),
        );
        break;

      case 'scheduled_dose':
      case 'scheduled_doses':
        await (db.update(db.scheduledDosesTable)..where((d) => d.id.equals(entityId))).write(
          const ScheduledDosesTableCompanion(syncStatus: Value('synced')),
        );
        break;

      case 'clinic_service':
      case 'clinic_services':
        await (db.update(db.clinicServicesTable)..where((s) => s.id.equals(entityId))).write(
          const ClinicServicesTableCompanion(syncStatus: Value('synced')),
        );
        break;

      case 'care_task':
      case 'clinical_care_task':
      case 'clinical_care_tasks':
        final taskRow = await (db.select(db.clinicalCareTasksTable)
              ..where((t) => t.id.equals(entityId)))
            .getSingleOrNull();
        await (db.update(db.clinicalCareTasksTable)..where((t) => t.id.equals(entityId))).write(
          const ClinicalCareTasksTableCompanion(syncStatus: Value('synced')),
        );
        if (taskRow?.recurrenceGroupId != null && taskRow!.recurrenceGroupId!.isNotEmpty) {
          await (db.update(db.clinicalCareTasksTable)
                ..where((t) => t.recurrenceGroupId.equals(taskRow.recurrenceGroupId!)))
              .write(const ClinicalCareTasksTableCompanion(syncStatus: Value('synced')));
        }
        break;
    }
  }

  /// Safely ingests inbound server deltas into Drift relational tables.
  /// Enforces Append-Only invariant for SOAP progress notes and addenda.
  Future<void> applyServerDeltas({
    required String tenantId,
    required Map<String, dynamic> deltas,
  }) async {
    final now = _clock();
    final pendingRejections = <SyncRejection>[];

    await db.transaction(() async {
      // 1. Clients
      if (deltas['clients'] is List) {
        for (final item in deltas['clients'] as List) {
          if (item is Map<String, dynamic>) {
            await db.into(db.clientsTable).insertOnConflictUpdate(
                  ClientsTableCompanion(
                    id: Value(item['id'] as String),
                    tenantId: Value(tenantId),
                    name: Value(item['name']?.toString() ?? 'Client'),
                    phonePrimary: Value(item['phone_primary']?.toString() ?? '000-000-0000'),
                    phoneSecondary: Value(item['phone_secondary']?.toString()),
                    clientType: Value(item['client_type']?.toString() ?? 'individual'),
                    contactPerson: Value(item['contact_person']?.toString()),
                    physicalAddress: Value(item['physical_address']?.toString()),
                    notes: Value(item['notes']?.toString()),
                    createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
                    updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
                    deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
                    syncStatus: const Value('synced'),
                    lastSyncedAt: Value(now),
                  ),
                );
          }
        }
      }

      // 2. Patients
      if (deltas['patients'] is List) {
        for (final item in deltas['patients'] as List) {
          if (item is Map<String, dynamic>) {
            final clientId = item['client_id']?.toString() ?? '';
            if (clientId.isEmpty) continue;

            final clientExists = await (db.select(db.clientsTable)..where((c) => c.id.equals(clientId))).getSingleOrNull();
            if (clientExists == null) {
              await db.into(db.clientsTable).insert(
                ClientsTableCompanion(
                  id: Value(clientId),
                  tenantId: Value(tenantId),
                  name: const Value('Unknown Client'),
                  phonePrimary: const Value('000-000-0000'),
                  clientType: const Value('individual'),
                  createdAt: Value(now),
                  updatedAt: Value(now),
                  syncStatus: const Value('synced'),
                  lastSyncedAt: Value(now),
                ),
                mode: InsertMode.insertOrIgnore,
              );
            }

            final weightRaw = item['current_weight_kg'];
            double? parsedWeight;
            if (weightRaw is num) {
              parsedWeight = weightRaw.toDouble();
            } else if (weightRaw is String) {
              parsedWeight = double.tryParse(weightRaw);
            }

            final ageRaw = item['age'];
            int? parsedAge;
            if (ageRaw is int) {
              parsedAge = ageRaw;
            } else if (ageRaw is num) {
              parsedAge = ageRaw.toInt();
            } else if (ageRaw is String) {
              parsedAge = int.tryParse(ageRaw);
            }

            await db.into(db.patientsTable).insertOnConflictUpdate(
                  PatientsTableCompanion(
                    id: Value(item['id'] as String),
                    tenantId: Value(tenantId),
                    clientId: Value(clientId),
                    nameOrTag: Value(item['name_or_tag']?.toString() ?? 'Unknown'),
                    species: Value(item['species']?.toString() ?? 'Canine'),
                    breed: Value(item['breed']?.toString()),
                    gender: Value(item['gender']?.toString() ?? 'unknown'),
                    age: Value(parsedAge),
                    dateOfBirth: Value(DateTime.tryParse(item['date_of_birth']?.toString() ?? '')),
                    isApproximateAge: Value(item['is_approximate_age'] == 1 || item['is_approximate_age'] == true),
                    microchipNumber: Value(item['microchip_number']?.toString()),
                    earTagId: Value(item['ear_tag_id']?.toString()),
                    coatColorMarkings: Value(item['coat_color_markings']?.toString()),
                    currentWeightKg: Value(parsedWeight),
                    weightRecordedAt: Value(DateTime.tryParse(item['weight_recorded_at']?.toString() ?? '')),
                    history: Value(item['history']?.toString()),
                    notes: Value(item['notes']?.toString()),
                    allergies: Value(item['allergies'] != null ? jsonEncode(item['allergies']) : null),
                    status: Value(item['status']?.toString() ?? 'active'),
                    deceasedAt: Value(DateTime.tryParse(item['deceased_at']?.toString() ?? '')),
                    createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
                    updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
                    deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
                    syncStatus: const Value('synced'),
                    lastSyncedAt: Value(now),
                  ),
                );
          }
        }
      }

      // 3. Clinical Cases
      if (deltas['cases'] is List) {
        for (final item in deltas['cases'] as List) {
          if (item is Map<String, dynamic>) {
            final patientId = item['patient_id']?.toString() ?? '';
            if (patientId.isEmpty) continue;

            final patientExists = await (db.select(db.patientsTable)..where((p) => p.id.equals(patientId))).getSingleOrNull();
            if (patientExists == null) {
              const fallbackClientId = '00000000-0000-0000-0000-000000000000';
              await db.into(db.clientsTable).insert(
                ClientsTableCompanion(
                  id: const Value(fallbackClientId),
                  tenantId: Value(tenantId),
                  name: const Value('Unknown Client'),
                  phonePrimary: const Value('000-000-0000'),
                  clientType: const Value('individual'),
                  createdAt: Value(now),
                  updatedAt: Value(now),
                  syncStatus: const Value('synced'),
                  lastSyncedAt: Value(now),
                ),
                mode: InsertMode.insertOrIgnore,
              );
              await db.into(db.patientsTable).insert(
                PatientsTableCompanion(
                  id: Value(patientId),
                  tenantId: Value(tenantId),
                  clientId: const Value(fallbackClientId),
                  nameOrTag: const Value('Unknown Patient'),
                  species: const Value('Canine'),
                  createdAt: Value(now),
                  updatedAt: Value(now),
                  syncStatus: const Value('synced'),
                  lastSyncedAt: Value(now),
                ),
                mode: InsertMode.insertOrIgnore,
              );
            }

            await db.into(db.clinicalCasesTable).insertOnConflictUpdate(
                  ClinicalCasesTableCompanion(
                    id: Value(item['id'] as String),
                    tenantId: Value(tenantId),
                    caseNumber: Value(item['case_number']?.toString() ?? 'CAS-UNKNOWN'),
                    patientId: Value(patientId),
                    primaryVeterinarianId: Value(item['primary_veterinarian_id']?.toString() ?? ''),
                    primaryVeterinarianName: Value(item['primary_veterinarian_name']?.toString()),
                    assignedVeterinarianIds: Value(
                      item['assigned_veterinarian_ids'] is List
                          ? jsonEncode(item['assigned_veterinarian_ids'])
                          : '[]',
                    ),
                    caseType: Value(item['case_type']?.toString() ?? 'outpatient'),
                    chiefComplaint: Value(item['chief_complaint']?.toString() ?? 'General Consultation'),
                    provisionalDiagnosis: Value(item['provisional_diagnosis']?.toString()),
                    finalDiagnosis: Value(item['final_diagnosis']?.toString()),
                    notes: Value(item['notes']?.toString()),
                    priority: Value(
                      (item['priority']?.toString() ?? 'routine').toLowerCase() == 'emergency_critical'
                          ? 'critical'
                          : (item['priority']?.toString() ?? 'routine'),
                    ),
                    status: Value(item['status']?.toString() ?? 'open'),
                    admittedAt: Value(DateTime.tryParse(item['admitted_at']?.toString() ?? '') ?? now),
                    dischargedAt: Value(DateTime.tryParse(item['discharged_at']?.toString() ?? '')),
                    createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
                    updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
                    deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
                    syncStatus: const Value('synced'),
                    lastSyncedAt: Value(now),
                  ),
                );
          }
        }
      }

      // 4. Clinical Visits
      if (deltas['visits'] is List) {
        for (final item in deltas['visits'] as List) {
          if (item is Map<String, dynamic>) {
            final visitId = item['id']?.toString() ?? '';
            final caseId = item['case_id']?.toString() ?? '';
            if (visitId.isEmpty || caseId.isEmpty) continue;

            final caseExists = await (db.select(db.clinicalCasesTable)..where((c) => c.id.equals(caseId))).getSingleOrNull();
            if (caseExists == null) continue;

            await db.into(db.visitsTable).insertOnConflictUpdate(
                  VisitsTableCompanion(
                    id: Value(visitId),
                    tenantId: Value(tenantId),
                    caseId: Value(caseId),
                    patientId: Value(caseExists.patientId),
                    veterinarianId: Value(caseExists.primaryVeterinarianId),
                    veterinarianName: Value(caseExists.primaryVeterinarianName ?? 'Attending Clinician'),
                    title: Value(item['title']?.toString() ?? 'Visit'),
                    visitType: Value(item['visit_type']?.toString() ?? 'consultation'),
                    status: Value(item['status']?.toString() ?? 'open'),
                    isSigned: Value(item['is_signed'] == 1 || item['is_signed'] == true),
                    signedAt: Value(DateTime.tryParse(item['signed_at']?.toString() ?? '')),
                    signedBy: Value(item['signed_by']?.toString()),
                    visitDate: Value(DateTime.tryParse(item['visit_date']?.toString() ?? '') ?? now),
                    createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
                    updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
                    deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
                    syncStatus: const Value('synced'),
                  ),
                );
          }
        }
      }

      // 5. Clinical Progress Notes (Append-Only: never overwrite signed clinical notes)
      if (deltas['progress_notes'] is List) {
        for (final item in deltas['progress_notes'] as List) {
          if (item is Map<String, dynamic>) {
            final noteId = item['id']?.toString();
            if (noteId == null || noteId.isEmpty) continue;

            final caseId = (item['case_id'] ?? item['clinical_case_id'])?.toString() ?? '';
            if (caseId.isEmpty) continue;

            final caseRow = await (db.select(db.clinicalCasesTable)..where((c) => c.id.equals(caseId))).getSingleOrNull();
            if (caseRow == null) continue;

            final existing = await (db.select(db.clinicalProgressNotesTable)
                  ..where((n) => n.id.equals(noteId)))
                .getSingleOrNull();

            if (existing == null) {
              final patientId = item['patient_id']?.toString() ?? caseRow.patientId;
              final vetId = (item['veterinarian_id'] ?? item['vet_id'])?.toString() ?? caseRow.primaryVeterinarianId;
              final vetName = item['veterinarian_name']?.toString() ?? 'Attending Clinician';
              final noteType = item['note_type']?.toString() ?? 'soap';

              final subjective = item['subjective']?.toString() ?? item['subjective_notes']?.toString();
              final objective = item['objective']?.toString() ?? item['objective_notes']?.toString();
              final assessment = item['assessment']?.toString() ?? item['assessment_notes']?.toString();
              final plan = item['plan']?.toString() ?? item['plan_notes']?.toString();

              double? tempC;
              final tempRaw = item['temperature_c'] ?? item['temperature_celsius'];
              if (tempRaw is num) {
                tempC = tempRaw.toDouble();
              } else if (tempRaw is String) {
                tempC = double.tryParse(tempRaw);
              }

              int? hr;
              final hrRaw = item['heart_rate_bpm'];
              if (hrRaw is int) {
                hr = hrRaw;
              } else if (hrRaw is num) {
                hr = hrRaw.toInt();
              } else if (hrRaw is String) {
                hr = int.tryParse(hrRaw);
              }

              int? rr;
              final rrRaw = item['respiratory_rate'] ?? item['respiratory_rate_bpm'];
              if (rrRaw is int) {
                rr = rrRaw;
              } else if (rrRaw is num) {
                rr = rrRaw.toInt();
              } else if (rrRaw is String) {
                rr = int.tryParse(rrRaw);
              }

              double? crtSec;
              final crtRaw = item['crt_seconds'];
              if (crtRaw is num) {
                crtSec = crtRaw.toDouble();
              } else if (crtRaw is String) {
                crtSec = double.tryParse(crtRaw);
              }

              int? bcs;
              final bcsRaw = item['body_condition_score'];
              if (bcsRaw is int) {
                bcs = bcsRaw;
              } else if (bcsRaw is num) {
                bcs = bcsRaw.toInt();
              } else if (bcsRaw is String) {
                bcs = int.tryParse(bcsRaw);
              }

              int? pain;
              final painRaw = item['pain_score'];
              if (painRaw is int) {
                pain = painRaw;
              } else if (painRaw is num) {
                pain = painRaw.toInt();
              } else if (painRaw is String) {
                pain = int.tryParse(painRaw);
              }

              String? examFindingsJson;
              final examRaw = item['exam_findings'];
              if (examRaw is Map || examRaw is List) {
                examFindingsJson = jsonEncode(examRaw);
              } else if (examRaw is String && examRaw.isNotEmpty) {
                examFindingsJson = examRaw;
              }

              await db.into(db.clinicalProgressNotesTable).insert(
                    ClinicalProgressNotesTableCompanion(
                      id: Value(noteId),
                      caseId: Value(caseId),
                      visitId: Value(item['visit_id']?.toString()),
                      patientId: Value(patientId),
                      veterinarianId: Value(vetId),
                      veterinarianName: Value(vetName),
                      noteType: Value(noteType),
                      subjective: Value(subjective),
                      objective: Value(objective),
                      assessment: Value(assessment),
                      plan: Value(plan),
                      temperatureCelsius: Value(tempC),
                      heartRateBpm: Value(hr),
                      respiratoryRateBpm: Value(rr),
                      bodyConditionScore: Value(bcs),
                      painScore: Value(pain),
                      mucousMembrane: Value(item['mucous_membrane']?.toString()),
                      crtSeconds: Value(crtSec),
                      generalAttitude: Value(item['general_attitude']?.toString()),
                      appetite: Value(item['appetite']?.toString()),
                      examFindings: Value(examFindingsJson),
                      recordedAt: Value(DateTime.tryParse(item['recorded_at']?.toString() ?? '') ?? DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
                      createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
                      updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
                      syncStatus: const Value('synced'),
                    ),
                  );
            }
          }
        }
      }

      // 5. Inventory Products
      if (deltas['inventory_products'] is List) {
        for (final item in deltas['inventory_products'] as List) {
          if (item is Map<String, dynamic>) {
            final productId = item['id']?.toString() ?? '';
            if (productId.isEmpty) continue;

            await db.into(db.inventoryProductsTable).insertOnConflictUpdate(
                  InventoryProductsTableCompanion(
                    id: Value(productId),
                    tenantId: Value(tenantId),
                    sku: Value(item['sku']?.toString() ?? 'SKU-UNKNOWN'),
                    name: Value(item['name']?.toString() ?? 'Product'),
                    description: Value(item['description']?.toString() ?? item['package_description']?.toString()),
                    baseUnit: Value(item['base_unit']?.toString() ?? 'ml'),
                    isControlled: Value(item['is_controlled'] == 1 || item['is_controlled'] == true),
                    controlledSchedule: Value(item['controlled_schedule']?.toString()),
                    currentStockQty: Value(Decimal.tryParse(item['current_stock_qty']?.toString() ?? '0') ?? Decimal.zero),
                    minThreshold: Value(Decimal.tryParse((item['min_threshold'] ?? item['reorder_threshold'])?.toString() ?? '0') ?? Decimal.zero),
                    createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
                    updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
                    deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
                    syncStatus: const Value('synced'),
                    lastSyncedAt: Value(now),
                  ),
                );
          }
        }
      }

      // 6. Inventory Batches
      if (deltas['inventory_batches'] is List) {
        for (final item in deltas['inventory_batches'] as List) {
          if (item is Map<String, dynamic>) {
            final batchId = item['id']?.toString() ?? '';
            final productId = item['product_id']?.toString() ?? '';
            if (batchId.isEmpty || productId.isEmpty) continue;

            final productExists = await (db.select(db.inventoryProductsTable)..where((p) => p.id.equals(productId))).getSingleOrNull();
            if (productExists == null) {
              await db.into(db.inventoryProductsTable).insert(
                InventoryProductsTableCompanion(
                  id: Value(productId),
                  tenantId: Value(tenantId),
                  sku: const Value('SKU-AUTO'),
                  name: const Value('Unknown Product'),
                  createdAt: Value(now),
                  updatedAt: Value(now),
                  syncStatus: const Value('synced'),
                  lastSyncedAt: Value(now),
                ),
                mode: InsertMode.insertOrIgnore,
              );
            }

            final lotNumber = (item['lot_number'] ?? item['batch_number'])?.toString() ?? 'BATCH-001';
            final expiresAt = DateTime.tryParse((item['expires_at'] ?? item['expiration_date'])?.toString() ?? '') ?? now.add(const Duration(days: 365));

            await db.into(db.inventoryBatchesTable).insertOnConflictUpdate(
                  InventoryBatchesTableCompanion(
                    id: Value(batchId),
                    tenantId: Value(tenantId),
                    productId: Value(productId),
                    lotNumber: Value(lotNumber),
                    expiresAt: Value(expiresAt),
                    unitCost: Value(Decimal.tryParse((item['unit_cost'] ?? item['cost_per_base_unit'])?.toString() ?? '0') ?? Decimal.zero),
                    initialBaseQty: Value(Decimal.tryParse((item['initial_base_qty'] ?? item['initial_quantity'])?.toString() ?? '0') ?? Decimal.zero),
                    remainingBaseQty: Value(Decimal.tryParse((item['remaining_base_qty'] ?? item['remaining_quantity'])?.toString() ?? '0') ?? Decimal.zero),
                    status: Value(item['status']?.toString() ?? 'active'),
                    createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
                    updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
                    deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
                    syncStatus: const Value('synced'),
                    lastSyncedAt: Value(now),
                  ),
                );
          }
        }
      }

      // 7. Inventory Containers
      if (deltas['inventory_containers'] is List) {
        for (final item in deltas['inventory_containers'] as List) {
          if (item is Map<String, dynamic>) {
            final containerId = item['id']?.toString() ?? '';
            final batchId = item['batch_id']?.toString() ?? '';
            final productId = item['product_id']?.toString() ?? '';
            if (containerId.isEmpty || batchId.isEmpty || productId.isEmpty) continue;

            final productExists = await (db.select(db.inventoryProductsTable)..where((p) => p.id.equals(productId))).getSingleOrNull();
            if (productExists == null) {
              await db.into(db.inventoryProductsTable).insert(
                InventoryProductsTableCompanion(
                  id: Value(productId),
                  tenantId: Value(tenantId),
                  sku: const Value('SKU-AUTO'),
                  name: const Value('Unknown Product'),
                  createdAt: Value(now),
                  updatedAt: Value(now),
                  syncStatus: const Value('synced'),
                  lastSyncedAt: Value(now),
                ),
                mode: InsertMode.insertOrIgnore,
              );
            }

            final batchExists = await (db.select(db.inventoryBatchesTable)..where((b) => b.id.equals(batchId))).getSingleOrNull();
            if (batchExists == null) {
              await db.into(db.inventoryBatchesTable).insert(
                InventoryBatchesTableCompanion(
                  id: Value(batchId),
                  tenantId: Value(tenantId),
                  productId: Value(productId),
                  lotNumber: const Value('BATCH-AUTO'),
                  expiresAt: Value(now.add(const Duration(days: 365))),
                  initialBaseQty: Value(Decimal.zero),
                  remainingBaseQty: Value(Decimal.zero),
                  createdAt: Value(now),
                  updatedAt: Value(now),
                  syncStatus: const Value('synced'),
                  lastSyncedAt: Value(now),
                ),
                mode: InsertMode.insertOrIgnore,
              );
            }

            final barcode = (item['barcode'] ?? item['container_identifier'])?.toString() ?? containerId;

            await db.into(db.inventoryContainersTable).insertOnConflictUpdate(
                  InventoryContainersTableCompanion(
                    id: Value(containerId),
                    tenantId: Value(tenantId),
                    batchId: Value(batchId),
                    productId: Value(productId),
                    barcode: Value(barcode),
                    initialVolume: Value(Decimal.tryParse((item['initial_volume'] ?? item['initial_base_quantity'])?.toString() ?? '0') ?? Decimal.zero),
                    remainingBalance: Value(Decimal.tryParse((item['remaining_balance'] ?? item['current_base_balance'])?.toString() ?? '0') ?? Decimal.zero),
                    status: Value(item['status']?.toString() ?? 'sealed'),
                    openedAt: Value(DateTime.tryParse(item['opened_at']?.toString() ?? '')),
                    openedByUserId: Value(item['opened_by_user_id']?.toString()),
                    createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
                    updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
                    deletedAt: Value(DateTime.tryParse((item['deleted_at'] ?? item['depleted_at'])?.toString() ?? '')),
                    syncStatus: const Value('synced'),
                    lastSyncedAt: Value(now),
                  ),
                );
          }
        }
      }

      // 8. Species
      if (deltas['species'] is List) {
        for (final item in deltas['species'] as List) {
          if (item is Map<String, dynamic>) {
            final speciesId = item['id']?.toString() ?? '';
            if (speciesId.isEmpty) continue;

            final name = item['name']?.toString() ?? 'Species';
            final code = (item['code']?.toString() ?? '').isNotEmpty
                ? item['code'].toString()
                : name.toLowerCase().replaceAll(RegExp(r'\s+'), '_');

            await db.speciesDao.upsertSyncedSpecies([
              SpeciesTableCompanion(
                id: Value(speciesId),
                tenantId: Value(tenantId),
                name: Value(name),
                code: Value(code),
                icon: Value(item['icon']?.toString()),
                isSystemDefault: Value(item['is_system_default'] == true || item['is_system_default'] == 1),
                isActive: Value(item['is_active'] != false && item['is_active'] != 0),
                createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
                updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
                deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
                syncStatus: const Value('synced'),
                lastSyncedAt: Value(now),
              ),
            ]);
          }
        }
      }

      final processedDirectIds = <String>{};

      // 8b. Reproductive Cases
      if (deltas['reproductive_cases'] is List) {
        for (final rawItem in deltas['reproductive_cases'] as List) {
          if (rawItem is! Map) continue;
          final item = Map<String, dynamic>.from(rawItem);
          final caseId = item['id']?.toString() ?? '';
          final patientId = item['patient_id']?.toString() ?? '';
          if (caseId.isEmpty || patientId.isEmpty) continue;

          final patientExists = await (db.select(db.patientsTable)..where((p) => p.id.equals(patientId))).getSingleOrNull();
          if (patientExists == null) {
            const fallbackClientId = '00000000-0000-0000-0000-000000000000';
            await db.into(db.clientsTable).insert(
              ClientsTableCompanion(
                id: const Value(fallbackClientId),
                tenantId: Value(tenantId),
                name: const Value('Unknown Client'),
                phonePrimary: const Value('000-000-0000'),
                clientType: const Value('individual'),
                createdAt: Value(now),
                updatedAt: Value(now),
                syncStatus: const Value('synced'),
                lastSyncedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
            await db.into(db.patientsTable).insert(
              PatientsTableCompanion(
                id: Value(patientId),
                tenantId: Value(tenantId),
                clientId: const Value(fallbackClientId),
                nameOrTag: const Value('Unknown Patient'),
                species: const Value('equine'),
                gender: const Value('intact_female'),
                createdAt: Value(now),
                updatedAt: Value(now),
                syncStatus: const Value('synced'),
                lastSyncedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
          }

          await db.into(db.reproductiveCasesTable).insertOnConflictUpdate(
            ReproductiveCasesTableCompanion(
              id: Value(caseId),
              tenantId: Value(tenantId),
              caseNumber: Value(item['case_number']?.toString() ?? 'REP-UNKNOWN'),
              patientId: Value(patientId),
              attendingVetId: Value(item['attending_vet_id']?.toString()),
              title: Value(item['title']?.toString()),
              cycleType: Value(item['cycle_type']?.toString() ?? 'breeding_tracking'),
              status: Value(item['status']?.toString() ?? 'monitoring'),
              breedingMethod: Value(item['breeding_method']?.toString()),
              sirePatientId: Value(item['sire_patient_id']?.toString()),
              sireName: Value(item['sire_name']?.toString()),
              inseminationDate: Value(DateTime.tryParse(item['insemination_date']?.toString() ?? '')),
              expectedDeliveryDate: Value(DateTime.tryParse(item['expected_delivery_date']?.toString() ?? '')),
              latestPregnancyStatus: Value(item['latest_pregnancy_status']?.toString()),
              nextVisitDate: Value(DateTime.tryParse(item['next_visit_date']?.toString() ?? '')),
              notes: Value(item['notes']?.toString()),
              isPlaceholder: Value(item['is_placeholder'] == 1 || item['is_placeholder'] == true),
              createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
              updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
              deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
              syncStatus: const Value('synced'),
              lastSyncedAt: Value(now),
            ),
          );
        }
      }

      // 8c. Reproductive Visits
      if (deltas['reproductive_visits'] is List) {
        for (final rawItem in deltas['reproductive_visits'] as List) {
          if (rawItem is! Map) continue;
          final item = Map<String, dynamic>.from(rawItem);
          final visitId = item['id']?.toString() ?? '';
          final reproCaseId = item['reproductive_case_id']?.toString() ?? '';
          if (visitId.isEmpty || reproCaseId.isEmpty) continue;

          final caseExists = await (db.select(db.reproductiveCasesTable)..where((c) => c.id.equals(reproCaseId))).getSingleOrNull();
          if (caseExists == null) {
            const fallbackClientId = '00000000-0000-0000-0000-000000000000';
            const fallbackPatientId = '00000000-0000-0000-0000-000000000001';
            await db.into(db.clientsTable).insert(
              ClientsTableCompanion(
                id: const Value(fallbackClientId),
                tenantId: Value(tenantId),
                name: const Value('Unknown Client'),
                phonePrimary: const Value('000-000-0000'),
                clientType: const Value('individual'),
                createdAt: Value(now),
                updatedAt: Value(now),
                syncStatus: const Value('synced'),
                lastSyncedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
            await db.into(db.patientsTable).insert(
              PatientsTableCompanion(
                id: const Value(fallbackPatientId),
                tenantId: Value(tenantId),
                clientId: const Value(fallbackClientId),
                nameOrTag: const Value('Unknown Patient'),
                species: const Value('equine'),
                gender: const Value('intact_female'),
                createdAt: Value(now),
                updatedAt: Value(now),
                syncStatus: const Value('synced'),
                lastSyncedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
            await db.into(db.reproductiveCasesTable).insert(
              ReproductiveCasesTableCompanion(
                id: Value(reproCaseId),
                tenantId: Value(tenantId),
                caseNumber: const Value('REP-PLACEHOLDER'),
                patientId: const Value(fallbackPatientId),
                isPlaceholder: const Value(true),
                createdAt: Value(now),
                updatedAt: Value(now),
                syncStatus: const Value('synced'),
                lastSyncedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
          }

          final rawCervix = item['cervix'];
          final cervixJson = rawCervix is List ? jsonEncode(rawCervix) : rawCervix?.toString();
          final rawAdvice = item['insemination_time_advice'];
          final adviceJson = rawAdvice is List ? jsonEncode(rawAdvice) : rawAdvice?.toString();

          final visitNumRaw = item['visit_number'];
          final visitNum = visitNumRaw is int ? visitNumRaw : (int.tryParse(visitNumRaw?.toString() ?? '1') ?? 1);

          await db.into(db.reproductiveVisitsTable).insertOnConflictUpdate(
            ReproductiveVisitsTableCompanion(
              id: Value(visitId),
              tenantId: Value(tenantId),
              reproductiveCaseId: Value(reproCaseId),
              visitNumber: Value(visitNum),
              visitDate: Value(DateTime.tryParse(item['visit_date']?.toString() ?? '') ?? now),
              vetId: Value(item['vet_id']?.toString()),
              pregnancyCheck: Value(item['pregnancy_check']?.toString()),
              rightOvary: Value(item['right_ovary']?.toString()),
              leftOvary: Value(item['left_ovary']?.toString()),
              uterineEdema: Value(item['uterine_edema']?.toString()),
              cervix: Value(cervixJson),
              uterineTone: Value(item['uterine_tone']?.toString()),
              uterus: Value(item['uterus']?.toString()),
              inseminationTimeAdvice: Value(adviceJson),
              medicationsNotes: Value(item['medications_notes']?.toString()),
              notes: Value(item['notes']?.toString()),
              nextVisitDate: Value(DateTime.tryParse(item['next_visit_date']?.toString() ?? '')),
              isSigned: Value(item['is_signed'] == 1 || item['is_signed'] == true),
              signedAt: Value(DateTime.tryParse(item['signed_at']?.toString() ?? '')),
              signedBy: Value(item['signed_by']?.toString()),
              isPlaceholder: Value(item['is_placeholder'] == 1 || item['is_placeholder'] == true),
              createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
              updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
              deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
              syncStatus: const Value('synced'),
            ),
          );
        }
      }

      // 9. Dose Administrations (Inbound deltas)
      if (deltas['dose_administrations'] is List) {
        for (final rawItem in deltas['dose_administrations'] as List) {
          if (rawItem is! Map) {
            await _recordReject(
              tenantId: tenantId,
              entityType: 'dose_administrations',
              id: null,
              reason: 'malformed_item',
              isRetryable: false,
              buffer: pendingRejections,
            );
            continue;
          }
          final item = Map<String, dynamic>.from(rawItem);
          final doseId = _firstNonBlank(item, ['id']);
          if (doseId != null) {
            processedDirectIds.add(doseId);
          }

          final outcome = await _ingestIsolated(tenantId, item, now);
          if (outcome.isSuccess) {
            if (doseId != null) {
              await _clearQuarantine(tenantId, 'dose_administrations', doseId);
            }
          } else {
            await _recordReject(
              tenantId: tenantId,
              entityType: 'dose_administrations',
              id: doseId,
              reason: outcome.failureReason ?? 'unknown_failure',
              isRetryable: outcome.status == IngestStatus.retryable,
              buffer: pendingRejections,
              payload: item,
            );
          }
        }
      }

      // 11. Medication Orders (Inbound deltas)
      if (deltas['medication_orders'] is List) {
        final productMap = <String, InventoryProductData>{};
        final products = await (db.select(db.inventoryProductsTable)
              ..where((p) => p.tenantId.equals(tenantId)))
            .get();
        for (final p in products) {
          productMap[p.id] = p;
        }

        for (final rawItem in deltas['medication_orders'] as List) {
          if (rawItem is! Map) continue;
          final item = Map<String, dynamic>.from(rawItem);
          final orderId = item['id']?.toString() ?? '';
          final caseId = item['case_id']?.toString() ?? '';
          final patientId = item['patient_id']?.toString() ?? '';
          final productId = item['product_id']?.toString() ?? '';
          if (orderId.isEmpty || caseId.isEmpty || patientId.isEmpty || productId.isEmpty) {
            continue;
          }

          final existingOrder = await (db.select(db.medicationOrdersTable)
                ..where((o) => o.id.equals(orderId)))
              .getSingleOrNull();
          if (existingOrder != null && existingOrder.syncStatus != 'synced') {
            continue;
          }

          final product = productMap[productId];
          await db.into(db.medicationOrdersTable).insertOnConflictUpdate(
            MedicationOrdersTableCompanion(
              id: Value(orderId),
              tenantId: Value(tenantId),
              caseId: Value(caseId),
              patientId: Value(patientId),
              productId: Value(productId),
              productName: Value(item['product_name']?.toString() ?? product?.name),
              baseUnit: Value(item['base_unit']?.toString() ?? product?.baseUnit),
              prescribedByUserId: Value(item['prescribed_by_user_id']?.toString() ?? ''),
              prescribedByName: Value(item['prescribed_by_name']?.toString()),
              doseAmountBaseUnits: Value(item['dose_amount_base_units']?.toString() ?? '0.0000'),
              route: Value(item['route']?.toString()),
              frequency: Value(item['frequency']?.toString() ?? 'q24h'),
              intervalHours: Value(int.tryParse(item['interval_hours']?.toString() ?? '') ?? 24),
              durationDays: Value(int.tryParse(item['duration_days']?.toString() ?? '') ?? 1),
              totalDoses: Value(int.tryParse(item['total_doses']?.toString() ?? '') ?? 1),
              startedAt: Value(DateTime.tryParse(item['started_at']?.toString() ?? '') ?? now),
              status: Value(item['status']?.toString() ?? 'active'),
              discontinuedAt: Value(DateTime.tryParse(item['discontinued_at']?.toString() ?? '')),
              discontinuedByUserId: Value(item['discontinued_by_user_id']?.toString()),
              discontinuationReason: Value(item['discontinuation_reason']?.toString()),
              instructions: Value(item['instructions']?.toString()),
              createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
              updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
              deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
              syncStatus: const Value('synced'),
            ),
          );
        }
      }

      // 12. Scheduled Doses (Inbound deltas)
      if (deltas['scheduled_doses'] is List) {
        for (final rawItem in deltas['scheduled_doses'] as List) {
          if (rawItem is! Map) continue;
          final item = Map<String, dynamic>.from(rawItem);
          final doseId = item['id']?.toString() ?? '';
          final orderId = item['medication_order_id']?.toString() ?? '';
          final caseId = item['case_id']?.toString() ?? '';
          final patientId = item['patient_id']?.toString() ?? '';
          final productId = item['product_id']?.toString() ?? '';
          if (doseId.isEmpty || orderId.isEmpty || caseId.isEmpty || patientId.isEmpty || productId.isEmpty) {
            continue;
          }

          final existingDose = await (db.select(db.scheduledDosesTable)
                ..where((d) => d.id.equals(doseId)))
              .getSingleOrNull();
          if (existingDose != null && existingDose.syncStatus != 'synced') {
            continue;
          }

          await db.into(db.scheduledDosesTable).insertOnConflictUpdate(
            ScheduledDosesTableCompanion(
              id: Value(doseId),
              tenantId: Value(tenantId),
              medicationOrderId: Value(orderId),
              caseId: Value(caseId),
              patientId: Value(patientId),
              productId: Value(productId),
              sequenceNumber: Value(int.tryParse(item['sequence_number']?.toString() ?? '') ?? 1),
              scheduledAt: Value(DateTime.tryParse(item['scheduled_at']?.toString() ?? '') ?? now),
              status: Value(item['status']?.toString() ?? 'pending'),
              doseAdministrationId: Value(item['dose_administration_id']?.toString()),
              administeredAt: Value(DateTime.tryParse(item['administered_at']?.toString() ?? '')),
              administeredByUserId: Value(item['administered_by_user_id']?.toString()),
              administeredByName: Value(item['administered_by_name']?.toString()),
              skippedAt: Value(DateTime.tryParse(item['skipped_at']?.toString() ?? '')),
              skippedByUserId: Value(item['skipped_by_user_id']?.toString()),
              skippedByName: Value(item['skipped_by_name']?.toString()),
              skipReason: Value(item['skip_reason']?.toString()),
              reminderSentAt: Value(DateTime.tryParse(item['reminder_sent_at']?.toString() ?? '')),
              createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
              updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
              syncStatus: const Value('synced'),
            ),
          );
        }
      }

      // 13. Clinic Services Catalog (Inbound deltas)
      if (deltas['clinic_services'] is List) {
        for (final rawItem in deltas['clinic_services'] as List) {
          if (rawItem is! Map) continue;
          final item = Map<String, dynamic>.from(rawItem);
          final serviceId = item['id']?.toString() ?? '';
          if (serviceId.isEmpty) continue;

          final existingSvc = await (db.select(db.clinicServicesTable)
                ..where((s) => s.id.equals(serviceId)))
              .getSingleOrNull();
          if (existingSvc != null && existingSvc.syncStatus != 'synced') {
            continue;
          }

          await db.into(db.clinicServicesTable).insertOnConflictUpdate(
            ClinicServicesTableCompanion(
              id: Value(serviceId),
              tenantId: Value(tenantId),
              name: Value(item['name']?.toString() ?? 'Service'),
              code: Value(item['code']?.toString()),
              category: Value(item['category']?.toString() ?? 'other'),
              defaultPrice: Value(
                double.tryParse(item['default_price']?.toString() ?? '') ?? 0.0,
              ),
              isActive: Value(item['is_active'] as bool? ?? true),
              description: Value(item['description']?.toString()),
              createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
              updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
              deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
              syncStatus: const Value('synced'),
            ),
          );
        }
      }

      // 14. Clinical Care Tasks (Inbound deltas)
      if (deltas['clinical_care_tasks'] is List) {
        for (final rawItem in deltas['clinical_care_tasks'] as List) {
          if (rawItem is! Map) continue;
          final item = Map<String, dynamic>.from(rawItem);
          final taskId = item['id']?.toString() ?? '';
          final caseId = item['case_id']?.toString() ?? '';
          final patientId = item['patient_id']?.toString() ?? '';
          if (taskId.isEmpty || caseId.isEmpty || patientId.isEmpty) {
            continue;
          }

          final existingTask = await (db.select(db.clinicalCareTasksTable)
                ..where((t) => t.id.equals(taskId)))
              .getSingleOrNull();
          if (existingTask != null && existingTask.syncStatus != 'synced') {
            continue;
          }

          final caseExists = await (db.select(db.clinicalCasesTable)
                ..where((c) => c.id.equals(caseId)))
              .getSingleOrNull();
          final patientExists = await (db.select(db.patientsTable)
                ..where((p) => p.id.equals(patientId)))
              .getSingleOrNull();
          if (caseExists == null || patientExists == null) {
            continue;
          }

          await db.into(db.clinicalCareTasksTable).insertOnConflictUpdate(
            ClinicalCareTasksTableCompanion(
              id: Value(taskId),
              tenantId: Value(tenantId),
              caseId: Value(caseId),
              patientId: Value(patientId),
              clinicServiceId: Value(item['clinic_service_id']?.toString()),
              assignedToUserId: Value(item['assigned_to_user_id']?.toString()),
              createdByUserId: Value(item['created_by_user_id']?.toString()),
              recurrenceGroupId: Value(item['recurrence_group_id']?.toString()),
              recurrence: Value(item['recurrence']?.toString() ?? 'once'),
              sequenceNumber: Value(int.tryParse(item['sequence_number']?.toString() ?? '') ?? 1),
              totalOccurrences: Value(int.tryParse(item['total_occurrences']?.toString() ?? '') ?? 1),
              title: Value(item['title']?.toString() ?? 'Care Task'),
              category: Value(item['category']?.toString() ?? 'other'),
              dueDate: Value((item['due_date']?.toString() ?? '').split('T').first),
              dueTime: Value(item['due_time']?.toString()),
              unitPrice: Value(
                double.tryParse(item['unit_price']?.toString() ?? '') ?? 0.0,
              ),
              status: Value(item['status']?.toString() ?? 'pending'),
              completedAt: Value(DateTime.tryParse(item['completed_at']?.toString() ?? '')),
              completedByUserId: Value(item['completed_by_user_id']?.toString()),
              completionNotes: Value(item['completion_notes']?.toString()),
              linkedVisitId: Value(item['linked_visit_id']?.toString()),
              skippedAt: Value(DateTime.tryParse(item['skipped_at']?.toString() ?? '')),
              skippedByUserId: Value(item['skipped_by_user_id']?.toString()),
              skipReason: Value(item['skip_reason']?.toString()),
              notes: Value(item['notes']?.toString()),
              reminderSentAt: Value(DateTime.tryParse(item['reminder_sent_at']?.toString() ?? '')),
              createdAt: Value(DateTime.tryParse(item['created_at']?.toString() ?? '') ?? now),
              updatedAt: Value(DateTime.tryParse(item['updated_at']?.toString() ?? '') ?? now),
              deletedAt: Value(DateTime.tryParse(item['deleted_at']?.toString() ?? '')),
              syncStatus: const Value('synced'),
            ),
          );
        }
      }

      // 10. Out-of-order quarantine recovery (Unconditional at transaction end)
      // Evaluates retryable quarantined records for this tenant across batches
      final quarantinedRows = await (db.select(db.syncQuarantineTable)
            ..where((q) =>
                q.tenantId.equals(tenantId) &
                q.entityType.equals('dose_administrations') &
                q.isRetryable.equals(true)))
          .get();

      for (final qRow in quarantinedRows) {
        if (processedDirectIds.contains(qRow.entityId)) {
          // Already processed in this transaction via direct delta (B1, m1)
          continue;
        }

        final qPayloadStr = qRow.payload;
        if (qPayloadStr == null || qPayloadStr == '<unencodable>') {
          await (db.update(db.syncQuarantineTable)..where((q) => q.id.equals(qRow.id))).write(
            SyncQuarantineTableCompanion(
              isRetryable: const Value(false),
              reason: const Value('corrupt_quarantine_payload'),
              lastSeenAt: Value(now),
            ),
          );
          continue;
        }

        Map<String, dynamic> qMap;
        try {
          final decoded = jsonDecode(qPayloadStr);
          if (decoded is! Map) {
            await (db.update(db.syncQuarantineTable)..where((q) => q.id.equals(qRow.id))).write(
              SyncQuarantineTableCompanion(
                isRetryable: const Value(false),
                reason: const Value('corrupt_quarantine_payload'),
                lastSeenAt: Value(now),
              ),
            );
            continue;
          }
          qMap = Map<String, dynamic>.from(decoded);
        } catch (_) {
          await (db.update(db.syncQuarantineTable)..where((q) => q.id.equals(qRow.id))).write(
            SyncQuarantineTableCompanion(
              isRetryable: const Value(false),
              reason: const Value('corrupt_quarantine_payload'),
              lastSeenAt: Value(now),
            ),
          );
          continue;
        }

        final outcome = await _ingestIsolated(tenantId, qMap, now);
        if (outcome.isSuccess) {
          await (db.delete(db.syncQuarantineTable)..where((q) => q.id.equals(qRow.id))).go();
        } else if (outcome.status == IngestStatus.terminal) {
          await (db.update(db.syncQuarantineTable)..where((q) => q.id.equals(qRow.id))).write(
            SyncQuarantineTableCompanion(
              isRetryable: const Value(false),
              reason: Value(outcome.failureReason ?? 'terminal_error'),
              lastSeenAt: Value(now),
            ),
          );
        } else {
          // Still retryable, but update reason (e.g. case_not_found -> visit_not_found) and increment attempts (M-a, M-c)
          await (db.update(db.syncQuarantineTable)..where((q) => q.id.equals(qRow.id))).write(
            SyncQuarantineTableCompanion(
              reason: Value(outcome.failureReason ?? 'retryable_error'),
              attempts: Value(qRow.attempts + 1),
              lastSeenAt: Value(now),
            ),
          );
        }
      }
    });

    // Transaction committed: buffer flushed to in-memory audit log
    for (final r in pendingRejections) {
      while (_recentRejections.length >= 500) {
        _recentRejections.removeFirst();
      }
      _recentRejections.add(r);
    }
  }

  /// Savepoint isolation wrapper for dose delta ingestion (B5-R).
  /// Catches unexpected exceptions within a sub-transaction so that a poison pill never rolls back
  /// or corrupts the outer sync transaction.
  Future<IngestOutcome> _ingestIsolated(
    String tenantId,
    Map<String, dynamic> item,
    DateTime now,
  ) async {
    try {
      return await db.transaction(() => _ingestDose(tenantId, item, now));
    } catch (e) {
      return IngestOutcome.terminal('ingest_exception:${e.runtimeType}');
    }
  }

  /// Unified Dose Ingestion Pipeline.
  /// Shared by direct delta ingestion and out-of-order quarantine recovery.
  Future<IngestOutcome> _ingestDose(
    String tenantId,
    Map<String, dynamic> item,
    DateTime now,
  ) async {
    final doseId = _firstNonBlank(item, ['id']);
    final reproductiveVisitId = _firstNonBlank(item, ['reproductive_visit_id']);
    final reproductiveCaseId = _firstNonBlank(item, ['reproductive_case_id']);

    if (doseId != null && reproductiveVisitId != null) {
      return _ingestReproductiveDose(tenantId, doseId, reproductiveCaseId, reproductiveVisitId, item, now);
    }

    final caseId = _firstNonBlank(item, ['case_id']);
    final visitId = _firstNonBlank(item, ['visit_id']);
    if (doseId == null || caseId == null || visitId == null) {
      return const IngestOutcome.terminal('missing_identifiers');
    }

    // Relational consistency: check case exists for this tenant
    final caseRow = await (db.select(db.clinicalCasesTable)
          ..where((c) => c.id.equals(caseId) & c.tenantId.equals(tenantId)))
        .getSingleOrNull();
    if (caseRow == null) {
      return const IngestOutcome.retryable('case_not_found');
    }

    // Check visit exists for this tenant
    final visitRow = await (db.select(db.visitsTable)
          ..where((v) => v.id.equals(visitId) & v.tenantId.equals(tenantId)))
        .getSingleOrNull();
    if (visitRow == null) {
      return const IngestOutcome.retryable('visit_not_found');
    }

    // Check visit belongs to the referenced case
    if (visitRow.caseId != caseId) {
      return const IngestOutcome.terminal('visit_case_mismatch');
    }

    // Patient verification
    final patientId = _firstNonBlank(item, ['patient_id']) ?? caseRow.patientId;
    if (patientId != caseRow.patientId || visitRow.patientId != patientId) {
      return const IngestOutcome.terminal('patient_mismatch');
    }

    // Strictly require clinical data: medicine name, valid decimal quantity > 0, unit, route, and administered_at
    final medicineName = _firstNonBlank(item, ['medicine_name', 'product_name']);
    if (medicineName == null) {
      return const IngestOutcome.terminal('missing_medicine_name');
    }

    // Quantity and unit pairing: do not mix base units with display units
    final rawQty = _firstNonBlank(item, ['dose_quantity', 'dose_amount']);
    String? unit = _firstNonBlank(item, ['unit']);
    String? doseQty;

    if (rawQty != null) {
      final normalized = normalizeDoseQty(rawQty);
      if (normalized == null) {
        return const IngestOutcome.terminal('invalid_quantity');
      }
      doseQty = normalized;
    } else {
      // Check base unit pair if display quantity was omitted
      final rawBaseQty = _firstNonBlank(item, ['dose_amount_base_units']);
      final baseUnit = _firstNonBlank(item, ['base_unit']);
      if (rawBaseQty != null && baseUnit != null) {
        final normalized = normalizeDoseQty(rawBaseQty);
        if (normalized == null) {
          return const IngestOutcome.terminal('invalid_quantity');
        }
        doseQty = normalized;
        unit = baseUnit;
      } else if (rawBaseQty != null && baseUnit == null) {
        return const IngestOutcome.terminal('missing_unit');
      }
    }

    if (doseQty == null || unit == null) {
      return IngestOutcome.terminal(doseQty == null ? 'invalid_quantity' : 'missing_unit');
    }

    final route = _firstNonBlank(item, ['route', 'route_administered']);
    if (route == null) {
      return const IngestOutcome.terminal('missing_route');
    }

    // AdministeredAt must be legally present and valid; never fallback to created_at
    final administeredAt = parseUtc(item['administered_at']);
    if (administeredAt == null) {
      return const IngestOutcome.terminal('invalid_administered_at');
    }
    if (administeredAt.isAfter(now.add(const Duration(minutes: 5)))) {
      return const IngestOutcome.terminal('administered_at_in_future');
    }

    // Legally required administering clinician: must never fabricate a clinician
    final vetId = _firstNonBlank(item, ['administered_by_user_id', 'veterinarian_id']);
    if (vetId == null) {
      return const IngestOutcome.terminal('missing_administering_clinician');
    }

    final vetName = _firstNonBlank(item, ['veterinarian_name']) ??
        (vetId == caseRow.primaryVeterinarianId ? caseRow.primaryVeterinarianName : null) ??
        (vetId == visitRow.veterinarianId ? visitRow.veterinarianName : null);
    if (vetName == null) {
      return const IngestOutcome.terminal('missing_veterinarian_name');
    }

    final notes = _firstNonBlank(item, ['clinical_notes', 'notes']);

    // Multi-tenant isolation & offline local mutation protection:
    final existing = await (db.select(db.doseAdministrationsTable)
          ..where((d) => d.id.equals(doseId)))
        .getSingleOrNull();

    if (existing != null) {
      // Cross-tenant collision guard: NEVER overwrite a record belonging to another tenant
      if (existing.tenantId != tenantId) {
        return const IngestOutcome.terminal('cross_tenant_collision');
      }
      // Conflict resolution: protect un-synced offline local mutations from blind server overwrites
      if (existing.syncStatus != 'synced') {
        return const IngestOutcome.terminal('local_pending_mutation');
      }
      // Immutable dose administration guard: clinical dose records are strictly append-only.
      // Protect medicine name, normalized dosage quantity, unit, route, visitId, caseId, patientId, vetId, and timestamp.
      final existingQty = DoseValidators.normalizeDoseQty(existing.doseQuantity);
      final isQtyMatch = existingQty != null
          ? existingQty == doseQty
          : (Decimal.tryParse(existing.doseQuantity) != null &&
             Decimal.tryParse(existing.doseQuantity) == Decimal.tryParse(doseQty));
      if (_n(existing.medicineName) != _n(medicineName) ||
          !isQtyMatch ||
          _n(existing.unit) != _n(unit) ||
          _n(existing.route) != _n(route) ||
          _n(existing.visitId) != _n(visitId) ||
          _n(existing.caseId) != _n(caseId) ||
          _n(existing.patientId) != _n(patientId) ||
          _n(existing.veterinarianId) != _n(vetId) ||
          !_sameInstant(existing.administeredAt, administeredAt)) {
        return const IngestOutcome.terminal('immutable_record');
      }
    }

    final createdAt = (existing != null)
        ? existing.createdAt
        : (parseUtc(item['created_at']) ?? administeredAt);

    // M4: Preserve existing clinician display name to safeguard historical audit logs
    final finalVetName = (existing != null && _n(existing.veterinarianName).isNotEmpty)
        ? existing.veterinarianName
        : vetName;

    await db.into(db.doseAdministrationsTable).insertOnConflictUpdate(
      DoseAdministrationsTableCompanion(
        id: Value(doseId),
        tenantId: Value(tenantId),
        visitId: Value(visitId),
        caseId: Value(caseId),
        patientId: Value(patientId),
        productId: Value(_firstNonBlank(item, ['product_id']) ?? existing?.productId),
        medicineName: Value(medicineName),
        doseQuantity: Value(doseQty),
        unit: Value(unit),
        route: Value(route),
        clinicalNotes: Value(notes ?? existing?.clinicalNotes),
        veterinarianId: Value(vetId),
        veterinarianName: Value(finalVetName),
        administeredAt: Value(administeredAt),
        createdAt: Value(createdAt),
        syncStatus: const Value('synced'),
      ),
    );

    return const IngestOutcome.success();
  }

  Future<IngestOutcome> _ingestReproductiveDose(
    String tenantId,
    String doseId,
    String? reproductiveCaseId,
    String reproductiveVisitId,
    Map<String, dynamic> item,
    DateTime now,
  ) async {
    final visitRow = await (db.select(db.reproductiveVisitsTable)
          ..where((v) => v.id.equals(reproductiveVisitId) & v.tenantId.equals(tenantId)))
        .getSingleOrNull();
    if (visitRow == null) {
      return const IngestOutcome.retryable('reproductive_visit_not_found');
    }

    final effectiveCaseId = reproductiveCaseId ?? visitRow.reproductiveCaseId;
    final caseRow = await (db.select(db.reproductiveCasesTable)
          ..where((c) => c.id.equals(effectiveCaseId) & c.tenantId.equals(tenantId)))
        .getSingleOrNull();
    if (caseRow == null) {
      return const IngestOutcome.retryable('reproductive_case_not_found');
    }

    final patientId = _firstNonBlank(item, ['patient_id']) ?? caseRow.patientId;
    final medicineName = _firstNonBlank(item, ['medicine_name', 'product_name']) ?? 'Medication';
    final rawQty = _firstNonBlank(item, ['dose_quantity', 'dose_amount', 'dose_amount_base_units']);
    final doseQty = rawQty != null ? normalizeDoseQty(rawQty) : null;
    if (doseQty == null) {
      return const IngestOutcome.terminal('invalid_quantity');
    }
    final unit = _firstNonBlank(item, ['unit', 'base_unit']) ?? 'ml';
    final route = _firstNonBlank(item, ['route', 'route_administered']);
    final notes = _firstNonBlank(item, ['clinical_notes', 'notes']);
    final vetId = _firstNonBlank(item, ['administered_by_user_id', 'veterinarian_id']);
    final administeredAt = parseUtc(item['administered_at'] ?? item['created_at']) ?? now;
    final createdAt = parseUtc(item['created_at']) ?? administeredAt;

    await db.into(db.reproductiveDosesTable).insertOnConflictUpdate(
      ReproductiveDosesTableCompanion(
        id: Value(doseId),
        tenantId: Value(tenantId),
        reproductiveCaseId: Value(effectiveCaseId),
        reproductiveVisitId: Value(reproductiveVisitId),
        patientId: Value(patientId),
        productId: Value(_firstNonBlank(item, ['product_id'])),
        medicineName: Value(medicineName),
        doseQuantity: Value(doseQty),
        unit: Value(unit),
        route: Value(route),
        clinicalNotes: Value(notes),
        veterinarianId: Value(vetId),
        administeredAt: Value(administeredAt),
        createdAt: Value(createdAt),
        syncStatus: const Value('synced'),
      ),
    );

    return const IngestOutcome.success();
  }

  /// Forwarded to DoseValidators for clean architectural layering and backward compatibility.
  static String? normalizeDoseQty(String raw) => DoseValidators.normalizeDoseQty(raw);

  /// Extracts the first non-null and non-blank scalar string from a map for given candidate keys.
  static String? _firstNonBlank(Map<dynamic, dynamic> m, List<String> keys) {
    for (final k in keys) {
      final val = m[k];
      if (val is String || val is num) {
        final s = val.toString().trim();
        if (s.isNotEmpty) return s;
      }
    }
    return null;
  }

  /// Forwarded to DoseValidators for clean architectural layering and backward compatibility.
  static DateTime? parseUtc(dynamic val) => DoseValidators.parseUtc(val);
}
