import 'package:drift/drift.dart';
import 'clinical_cases_table.dart';
import 'patients_table.dart';

/// Drift SQLite Table for Scheduled Clinical Care Tasks at Case level.
@DataClassName('ClinicalCareTaskData')
class ClinicalCareTasksTable extends Table {
  @override
  String get tableName => 'clinical_care_tasks';

  TextColumn get id => text()();
  TextColumn get tenantId => text()();
  TextColumn get caseId => text().references(ClinicalCasesTable, #id)();
  TextColumn get patientId => text().references(PatientsTable, #id)();
  TextColumn get clinicServiceId => text().nullable()();
  TextColumn get assignedToUserId => text().nullable()();
  TextColumn get createdByUserId => text().nullable()();
  TextColumn get recurrenceGroupId => text().nullable()();
  TextColumn get recurrence => text().withDefault(const Constant('once'))();
  IntColumn get sequenceNumber => integer().withDefault(const Constant(1))();
  IntColumn get totalOccurrences => integer().withDefault(const Constant(1))();
  TextColumn get title => text().withLength(min: 1, max: 191)();
  TextColumn get category => text().withDefault(const Constant('other'))();
  TextColumn get dueDate => text()(); // YYYY-MM-DD
  TextColumn get dueTime => text().nullable()(); // HH:MM
  RealColumn get unitPrice => real().withDefault(const Constant(0.0))();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get completedAt => dateTime().nullable()();
  TextColumn get completedByUserId => text().nullable()();
  TextColumn get completionNotes => text().nullable()();
  TextColumn get linkedVisitId => text().nullable()();
  DateTimeColumn get skippedAt => dateTime().nullable()();
  TextColumn get skippedByUserId => text().nullable()();
  TextColumn get skipReason => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get reminderSentAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}
