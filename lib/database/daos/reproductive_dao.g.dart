// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reproductive_dao.dart';

// ignore_for_file: type=lint
mixin _$ReproductiveDaoMixin on DatabaseAccessor<AppDatabase> {
  $ClientsTableTable get clientsTable => attachedDatabase.clientsTable;
  $PatientsTableTable get patientsTable => attachedDatabase.patientsTable;
  $ReproductiveCasesTableTable get reproductiveCasesTable =>
      attachedDatabase.reproductiveCasesTable;
  $ReproductiveVisitsTableTable get reproductiveVisitsTable =>
      attachedDatabase.reproductiveVisitsTable;
  $ReproductiveDosesTableTable get reproductiveDosesTable =>
      attachedDatabase.reproductiveDosesTable;
  $ClinicalCasesTableTable get clinicalCasesTable =>
      attachedDatabase.clinicalCasesTable;
  $VisitsTableTable get visitsTable => attachedDatabase.visitsTable;
  $MediaUploadQueueTableTable get mediaUploadQueueTable =>
      attachedDatabase.mediaUploadQueueTable;
  $SyncQueueTableTable get syncQueueTable => attachedDatabase.syncQueueTable;
  $InventoryProductsTableTable get inventoryProductsTable =>
      attachedDatabase.inventoryProductsTable;
  ReproductiveDaoManager get managers => ReproductiveDaoManager(this);
}

class ReproductiveDaoManager {
  final _$ReproductiveDaoMixin _db;
  ReproductiveDaoManager(this._db);
  $$ClientsTableTableTableManager get clientsTable =>
      $$ClientsTableTableTableManager(_db.attachedDatabase, _db.clientsTable);
  $$PatientsTableTableTableManager get patientsTable =>
      $$PatientsTableTableTableManager(_db.attachedDatabase, _db.patientsTable);
  $$ReproductiveCasesTableTableTableManager get reproductiveCasesTable =>
      $$ReproductiveCasesTableTableTableManager(
          _db.attachedDatabase, _db.reproductiveCasesTable);
  $$ReproductiveVisitsTableTableTableManager get reproductiveVisitsTable =>
      $$ReproductiveVisitsTableTableTableManager(
          _db.attachedDatabase, _db.reproductiveVisitsTable);
  $$ReproductiveDosesTableTableTableManager get reproductiveDosesTable =>
      $$ReproductiveDosesTableTableTableManager(
          _db.attachedDatabase, _db.reproductiveDosesTable);
  $$ClinicalCasesTableTableTableManager get clinicalCasesTable =>
      $$ClinicalCasesTableTableTableManager(
          _db.attachedDatabase, _db.clinicalCasesTable);
  $$VisitsTableTableTableManager get visitsTable =>
      $$VisitsTableTableTableManager(_db.attachedDatabase, _db.visitsTable);
  $$MediaUploadQueueTableTableTableManager get mediaUploadQueueTable =>
      $$MediaUploadQueueTableTableTableManager(
          _db.attachedDatabase, _db.mediaUploadQueueTable);
  $$SyncQueueTableTableTableManager get syncQueueTable =>
      $$SyncQueueTableTableTableManager(
          _db.attachedDatabase, _db.syncQueueTable);
  $$InventoryProductsTableTableTableManager get inventoryProductsTable =>
      $$InventoryProductsTableTableTableManager(
          _db.attachedDatabase, _db.inventoryProductsTable);
}
