import 'package:drift/drift.dart';
import 'reproductive_cases_table.dart';

/// Drift SQLite Table for Reproductive Visits (Level 3 Parallel Track).
@DataClassName('ReproductiveVisitData')
class ReproductiveVisitsTable extends Table {
  @override
  String get tableName => 'reproductive_visits';

  TextColumn get id => text()();

  TextColumn get tenantId => text()();

  TextColumn get reproductiveCaseId => text().references(ReproductiveCasesTable, #id)();

  IntColumn get visitNumber => integer().withDefault(const Constant(1))();

  DateTimeColumn get visitDate => dateTime()();

  TextColumn get vetId => text().nullable()();

  TextColumn get pregnancyCheck => text().nullable()();

  TextColumn get rightOvary => text().nullable()();

  TextColumn get leftOvary => text().nullable()();

  TextColumn get uterineEdema => text().nullable()();

  /// JSON array string of CervixState values
  TextColumn get cervix => text().nullable()();

  TextColumn get uterineTone => text().nullable()();

  TextColumn get uterus => text().nullable()();

  /// JSON array string of InseminationTimeAdvice values
  TextColumn get inseminationTimeAdvice => text().nullable()();

  TextColumn get medicationsNotes => text().nullable()();

  TextColumn get notes => text().nullable()();

  DateTimeColumn get nextVisitDate => dateTime().nullable()();

  BoolColumn get isSigned => boolean().withDefault(const Constant(false))();

  DateTimeColumn get signedAt => dateTime().nullable()();

  TextColumn get signedBy => text().nullable()();

  BoolColumn get isPlaceholder => boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}
