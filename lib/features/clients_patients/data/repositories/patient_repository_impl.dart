import 'dart:async';
import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../../database/app_database.dart';
import '../../../../database/daos/client_patient_dao.dart';
import '../../../../database/daos/species_dao.dart';
import '../../domain/entities/patient_entity.dart';
import '../../domain/entities/species_entity.dart';
import '../../domain/repositories/patient_repository.dart';
import '../../../../sync/sync_manager.dart';

/// Concrete implementation of [IPatientRepository] utilizing local SQLite via [ClientPatientDao].
class PatientRepositoryImpl implements IPatientRepository {
  final ClientPatientDao _dao;
  final SpeciesDao? _speciesDao;
  final ISecureStorageService _storageService;
  final SyncManager? _syncManager;
  final Uuid _uuid;

  PatientRepositoryImpl({
    required ClientPatientDao dao,
    SpeciesDao? speciesDao,
    required ISecureStorageService storageService,
    SyncManager? syncManager,
    Uuid? uuid,
  })  : _dao = dao,
        _speciesDao = speciesDao,
        _storageService = storageService,
        _syncManager = syncManager,
        _uuid = uuid ?? const Uuid();

  SpeciesDao get _effectiveSpeciesDao => _speciesDao ?? _dao.db.speciesDao;

  @override
  Stream<List<SpeciesEntity>> watchSpecies() async* {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    await _effectiveSpeciesDao.seedDefaultSpeciesIfEmpty(tenantId);
    yield* _effectiveSpeciesDao
        .watchActiveSpecies(tenantId: tenantId)
        .map((records) => records.map(_mapSpeciesDataToEntity).toList());
  }

  @override
  Future<List<SpeciesEntity>> getSpecies() async {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    await _effectiveSpeciesDao.seedDefaultSpeciesIfEmpty(tenantId);
    final records = await _effectiveSpeciesDao.getActiveSpecies(tenantId: tenantId);
    return records.map(_mapSpeciesDataToEntity).toList();
  }

  @override
  Future<SpeciesEntity> createCustomSpecies(String name, {String? icon}) async {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    final data = await _effectiveSpeciesDao.createCustomSpecies(
      tenantId: tenantId,
      name: name,
      icon: icon,
    );
    unawaited(_syncManager?.syncNow());
    return _mapSpeciesDataToEntity(data);
  }

  static SpeciesEntity _mapSpeciesDataToEntity(SpeciesData data) {
    return SpeciesEntity(
      id: data.id,
      name: data.name,
      code: data.code,
      icon: data.icon,
      isSystemDefault: data.isSystemDefault,
      isActive: data.isActive,
    );
  }

  @override
  Stream<List<PatientEntity>> watchPatients({
    String? query,
    String? speciesFilter,
  }) async* {
    final tenantId = await _storageService.getTenantId() ?? 'default';

    yield* _dao
        .watchPatientsWithClient(
          tenantId: tenantId,
          query: query,
          speciesFilter: speciesFilter,
        )
        .map((records) => records.map(_mapPatientWithClientToEntity).toList());
  }

  @override
  Future<PatientEntity?> getPatientById(String patientId) async {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    final result = await _dao.getPatientWithClient(
      tenantId: tenantId,
      patientId: patientId,
    );
    if (result == null) return null;
    return _mapPatientWithClientToEntity(result);
  }

