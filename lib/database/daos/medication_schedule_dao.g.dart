// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication_schedule_dao.dart';

// ignore_for_file: type=lint
mixin _$MedicationScheduleDaoMixin on DatabaseAccessor<AppDatabase> {
  $MedicationOrdersTableTable get medicationOrdersTable =>
      attachedDatabase.medicationOrdersTable;
  $ScheduledDosesTableTable get scheduledDosesTable =>
      attachedDatabase.scheduledDosesTable;
  $InventoryProductsTableTable get inventoryProductsTable =>
      attachedDatabase.inventoryProductsTable;
  $ClientsTableTable get clientsTable => attachedDatabase.clientsTable;
  $PatientsTableTable get patientsTable => attachedDatabase.patientsTable;
  $ClinicalCasesTableTable get clinicalCasesTable =>
      attachedDatabase.clinicalCasesTable;
  $SyncQueueTableTable get syncQueueTable => attachedDatabase.syncQueueTable;
  MedicationScheduleDaoManager get managers =>
      MedicationScheduleDaoManager(this);
}

class MedicationScheduleDaoManager {
  final _$MedicationScheduleDaoMixin _db;
  MedicationScheduleDaoManager(this._db);
  $$MedicationOrdersTableTableTableManager get medicationOrdersTable =>
      $$MedicationOrdersTableTableTableManager(
          _db.attachedDatabase, _db.medicationOrdersTable);
  $$ScheduledDosesTableTableTableManager get scheduledDosesTable =>
      $$ScheduledDosesTableTableTableManager(
          _db.attachedDatabase, _db.scheduledDosesTable);
  $$InventoryProductsTableTableTableManager get inventoryProductsTable =>
      $$InventoryProductsTableTableTableManager(
          _db.attachedDatabase, _db.inventoryProductsTable);
  $$ClientsTableTableTableManager get clientsTable =>
      $$ClientsTableTableTableManager(_db.attachedDatabase, _db.clientsTable);
  $$PatientsTableTableTableManager get patientsTable =>
      $$PatientsTableTableTableManager(_db.attachedDatabase, _db.patientsTable);
  $$ClinicalCasesTableTableTableManager get clinicalCasesTable =>
      $$ClinicalCasesTableTableTableManager(
          _db.attachedDatabase, _db.clinicalCasesTable);
  $$SyncQueueTableTableTableManager get syncQueueTable =>
      $$SyncQueueTableTableTableManager(
          _db.attachedDatabase, _db.syncQueueTable);
}
