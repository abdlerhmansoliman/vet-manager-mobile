import 'package:drift/drift.dart';

/// Drift SQLite Table for Clinic Services Catalog (e.g. Wound Dressing, Suture Removal).
@DataClassName('ClinicServiceData')
class ClinicServicesTable extends Table {
  @override
  String get tableName => 'clinic_services';

  TextColumn get id => text()();
  TextColumn get tenantId => text()();
  TextColumn get name => text().withLength(min: 1, max: 191)();
  TextColumn get code => text().nullable()();
  TextColumn get category => text().withDefault(const Constant('other'))();
  RealColumn get defaultPrice => real().withDefault(const Constant(0.0))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get description => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}
