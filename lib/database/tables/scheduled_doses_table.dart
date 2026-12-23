import 'package:drift/drift.dart';

/// Drift SQLite Table for Scheduled Doses belonging to a Medication Order.
@DataClassName('ScheduledDoseData')
class ScheduledDosesTable extends Table {
  @override
  String get tableName => 'scheduled_doses';

  TextColumn get id => text()();
  TextColumn get tenantId => text()();
  TextColumn get medicationOrderId => text()();
  TextColumn get caseId => text()();
  TextColumn get patientId => text()();
  TextColumn get productId => text()();
  IntColumn get sequenceNumber => integer()();
  DateTimeColumn get scheduledAt => dateTime()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get doseAdministrationId => text().nullable()();
  DateTimeColumn get administeredAt => dateTime().nullable()();
  TextColumn get administeredByUserId => text().nullable()();
  TextColumn get administeredByName => text().nullable()();
  DateTimeColumn get skippedAt => dateTime().nullable()();
  TextColumn get skippedByUserId => text().nullable()();
  TextColumn get skippedByName => text().nullable()();
  TextColumn get skipReason => text().nullable()();
  DateTimeColumn get reminderSentAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}