  @override
  Future<PatientEntity> registerPatient({
    required String nameOrTag,
    required String species,
    String? breed,
    required String gender,
    int? age,
    DateTime? dateOfBirth,
    bool isApproximateAge = false,
    String? microchipNumber,
    String? earTagId,
    String? coatColorMarkings,
    double? currentWeightKg,
    String? history,
    String? notes,
    List<String> allergies = const [],
    String? existingClientId,
    String? clientName,
    String? clientPhonePrimary,
    String? clientPhoneSecondary,
    String? clientAddress,
  }) async {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    final now = DateTime.now().toUtc();

    final clientId = (existingClientId != null && existingClientId.isNotEmpty)
        ? existingClientId
        : _uuid.v7();

    final clientCompanion = ClientsTableCompanion(
      id: Value(clientId),
      tenantId: Value(tenantId),
      name: Value(clientName != null && clientName.trim().isNotEmpty ? clientName.trim() : 'Unknown Owner'),
      phonePrimary: Value(_sanitizePhone(clientPhonePrimary)),
      phoneSecondary: Value(clientPhoneSecondary?.trim()),
      physicalAddress: Value(clientAddress?.trim()),
      createdAt: Value(now),
      updatedAt: Value(now),
      syncStatus: const Value('pending_create'),
    );

    final patientId = _uuid.v7();
    final patientCompanion = PatientsTableCompanion(
      id: Value(patientId),
      tenantId: Value(tenantId),
      clientId: Value(clientId),
      nameOrTag: Value(nameOrTag.trim()),
      species: Value(species.trim()),
      breed: Value(breed?.trim()),
      gender: Value(gender),
      age: Value(age),
      dateOfBirth: Value(dateOfBirth),
      isApproximateAge: Value(isApproximateAge),
      microchipNumber: Value(microchipNumber?.trim()),
      earTagId: Value(earTagId?.trim()),
      coatColorMarkings: Value(coatColorMarkings?.trim()),
      currentWeightKg: Value(currentWeightKg),
      weightRecordedAt: Value(currentWeightKg != null ? now : null),
      history: Value(history?.trim()),
      notes: Value(notes?.trim()),
      allergies: Value(allergies.isNotEmpty ? jsonEncode(allergies) : null),
      status: const Value('active'),
      createdAt: Value(now),
      updatedAt: Value(now),
      syncStatus: const Value('pending_create'),
    );

    final result = await _dao.registerClientAndPatient(
      tenantId: tenantId,
      clientCompanion: clientCompanion,
      patientCompanion: patientCompanion,
      enqueueSync: true,
    );

    unawaited(_syncManager?.syncNow());

    return _mapPatientWithClientToEntity(result);
  }

  @override
  Future<List<ClientSummaryEntity>> searchClients(String query) async {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    final clients = await _dao.searchClients(tenantId: tenantId, query: query);
    return clients.map((c) => _mapClientDataToSummary(c)).toList();
  }

  @override
  Stream<List<ClientSummaryEntity>> watchClients({
    String? query,
    String? clientTypeFilter,
  }) async* {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    yield* _dao
        .watchClients(
          tenantId: tenantId,
          query: query,
          clientTypeFilter: clientTypeFilter,
        )
        .map((rows) => rows
            .map((r) => _mapClientDataToSummary(r.client, patientsCount: r.patientCount))
            .toList());
  }

  @override
  Future<ClientSummaryEntity?> getClientById(String clientId) async {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    final client = await _dao.getClientById(tenantId: tenantId, clientId: clientId);
    if (client == null) return null;
    return _mapClientDataToSummary(client);
  }

  @override
  Stream<List<PatientEntity>> watchPatientsForClient(String clientId) async* {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    yield* _dao
        .watchPatientsByClient(tenantId: tenantId, clientId: clientId)
        .map((records) => records.map(_mapPatientWithClientToEntity).toList());
  }

