import 'package:drift/drift.dart';
import 'patients_table.dart';

/// Drift SQLite Table for Reproductive Cases (Level 2 Parallel Track).
@DataClassName('ReproductiveCaseData')
class ReproductiveCasesTable extends Table {
  @override
  String get tableName => 'reproductive_cases';

  TextColumn get id => text()();

  TextColumn get tenantId => text()();

  TextColumn get caseNumber => text()();

  TextColumn get patientId => text().references(PatientsTable, #id)();

  TextColumn get attendingVetId => text().nullable()();

  TextColumn get title => text().nullable()();

  TextColumn get cycleType => text().withDefault(const Constant('breeding_tracking'))();

  TextColumn get status => text().withDefault(const Constant('monitoring'))();

  TextColumn get breedingMethod => text().nullable()();

  TextColumn get sirePatientId => text().nullable()();

  TextColumn get sireName => text().nullable()();

  DateTimeColumn get inseminationDate => dateTime().nullable()();

  DateTimeColumn get expectedDeliveryDate => dateTime().nullable()();

  TextColumn get latestPregnancyStatus => text().nullable()();

  DateTimeColumn get nextVisitDate => dateTime().nullable()();

  TextColumn get notes => text().nullable()();

  BoolColumn get isPlaceholder => boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
