import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../app_database.dart';
import '../tables/clients_table.dart';
import '../tables/patients_table.dart';
import '../tables/sync_queue_table.dart';

part 'client_patient_dao.g.dart';

/// Aggregated pair of a Patient and their registered Owner/Client.
class PatientWithClient {
  final PatientData patient;
  final ClientData client;

  const PatientWithClient({
    required this.patient,
    required this.client,
  });
}

/// Aggregated Client record with their active non-deleted patient count.
class ClientWithPatientCount {
  final ClientData client;
  final int patientCount;

  const ClientWithPatientCount({
    required this.client,
    required this.patientCount,
  });
}

/// Data Access Object for Patients and Clients/Owners directory.
///
/// Features:
/// - Real-time reactive stream with cross-entity search and species filtering
/// - Single patient profile lookup with owner details
/// - Atomic transaction for creating client & patient with offline sync queue outbox records
@DriftAccessor(tables: [
  ClientsTable,
  PatientsTable,
  SyncQueueTable,
])
class ClientPatientDao extends DatabaseAccessor<AppDatabase> with _$ClientPatientDaoMixin {
  final Uuid _uuid;

  ClientPatientDao(super.db, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  /// Reactive stream of patients with their registered owner, filtered by tenant,
  /// optional search term, and optional species classification.
  Stream<List<PatientWithClient>> watchPatientsWithClient({
    required String tenantId,
    String? query,
    String? speciesFilter,
  }) {
    final joinedQuery = select(patientsTable).join([
      innerJoin(
        clientsTable,
        clientsTable.id.equalsExp(patientsTable.clientId),
      ),
    ]);

    joinedQuery.where(
      patientsTable.tenantId.equals(tenantId) &
          patientsTable.deletedAt.isNull() &
          clientsTable.deletedAt.isNull(),
    );

    // Apply species filter if specified
    if (speciesFilter != null &&
        speciesFilter.trim().isNotEmpty &&
        speciesFilter.toLowerCase() != 'all') {
      joinedQuery.where(
        patientsTable.species.lower().equals(speciesFilter.trim().toLowerCase()),
      );
    }

    // Apply cross-entity search query if specified
    if (query != null && query.trim().isNotEmpty) {
      final raw = query.trim().toLowerCase();
      final withoutHash = raw.startsWith('#') ? raw.substring(1).trim() : raw;
      final effective = withoutHash.isNotEmpty ? withoutHash : raw;
      final sanitized = '%$effective%';
      final queryPredicate = patientsTable.id.lower().like(sanitized) |
          patientsTable.nameOrTag.lower().like(sanitized) |
          patientsTable.microchipNumber.lower().like(sanitized) |
          patientsTable.earTagId.lower().like(sanitized) |
          clientsTable.name.lower().like(sanitized) |
          clientsTable.phonePrimary.lower().like(sanitized) |
          clientsTable.phoneSecondary.lower().like(sanitized);

      joinedQuery.where(queryPredicate);
    }

    // Order by most recently updated patient first
    joinedQuery.orderBy([
      OrderingTerm(expression: patientsTable.updatedAt, mode: OrderingMode.desc),
    ]);

    return joinedQuery.watch().map((rows) {
      return rows.map((row) {
        return PatientWithClient(
          patient: row.readTable(patientsTable),
          client: row.readTable(clientsTable),
        );
      }).toList();
    });
  }

  /// One-time fetch of a specific patient profile joined with client details.
  Future<PatientWithClient?> getPatientWithClient({
    required String tenantId,
    required String patientId,
  }) async {
    final joinedQuery = select(patientsTable).join([
      innerJoin(
        clientsTable,
        clientsTable.id.equalsExp(patientsTable.clientId),
      ),
    ]);

    joinedQuery.where(
      patientsTable.tenantId.equals(tenantId) &
          patientsTable.id.equals(patientId) &
          patientsTable.deletedAt.isNull(),
    );

    final row = await joinedQuery.getSingleOrNull();
    if (row == null) return null;

    return PatientWithClient(
      patient: row.readTable(patientsTable),
      client: row.readTable(clientsTable),
    );
  }

  /// Searches existing active clients for autocomplete or owner association.
  Future<List<ClientData>> searchClients({
    required String tenantId,
    required String query,
  }) {
    final sanitized = '%${query.trim().toLowerCase()}%';
    return (select(clientsTable)
          ..where((c) =>
              c.tenantId.equals(tenantId) &
              c.deletedAt.isNull() &
              (c.name.lower().like(sanitized) |
                  c.phonePrimary.lower().like(sanitized) |
                  c.phoneSecondary.lower().like(sanitized)))
          ..orderBy([(c) => OrderingTerm(expression: c.name, mode: OrderingMode.asc)]))
        .get();
  }

  /// Reactive stream of active clients with their active patient counts.
  Stream<List<ClientWithPatientCount>> watchClients({
    required String tenantId,
    String? query,
    String? clientTypeFilter,
  }) {
    final countExp = patientsTable.id.count(
      filter: patientsTable.deletedAt.isNull(),
    );

    final joinedQuery = select(clientsTable).join([
      leftOuterJoin(
        patientsTable,
        patientsTable.clientId.equalsExp(clientsTable.id),
      ),
    ]);

    joinedQuery.addColumns([countExp]);
    joinedQuery.where(
      clientsTable.tenantId.equals(tenantId) & clientsTable.deletedAt.isNull(),
    );

    if (clientTypeFilter != null &&
        clientTypeFilter.trim().isNotEmpty &&
        clientTypeFilter.trim().toLowerCase() != 'all') {
      joinedQuery.where(
        clientsTable.clientType.equals(clientTypeFilter.trim()),
      );
    }

    if (query != null && query.trim().isNotEmpty) {
      final sanitized = '%${query.trim().toLowerCase()}%';
      joinedQuery.where(
        clientsTable.name.lower().like(sanitized) |
            clientsTable.phonePrimary.lower().like(sanitized) |
            clientsTable.phoneSecondary.lower().like(sanitized) |
            clientsTable.contactPerson.lower().like(sanitized),
      );
    }

    joinedQuery.groupBy([clientsTable.id]);
    joinedQuery.orderBy([
      OrderingTerm(expression: clientsTable.name, mode: OrderingMode.asc),
    ]);

    return joinedQuery.watch().map((rows) {
      return rows.map((row) {
        return ClientWithPatientCount(
          client: row.readTable(clientsTable),
          patientCount: row.read(countExp) ?? 0,
        );
      }).toList();
    });
  }

  /// One-time lookup of a single active client by ID.
  Future<ClientData?> getClientById({
    required String tenantId,
    required String clientId,
  }) {
    return (select(clientsTable)
          ..where((c) =>
              c.tenantId.equals(tenantId) &
              c.id.equals(clientId) &
              c.deletedAt.isNull()))
        .getSingleOrNull();
  }

  /// Reactive stream of active patients belonging to a specific client.
  Stream<List<PatientWithClient>> watchPatientsByClient({
    required String tenantId,
    required String clientId,
  }) {
    final joinedQuery = select(patientsTable).join([
      innerJoin(
        clientsTable,
        clientsTable.id.equalsExp(patientsTable.clientId),
      ),
    ]);

    joinedQuery.where(
      patientsTable.tenantId.equals(tenantId) &
          patientsTable.clientId.equals(clientId) &
          patientsTable.deletedAt.isNull() &
          clientsTable.deletedAt.isNull(),
    );

    joinedQuery.orderBy([
      OrderingTerm(expression: patientsTable.updatedAt, mode: OrderingMode.desc),
    ]);

    return joinedQuery.watch().map((rows) {
      return rows.map((row) {
        return PatientWithClient(
          patient: row.readTable(patientsTable),
          client: row.readTable(clientsTable),
        );
      }).toList();
    });
  }

  /// Atomically inserts a new client and enqueues an offline sync create mutation.
  Future<ClientData> createClient({
    required String tenantId,
    required ClientsTableCompanion companion,
    bool enqueueSync = true,
  }) {
    return transaction(() async {
      final now = DateTime.now().toUtc();
      final savedClient = await into(clientsTable).insertReturning(companion);

      if (enqueueSync) {
        final payload = {
          'id': savedClient.id,
          'tenant_id': savedClient.tenantId,
          'client_type': savedClient.clientType,
          'name': savedClient.name,
          'contact_person': savedClient.contactPerson,
          'phone_primary': savedClient.phonePrimary,
          'phone_secondary': savedClient.phoneSecondary,
          'physical_address': savedClient.physicalAddress,
          'notes': savedClient.notes,
          'created_at': savedClient.createdAt.toUtc().toIso8601String(),
          'updated_at': savedClient.updatedAt.toUtc().toIso8601String(),
        };

        await into(syncQueueTable).insert(
          SyncQueueTableCompanion.insert(
            id: _uuid.v7(),
            tenantId: tenantId,
            entityType: 'client',
            entityId: savedClient.id,
            action: 'create',
            payload: jsonEncode(payload),
            clientTimestamp: now,
            idempotencyKey: _uuid.v7(),
            createdAt: now,
          ),
        );
      }

      return savedClient;
    });
  }

  /// Atomically updates an existing client and enqueues an offline sync update mutation.
  Future<ClientData?> updateClient({
    required String tenantId,
    required ClientsTableCompanion companion,
    bool enqueueSync = true,
  }) {
    return transaction(() async {
      final now = DateTime.now().toUtc();
      final clientId = companion.id.value;

      final rowsAffected = await (update(clientsTable)
            ..where((c) =>
                c.tenantId.equals(tenantId) &
                c.id.equals(clientId) &
                c.deletedAt.isNull()))
          .write(companion.copyWith(
        updatedAt: Value(now),
        syncStatus: const Value('pending_update'),
      ));

      if (rowsAffected == 0) return null;

      final savedClient = await getClientById(tenantId: tenantId, clientId: clientId);
      if (savedClient == null) return null;

      if (enqueueSync) {
        final payload = {
          'id': savedClient.id,
          'tenant_id': savedClient.tenantId,
          'client_type': savedClient.clientType,
          'name': savedClient.name,
          'contact_person': savedClient.contactPerson,
          'phone_primary': savedClient.phonePrimary,
          'phone_secondary': savedClient.phoneSecondary,
          'physical_address': savedClient.physicalAddress,
          'notes': savedClient.notes,
          'updated_at': savedClient.updatedAt.toUtc().toIso8601String(),
        };

        await into(syncQueueTable).insert(
          SyncQueueTableCompanion.insert(
            id: _uuid.v7(),
            tenantId: tenantId,
            entityType: 'client',
            entityId: savedClient.id,
            action: 'update',
            payload: jsonEncode(payload),
            clientTimestamp: now,
            idempotencyKey: _uuid.v7(),
            createdAt: now,
          ),
        );
      }

      return savedClient;
    });
  }

  /// Atomically inserts or associates a client, creates a new patient,
  /// and enqueues offline mutation records into [SyncQueueTable].
  Future<PatientWithClient> registerClientAndPatient({
    required String tenantId,
    required ClientsTableCompanion clientCompanion,
    required PatientsTableCompanion patientCompanion,
    bool enqueueSync = true,
  }) {
    return transaction(() async {
      final now = DateTime.now().toUtc();

      // 1. Check if client already exists or insert new client
      final clientId = clientCompanion.id.value;
      final existingClient = await (select(clientsTable)
            ..where((c) => c.tenantId.equals(tenantId) & c.id.equals(clientId)))
          .getSingleOrNull();

      ClientData savedClient;
      if (existingClient == null) {
        savedClient = await into(clientsTable).insertReturning(clientCompanion);

        if (enqueueSync) {
          final clientPayload = {
            'id': savedClient.id,
            'tenant_id': savedClient.tenantId,
            'client_type': savedClient.clientType,
            'name': savedClient.name,
            'contact_person': savedClient.contactPerson,
            'phone_primary': savedClient.phonePrimary,
            'phone_secondary': savedClient.phoneSecondary,
            'physical_address': savedClient.physicalAddress,
            'notes': savedClient.notes,
            'created_at': savedClient.createdAt.toIso8601String(),
            'updated_at': savedClient.updatedAt.toIso8601String(),
          };

          await into(syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              id: _uuid.v7(),
              tenantId: tenantId,
              entityType: 'client',
              entityId: savedClient.id,
              action: 'create',
              payload: jsonEncode(clientPayload),
              clientTimestamp: now,
              idempotencyKey: _uuid.v7(),
              createdAt: now,
            ),
          );
        }
      } else {
        savedClient = existingClient;
      }

      // 2. Insert new patient
      final savedPatient = await into(patientsTable).insertReturning(patientCompanion);

      if (enqueueSync) {
        final patientPayload = {
          'id': savedPatient.id,
          'tenant_id': savedPatient.tenantId,
          'client_id': savedPatient.clientId,
          'name_or_tag': savedPatient.nameOrTag,
          'species': savedPatient.species,
          'breed': savedPatient.breed,
          'gender': savedPatient.gender,
          'age': savedPatient.age,
          'date_of_birth': savedPatient.dateOfBirth?.toIso8601String(),
          'is_approximate_age': savedPatient.isApproximateAge,
          'microchip_number': savedPatient.microchipNumber,
          'ear_tag_id': savedPatient.earTagId,
          'coat_color_markings': savedPatient.coatColorMarkings,
          'current_weight_kg': savedPatient.currentWeightKg,
          'weight_recorded_at': savedPatient.weightRecordedAt?.toIso8601String(),
          'history': savedPatient.history,
          'notes': savedPatient.notes,
          'status': savedPatient.status,
          'allergies': savedPatient.allergies,
          'created_at': savedPatient.createdAt.toIso8601String(),
          'updated_at': savedPatient.updatedAt.toIso8601String(),
        };

        await into(syncQueueTable).insert(
          SyncQueueTableCompanion.insert(
            id: _uuid.v7(),
            tenantId: tenantId,
            entityType: 'patient',
            entityId: savedPatient.id,
            action: 'create',
            payload: jsonEncode(patientPayload),
            clientTimestamp: now,
            idempotencyKey: _uuid.v7(),
            createdAt: now,
          ),
        );
      }

      return PatientWithClient(patient: savedPatient, client: savedClient);
    });
  }