  @override
  Future<ClientSummaryEntity> createClient({
    required String clientType,
    required String name,
    String? contactPerson,
    required String phonePrimary,
    String? phoneSecondary,
    String? physicalAddress,
    String? notes,
  }) async {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    final now = DateTime.now().toUtc();
    final clientId = _uuid.v7();

    final companion = ClientsTableCompanion(
      id: Value(clientId),
      tenantId: Value(tenantId),
      clientType: Value(clientType),
      name: Value(name.trim()),
      contactPerson: Value(contactPerson?.trim().isNotEmpty == true ? contactPerson!.trim() : null),
      phonePrimary: Value(_sanitizePhone(phonePrimary)),
      phoneSecondary: Value(phoneSecondary?.trim().isNotEmpty == true ? phoneSecondary!.trim() : null),
      physicalAddress: Value(physicalAddress?.trim().isNotEmpty == true ? physicalAddress!.trim() : null),
      notes: Value(notes?.trim().isNotEmpty == true ? notes!.trim() : null),
      createdAt: Value(now),
      updatedAt: Value(now),
      syncStatus: const Value('pending_create'),
    );

    final saved = await _dao.createClient(
      tenantId: tenantId,
      companion: companion,
      enqueueSync: true,
    );

    unawaited(_syncManager?.syncNow());

    return _mapClientDataToSummary(saved);
  }

  @override
  Future<ClientSummaryEntity> updateClient({
    required String clientId,
    required String clientType,
    required String name,
    String? contactPerson,
    required String phonePrimary,
    String? phoneSecondary,
    String? physicalAddress,
    String? notes,
  }) async {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    final now = DateTime.now().toUtc();

    final companion = ClientsTableCompanion(
      id: Value(clientId),
      clientType: Value(clientType),
      name: Value(name.trim()),
      contactPerson: Value(contactPerson?.trim().isNotEmpty == true ? contactPerson!.trim() : null),
      phonePrimary: Value(_sanitizePhone(phonePrimary)),
      phoneSecondary: Value(phoneSecondary?.trim().isNotEmpty == true ? phoneSecondary!.trim() : null),
      physicalAddress: Value(physicalAddress?.trim().isNotEmpty == true ? physicalAddress!.trim() : null),
      notes: Value(notes?.trim().isNotEmpty == true ? notes!.trim() : null),
      updatedAt: Value(now),
    );

    final updated = await _dao.updateClient(
      tenantId: tenantId,
      companion: companion,
      enqueueSync: true,
    );

    if (updated == null) {
      throw Exception('Failed to update client');
    }

    unawaited(_syncManager?.syncNow());

    return _mapClientDataToSummary(updated);
  }

  @override
  Future<PatientEntity> updatePatient({
    required String patientId,
    required String nameOrTag,
    required String species,
    String? breed,
    required String gender,
    int? age,
    DateTime? dateOfBirth,
    bool isApproximateAge = false,
    String? microchipNumber,
    String? earTagId,
    String? coatColorMarkings,
    double? currentWeightKg,
    String? history,
    String? notes,
    List<String> allergies = const [],
    String? status,
    String? clientId,
    String? clientName,
    String? clientPhonePrimary,
    String? clientPhoneSecondary,
    String? clientAddress,
  }) async {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    final existing = await _dao.getPatientWithClient(tenantId: tenantId, patientId: patientId);
    if (existing == null) {
      throw Exception('Patient not found');
    }

    final now = DateTime.now().toUtc();
    final patientCompanion = PatientsTableCompanion(
      id: Value(patientId),
      clientId: clientId != null && clientId.isNotEmpty ? Value(clientId) : const Value.absent(),
      nameOrTag: Value(nameOrTag.trim()),
      species: Value(species.trim()),
      breed: Value(breed?.trim()),
      gender: Value(gender),
      age: Value(age),
      dateOfBirth: Value(dateOfBirth),
      isApproximateAge: Value(isApproximateAge),
      microchipNumber: Value(microchipNumber?.trim()),
      earTagId: Value(earTagId?.trim()),
      coatColorMarkings: Value(coatColorMarkings?.trim()),
      currentWeightKg: Value(currentWeightKg),
      weightRecordedAt: Value(currentWeightKg != null ? now : existing.patient.weightRecordedAt),
      history: Value(history?.trim()),
      notes: Value(notes?.trim()),
      allergies: Value(allergies.isNotEmpty ? jsonEncode(allergies) : null),
      status: status != null ? Value(status) : const Value.absent(),
      updatedAt: Value(now),
    );

    ClientsTableCompanion? clientCompanion;
    if (clientName != null || clientPhonePrimary != null || clientPhoneSecondary != null || clientAddress != null) {
      clientCompanion = ClientsTableCompanion(
        id: Value(existing.client.id),
        name: clientName != null ? Value(clientName.trim().isNotEmpty ? clientName.trim() : 'Unknown Owner') : const Value.absent(),
        phonePrimary: clientPhonePrimary != null ? Value(_sanitizePhone(clientPhonePrimary)) : const Value.absent(),
        phoneSecondary: clientPhoneSecondary != null ? Value(clientPhoneSecondary.trim()) : const Value.absent(),
        physicalAddress: clientAddress != null ? Value(clientAddress.trim()) : const Value.absent(),
        updatedAt: Value(now),
      );
    }

    final updated = await _dao.updatePatient(
      tenantId: tenantId,
      patientCompanion: patientCompanion,
      clientCompanion: clientCompanion,
      enqueueSync: true,
    );

    if (updated == null) {
      throw Exception('Failed to update patient');
    }

    unawaited(_syncManager?.syncNow());

    return _mapPatientWithClientToEntity(updated);
  }

