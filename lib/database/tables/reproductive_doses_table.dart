import 'package:drift/drift.dart';
import 'reproductive_cases_table.dart';
import 'reproductive_visits_table.dart';

/// Drift SQLite Table for Medication Doses administered during a Reproductive Visit.
@DataClassName('ReproductiveDoseData')
class ReproductiveDosesTable extends Table {
  @override
  String get tableName => 'reproductive_doses';

  TextColumn get id => text()();

  TextColumn get tenantId => text()();

  TextColumn get reproductiveCaseId => text().references(ReproductiveCasesTable, #id)();

  TextColumn get reproductiveVisitId => text().references(ReproductiveVisitsTable, #id)();

  TextColumn get patientId => text()();

  TextColumn get productId => text().nullable()();

  TextColumn get medicineName => text().withLength(min: 1, max: 255)();

  TextColumn get doseQuantity => text()();

  TextColumn get unit => text()();

  TextColumn get route => text().nullable()();

  TextColumn get clinicalNotes => text().nullable()();

  TextColumn get veterinarianId => text().nullable()();

  TextColumn get veterinarianName => text().nullable()();

  DateTimeColumn get administeredAt => dateTime()();

  DateTimeColumn get createdAt => dateTime()();

  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}