  /// Atomically updates a patient's details and enqueues an offline sync update mutation.
  Future<PatientWithClient?> updatePatient({
    required String tenantId,
    required PatientsTableCompanion patientCompanion,
    ClientsTableCompanion? clientCompanion,
    bool enqueueSync = true,
  }) {
    return transaction(() async {
      final now = DateTime.now().toUtc();
      final patientId = patientCompanion.id.value;

      final updatedCompanion = patientCompanion.copyWith(
        updatedAt: Value(now),
        syncStatus: const Value('pending_update'),
      );

      final rowsAffected = await (update(patientsTable)
            ..where((p) => p.tenantId.equals(tenantId) & p.id.equals(patientId) & p.deletedAt.isNull()))
          .write(updatedCompanion);

      if (rowsAffected == 0) return null;

      bool clientUpdated = false;
      if (clientCompanion != null && clientCompanion.id.present) {
        final clientId = clientCompanion.id.value;
        final clientRows = await (update(clientsTable)
              ..where((c) => c.tenantId.equals(tenantId) & c.id.equals(clientId)))
            .write(clientCompanion.copyWith(
          updatedAt: Value(now),
          syncStatus: const Value('pending_update'),
        ));
        clientUpdated = clientRows > 0;
      }

      final updatedBundle = await getPatientWithClient(tenantId: tenantId, patientId: patientId);
      if (updatedBundle == null) return null;

      if (enqueueSync) {
        if (clientUpdated) {
          final savedClient = updatedBundle.client;
          final clientPayload = {
            'id': savedClient.id,
            'tenant_id': savedClient.tenantId,
            'client_type': savedClient.clientType,
            'name': savedClient.name,
            'contact_person': savedClient.contactPerson,
            'phone_primary': savedClient.phonePrimary,
            'phone_secondary': savedClient.phoneSecondary,
            'physical_address': savedClient.physicalAddress,
            'notes': savedClient.notes,
            'updated_at': savedClient.updatedAt.toUtc().toIso8601String(),
          };

          await into(syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              id: _uuid.v7(),
              tenantId: tenantId,
              entityType: 'client',
              entityId: savedClient.id,
              action: 'update',
              payload: jsonEncode(clientPayload),
              clientTimestamp: now,
              idempotencyKey: _uuid.v7(),
              createdAt: now,
            ),
          );
        }

        final savedPatient = updatedBundle.patient;
        final patientPayload = {
          'id': savedPatient.id,
          'tenant_id': savedPatient.tenantId,
          'client_id': savedPatient.clientId,
          'name_or_tag': savedPatient.nameOrTag,
          'species': savedPatient.species,
          'breed': savedPatient.breed,
          'gender': savedPatient.gender,
          'age': savedPatient.age,
          'date_of_birth': savedPatient.dateOfBirth?.toIso8601String(),
          'is_approximate_age': savedPatient.isApproximateAge,
          'microchip_number': savedPatient.microchipNumber,
          'ear_tag_id': savedPatient.earTagId,
          'coat_color_markings': savedPatient.coatColorMarkings,
          'current_weight_kg': savedPatient.currentWeightKg,
          'weight_recorded_at': savedPatient.weightRecordedAt?.toIso8601String(),
          'history': savedPatient.history,
          'notes': savedPatient.notes,
          'status': savedPatient.status,
          'allergies': savedPatient.allergies,
          'updated_at': savedPatient.updatedAt.toIso8601String(),
        };

        await into(syncQueueTable).insert(
          SyncQueueTableCompanion.insert(
            id: _uuid.v7(),
            tenantId: tenantId,
            entityType: 'patient',
            entityId: savedPatient.id,
            action: 'update',
            payload: jsonEncode(patientPayload),
            clientTimestamp: now,
            idempotencyKey: _uuid.v7(),
            createdAt: now,
          ),
        );
      }

      return updatedBundle;
    });
  }

  /// Soft deletes a patient and enqueues an offline sync delete mutation.
  Future<bool> deletePatient({
    required String tenantId,
    required String patientId,
    bool enqueueSync = true,
  }) {
    return transaction(() async {
      final now = DateTime.now().toUtc();

      final rowsAffected = await (update(patientsTable)
            ..where((p) => p.tenantId.equals(tenantId) & p.id.equals(patientId) & p.deletedAt.isNull()))
          .write(
        PatientsTableCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending_delete'),
        ),
      );

      if (rowsAffected == 0) return false;

      if (enqueueSync) {
        await into(syncQueueTable).insert(
          SyncQueueTableCompanion.insert(
            id: _uuid.v7(),
            tenantId: tenantId,
            entityType: 'patient',
            entityId: patientId,
            action: 'delete',
            payload: jsonEncode({'id': patientId, 'deleted_at': now.toIso8601String()}),
            clientTimestamp: now,
            idempotencyKey: _uuid.v7(),
            createdAt: now,
          ),
        );
      }

      return true;
    });
  }
}