  @override
  Future<bool> deletePatient(String patientId) async {
    final tenantId = await _storageService.getTenantId() ?? 'default';
    final deleted = await _dao.deletePatient(
      tenantId: tenantId,
      patientId: patientId,
      enqueueSync: true,
    );
    if (deleted) {
      unawaited(_syncManager?.syncNow());
    }
    return deleted;
  }

  PatientEntity _mapPatientWithClientToEntity(PatientWithClient bundle) {
    return PatientEntity(
      id: bundle.patient.id,
      tenantId: bundle.patient.tenantId,
      clientId: bundle.patient.clientId,
      nameOrTag: bundle.patient.nameOrTag,
      species: bundle.patient.species,
      breed: bundle.patient.breed,
      gender: bundle.patient.gender,
      age: bundle.patient.age,
      dateOfBirth: bundle.patient.dateOfBirth,
      isApproximateAge: bundle.patient.isApproximateAge,
      microchipNumber: bundle.patient.microchipNumber,
      earTagId: bundle.patient.earTagId,
      coatColorMarkings: bundle.patient.coatColorMarkings,
      currentWeightKg: bundle.patient.currentWeightKg,
      weightRecordedAt: bundle.patient.weightRecordedAt,
      history: bundle.patient.history,
      notes: bundle.patient.notes,
      status: bundle.patient.status,
      allergies: _parseAllergies(bundle.patient.allergies),
      createdAt: bundle.patient.createdAt,
      updatedAt: bundle.patient.updatedAt,
      syncStatus: bundle.patient.syncStatus,
      client: _mapClientDataToSummary(bundle.client),
    );
  }

  ClientSummaryEntity _mapClientDataToSummary(ClientData client, {int patientsCount = 0}) {
    return ClientSummaryEntity(
      id: client.id,
      tenantId: client.tenantId,
      clientType: client.clientType,
      name: client.name,
      contactPerson: client.contactPerson,
      phonePrimary: client.phonePrimary,
      phoneSecondary: client.phoneSecondary,
      physicalAddress: client.physicalAddress,
      notes: client.notes,
      patientsCount: patientsCount,
    );
  }

  String _sanitizePhone(String? phone) {
    if (phone == null || phone.trim().isEmpty) return 'N/A';
    final trimmed = phone.trim();
    if (trimmed.length < 3) return trimmed.padRight(3, '0');
    if (trimmed.length > 32) return trimmed.substring(0, 32);
    return trimmed;
  }

  List<String> _parseAllergies(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).toList();
      }
    } catch (_) {}
    return const [];
  }
}
