// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'care_plan_dao.dart';

// ignore_for_file: type=lint
mixin _$CarePlanDaoMixin on DatabaseAccessor<AppDatabase> {
  $ClinicServicesTableTable get clinicServicesTable =>
      attachedDatabase.clinicServicesTable;
  $ClientsTableTable get clientsTable => attachedDatabase.clientsTable;
  $PatientsTableTable get patientsTable => attachedDatabase.patientsTable;
  $ClinicalCasesTableTable get clinicalCasesTable =>
      attachedDatabase.clinicalCasesTable;
  $ClinicalCareTasksTableTable get clinicalCareTasksTable =>
      attachedDatabase.clinicalCareTasksTable;
  $VisitsTableTable get visitsTable => attachedDatabase.visitsTable;
  $ScheduledDosesTableTable get scheduledDosesTable =>
      attachedDatabase.scheduledDosesTable;
  $ReproductiveCasesTableTable get reproductiveCasesTable =>
      attachedDatabase.reproductiveCasesTable;
  $SyncQueueTableTable get syncQueueTable => attachedDatabase.syncQueueTable;
  CarePlanDaoManager get managers => CarePlanDaoManager(this);
}

class CarePlanDaoManager {
  final _$CarePlanDaoMixin _db;
  CarePlanDaoManager(this._db);
  $$ClinicServicesTableTableTableManager get clinicServicesTable =>
      $$ClinicServicesTableTableTableManager(
          _db.attachedDatabase, _db.clinicServicesTable);
  $$ClientsTableTableTableManager get clientsTable =>
      $$ClientsTableTableTableManager(_db.attachedDatabase, _db.clientsTable);
  $$PatientsTableTableTableManager get patientsTable =>
      $$PatientsTableTableTableManager(_db.attachedDatabase, _db.patientsTable);
  $$ClinicalCasesTableTableTableManager get clinicalCasesTable =>
      $$ClinicalCasesTableTableTableManager(
          _db.attachedDatabase, _db.clinicalCasesTable);
  $$ClinicalCareTasksTableTableTableManager get clinicalCareTasksTable =>
      $$ClinicalCareTasksTableTableTableManager(
          _db.attachedDatabase, _db.clinicalCareTasksTable);
  $$VisitsTableTableTableManager get visitsTable =>
      $$VisitsTableTableTableManager(_db.attachedDatabase, _db.visitsTable);
  $$ScheduledDosesTableTableTableManager get scheduledDosesTable =>
      $$ScheduledDosesTableTableTableManager(
          _db.attachedDatabase, _db.scheduledDosesTable);
  $$ReproductiveCasesTableTableTableManager get reproductiveCasesTable =>
      $$ReproductiveCasesTableTableTableManager(
          _db.attachedDatabase, _db.reproductiveCasesTable);
  $$SyncQueueTableTableTableManager get syncQueueTable =>
      $$SyncQueueTableTableTableManager(
          _db.attachedDatabase, _db.syncQueueTable);
}
