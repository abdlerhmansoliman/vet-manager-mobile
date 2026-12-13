// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clinical_case_dao.dart';

// ignore_for_file: type=lint
mixin _$ClinicalCaseDaoMixin on DatabaseAccessor<AppDatabase> {
  $ClientsTableTable get clientsTable => attachedDatabase.clientsTable;
  $PatientsTableTable get patientsTable => attachedDatabase.patientsTable;
  $ClinicalCasesTableTable get clinicalCasesTable =>
      attachedDatabase.clinicalCasesTable;
  $VisitsTableTable get visitsTable => attachedDatabase.visitsTable;
  $ClinicalProgressNotesTableTable get clinicalProgressNotesTable =>
      attachedDatabase.clinicalProgressNotesTable;
  $DoseAdministrationsTableTable get doseAdministrationsTable =>
      attachedDatabase.doseAdministrationsTable;
  $DiagnosesTableTable get diagnosesTable => attachedDatabase.diagnosesTable;
  $MediaUploadQueueTableTable get mediaUploadQueueTable =>
      attachedDatabase.mediaUploadQueueTable;
  $SyncQueueTableTable get syncQueueTable => attachedDatabase.syncQueueTable;
  ClinicalCaseDaoManager get managers => ClinicalCaseDaoManager(this);
}

class ClinicalCaseDaoManager {
  final _$ClinicalCaseDaoMixin _db;
  ClinicalCaseDaoManager(this._db);
  $$ClientsTableTableTableManager get clientsTable =>
      $$ClientsTableTableTableManager(_db.attachedDatabase, _db.clientsTable);
  $$PatientsTableTableTableManager get patientsTable =>
      $$PatientsTableTableTableManager(_db.attachedDatabase, _db.patientsTable);
  $$ClinicalCasesTableTableTableManager get clinicalCasesTable =>
      $$ClinicalCasesTableTableTableManager(
          _db.attachedDatabase, _db.clinicalCasesTable);
  $$VisitsTableTableTableManager get visitsTable =>
      $$VisitsTableTableTableManager(_db.attachedDatabase, _db.visitsTable);
  $$ClinicalProgressNotesTableTableTableManager
      get clinicalProgressNotesTable =>
          $$ClinicalProgressNotesTableTableTableManager(
              _db.attachedDatabase, _db.clinicalProgressNotesTable);
  $$DoseAdministrationsTableTableTableManager get doseAdministrationsTable =>
      $$DoseAdministrationsTableTableTableManager(
          _db.attachedDatabase, _db.doseAdministrationsTable);
  $$DiagnosesTableTableTableManager get diagnosesTable =>
      $$DiagnosesTableTableTableManager(
          _db.attachedDatabase, _db.diagnosesTable);
  $$MediaUploadQueueTableTableTableManager get mediaUploadQueueTable =>
      $$MediaUploadQueueTableTableTableManager(
          _db.attachedDatabase, _db.mediaUploadQueueTable);
  $$SyncQueueTableTableTableManager get syncQueueTable =>
      $$SyncQueueTableTableTableManager(
          _db.attachedDatabase, _db.syncQueueTable);
}
