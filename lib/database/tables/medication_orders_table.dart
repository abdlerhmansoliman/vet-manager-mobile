import 'package:drift/drift.dart';

/// Drift SQLite Table for Medication Courses (Medication Orders) at Case level.
@DataClassName('MedicationOrderData')
class MedicationOrdersTable extends Table {
  @override
  String get tableName => 'medication_orders';

  TextColumn get id => text()();
  TextColumn get tenantId => text()();
  TextColumn get caseId => text()();
  TextColumn get patientId => text()();
  TextColumn get productId => text()();
  TextColumn get productName => text().nullable()();
  TextColumn get baseUnit => text().nullable()();
  TextColumn get prescribedByUserId => text()();
  TextColumn get prescribedByName => text().nullable()();
  TextColumn get doseAmountBaseUnits => text()();
  TextColumn get route => text().nullable()();
  TextColumn get frequency => text()();
  IntColumn get intervalHours => integer().withDefault(const Constant(24))();
  IntColumn get durationDays => integer().withDefault(const Constant(1))();
  IntColumn get totalDoses => integer().withDefault(const Constant(1))();
  DateTimeColumn get startedAt => dateTime()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  DateTimeColumn get discontinuedAt => dateTime().nullable()();
  TextColumn get discontinuedByUserId => text().nullable()();
  TextColumn get discontinuationReason => text().nullable()();
  TextColumn get instructions => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}
