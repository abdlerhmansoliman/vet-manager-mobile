import 'dart:convert';
import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';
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

/// Record of a rejected or quarantined sync delta with optional raw payload snapshot.
class SyncRejection {
  final String entityType;
  final String? entityId;
  final String reason;
  final String tenantId;
  final DateTime timestamp;
  final String? payload;

  const SyncRejection({
    required this.entityType,
    required this.entityId,
    required this.reason,
    required this.tenantId,
    required this.timestamp,
    this.payload,
  });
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
  final AppDatabase db;
  final DateTime Function() _clock;

  /// In-memory audit trail of rejected or quarantined sync mutations (capped to 500 to prevent leaks).
  final List<SyncRejection> recentRejections = [];

  ConflictResolver({
    required this.db,
    DateTime Function()? clock,
  }) : _clock = clock ?? (() => DateTime.now().toUtc());

  void _logReject(String tenantId, String entityType, String? id, String reason, [Map<String, dynamic>? payload]) {
    if (recentRejections.length >= 500) {
      recentRejections.removeAt(0);
    }
    recentRejections.add(SyncRejection(
      entityType: entityType,
      entityId: id,
      reason: reason,
      tenantId: tenantId,
      timestamp: _clock(),
      payload: payload != null ? jsonEncode(payload) : null,
    ));
  }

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
        }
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
        await (db.update(db.inventoryMovementLedgerTable)..where((l) => l.id.equals(entityId))).write(
          InventoryMovementLedgerTableCompanion(syncStatus: const Value('synced'), lastSyncedAt: Value(now)),
        );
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
                    caseType: Value(item['case_type']?.toString() ?? 'outpatient'),
                    chiefComplaint: Value(item['chief_complaint']?.toString() ?? 'General Consultation'),
                    provisionalDiagnosis: Value(item['provisional_diagnosis']?.toString()),
                    finalDiagnosis: Value(item['final_diagnosis']?.toString()),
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

      // 9. Dose Administrations
      if (deltas['dose_administrations'] is List) {
        for (final rawItem in deltas['dose_administrations'] as List) {
          if (rawItem is! Map) {
            _logReject(tenantId, 'dose_administrations', null, 'malformed_item');
            continue;
          }
          final item = Map<String, dynamic>.from(rawItem);

          final doseId = _firstNonBlank(item, ['id']);
          final caseId = _firstNonBlank(item, ['case_id']);
          final visitId = _firstNonBlank(item, ['visit_id']);
          if (doseId == null || caseId == null || visitId == null) {
            _logReject(tenantId, 'dose_administrations', doseId, 'missing_identifiers', item);
            continue;
          }

          // Relational consistency: verify case and visit exist and are properly scoped to this tenant and hierarchy
          final caseRow = await (db.select(db.clinicalCasesTable)
                ..where((c) => c.id.equals(caseId) & c.tenantId.equals(tenantId)))
              .getSingleOrNull();
          if (caseRow == null) {
            _logReject(tenantId, 'dose_administrations', doseId, 'case_not_found', item);
            continue;
          }

          final visitRow = await (db.select(db.visitsTable)
                ..where((v) =>
                    v.id.equals(visitId) &
                    v.tenantId.equals(tenantId) &
                    v.caseId.equals(caseId)))
              .getSingleOrNull();
          if (visitRow == null) {
            _logReject(tenantId, 'dose_administrations', doseId, 'visit_case_mismatch', item);
            continue;
          }

          final patientId = _firstNonBlank(item, ['patient_id']) ?? caseRow.patientId;
          if (patientId != caseRow.patientId || visitRow.patientId != patientId) {
            _logReject(tenantId, 'dose_administrations', doseId, 'patient_mismatch', item);
            continue;
          }

          // Strictly require clinical data: medicine name, valid decimal quantity > 0, unit, route, and administered_at
          final medicineName = _firstNonBlank(item, ['medicine_name', 'product_name']);
          if (medicineName == null) {
            _logReject(tenantId, 'dose_administrations', doseId, 'missing_medicine_name', item);
            continue;
          }

          // Quantity and unit pairing: do not mix base units with display units
          final rawQty = _firstNonBlank(item, ['dose_quantity', 'dose_amount']);
          String? unit = _firstNonBlank(item, ['unit']);
          String? doseQty;

          if (rawQty != null) {
            final normalized = normalizeDoseQty(rawQty);
            if (normalized == null) {
              _logReject(tenantId, 'dose_administrations', doseId, 'invalid_quantity', item);
              continue;
            }
            doseQty = normalized;
          } else {
            // Check base unit pair if display quantity was omitted
            final rawBaseQty = _firstNonBlank(item, ['dose_amount_base_units']);
            final baseUnit = _firstNonBlank(item, ['base_unit']);
            if (rawBaseQty != null && baseUnit != null) {
              final normalized = normalizeDoseQty(rawBaseQty);
              if (normalized == null) {
                _logReject(tenantId, 'dose_administrations', doseId, 'invalid_quantity', item);
                continue;
              }
              doseQty = normalized;
              unit = baseUnit;
            } else if (rawBaseQty != null && baseUnit == null) {
              _logReject(tenantId, 'dose_administrations', doseId, 'missing_unit', item);
              continue;
            }
          }

          if (doseQty == null || unit == null) {
            _logReject(tenantId, 'dose_administrations', doseId, doseQty == null ? 'invalid_quantity' : 'missing_unit', item);
            continue;
          }

          final route = _firstNonBlank(item, ['route', 'route_administered']);
          if (route == null) {
            _logReject(tenantId, 'dose_administrations', doseId, 'missing_route', item);
            continue;
          }

          // AdministeredAt must be legally present and valid; never fallback to created_at
          final administeredAt = _parseUtc(item['administered_at']);
          if (administeredAt == null) {
            _logReject(tenantId, 'dose_administrations', doseId, 'invalid_administered_at', item);
            continue;
          }
          if (administeredAt.isAfter(_clock().add(const Duration(minutes: 5)))) {
            _logReject(tenantId, 'dose_administrations', doseId, 'administered_at_in_future', item);
            continue;
          }

          // Legally required administering clinician: must never fabricate a clinician
          final vetId = _firstNonBlank(item, ['administered_by_user_id', 'veterinarian_id']);
          if (vetId == null) {
            _logReject(tenantId, 'dose_administrations', doseId, 'missing_administering_clinician', item);
            continue;
          }

          final vetName = _firstNonBlank(item, ['veterinarian_name']) ??
              (vetId == caseRow.primaryVeterinarianId ? caseRow.primaryVeterinarianName : null) ??
              (vetId == visitRow.veterinarianId ? visitRow.veterinarianName : null);
          if (vetName == null) {
            _logReject(tenantId, 'dose_administrations', doseId, 'missing_veterinarian_name', item);
            continue;
          }

          final notes = _firstNonBlank(item, ['clinical_notes', 'notes']);

          // Multi-tenant isolation & offline local mutation protection:
          final existing = await (db.select(db.doseAdministrationsTable)
                ..where((d) => d.id.equals(doseId)))
              .getSingleOrNull();

          if (existing != null) {
            // Cross-tenant collision guard: NEVER overwrite a record belonging to another tenant
            if (existing.tenantId != tenantId) {
              _logReject(tenantId, 'dose_administrations', doseId, 'cross_tenant_collision', item);
              continue;
            }
            // Conflict resolution: protect un-synced offline local mutations from blind server overwrites
            if (existing.syncStatus != 'synced') {
              _logReject(tenantId, 'dose_administrations', doseId, 'local_pending_mutation', item);
              continue;
            }
          }

          final createdAt = (existing != null)
              ? existing.createdAt
              : (_parseUtc(item['created_at']) ?? administeredAt);

          await db.into(db.doseAdministrationsTable).insertOnConflictUpdate(
            DoseAdministrationsTableCompanion(
              id: Value(doseId),
              tenantId: Value(tenantId),
              visitId: Value(visitId),
              caseId: Value(caseId),
              patientId: Value(patientId),
              medicineName: Value(medicineName),
              doseQuantity: Value(doseQty),
              unit: Value(unit),
              route: Value(route),
              clinicalNotes: Value(notes),
              veterinarianId: Value(vetId),
              veterinarianName: Value(vetName),
              administeredAt: Value(administeredAt),
              createdAt: Value(createdAt),
              syncStatus: const Value('synced'),
            ),
          );
        }
      }
    });
  }

  static final _qtyRe = RegExp(r'^\d{1,7}(\.\d{1,4})?$');

  /// Strictly validates and normalizes decimal quantities (max 4 decimal places, no exponents/signs, no rounding).
  static String? normalizeDoseQty(String raw) {
    final trimmed = raw.trim();
    if (!_qtyRe.hasMatch(trimmed)) return null;
    final d = Decimal.tryParse(trimmed);
    if (d == null || d <= Decimal.zero) return null;
    return d.toStringAsFixed(4);
  }

  static final _isoRe = RegExp(
    r'^(\d{4})-(\d{2})-(\d{2})[T ](\d{2}):(\d{2})(?::(\d{2})(?:\.(\d{1,9}))?)?\s?([zZ]|[+-]\d{2}(?::?\d{2})?)?$',
  );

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

  /// Parses an ISO-8601 or SQL datetime string strictly into a UTC DateTime object.
  /// Rejects date-only strings, out-of-range timezone offsets, and calendar rollover (e.g. Feb 30).
  static DateTime? parseUtc(dynamic val) => _parseUtc(val);

  static DateTime? _parseUtc(dynamic val) {
    if (val == null) return null;
    if (val is! String) return null;
    final s = val.trim();
    if (s.isEmpty) return null;

    final m = _isoRe.firstMatch(s);
    if (m == null) return null;

    final y = int.parse(m[1]!);
    final mo = int.parse(m[2]!);
    final d = int.parse(m[3]!);
    final h = int.parse(m[4]!);
    final mi = int.parse(m[5]!);
    final sec = int.parse(m[6] ?? '0');
    final us = m[7] == null ? 0 : int.parse(m[7]!.padRight(6, '0').substring(0, 6));

    final wall = DateTime.utc(y, mo, d, h, mi, sec, 0, us);
    // Reject rollover (e.g. Feb 30, hour 25)
    if (wall.year != y || wall.month != mo || wall.day != d ||
        wall.hour != h || wall.minute != mi || wall.second != sec) {
      return null;
    }

    final tz = m[8];
    if (tz == null || tz == 'Z' || tz == 'z') {
      return wall;
    }

    final sign = tz[0] == '-' ? -1 : 1;
    final digits = tz.substring(1).replaceAll(':', '');
    final hours = int.parse(digits.substring(0, 2));
    final minutes = digits.length >= 4 ? int.parse(digits.substring(2, 4)) : 0;
    if (hours > 14 || (hours == 14 && minutes > 0) || minutes > 59) {
      return null;
    }
    final off = Duration(hours: hours, minutes: minutes);
    return wall.subtract(off * sign);
  }
}
