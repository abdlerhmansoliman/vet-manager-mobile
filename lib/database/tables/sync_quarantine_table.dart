import 'package:drift/drift.dart';

/// Drift SQLite Table for quarantined or rejected synchronization deltas.
@DataClassName('SyncQuarantineData')
class SyncQuarantineTable extends Table {
  @override
  String get tableName => 'sync_quarantine';

  /// Primary UUID identifier for quarantine record
  TextColumn get id => text()();

  /// Practice tenant isolation identifier
  TextColumn get tenantId => text()();

  /// Type of entity quarantined (e.g. 'dose_administrations')
  TextColumn get entityType => text()();

  /// Target entity identifier
  TextColumn get entityId => text()();

  /// Forensic classification reason for quarantine or rejection
  TextColumn get reason => text()();

  /// Whether the payload is eligible for automatic out-of-order recovery
  BoolColumn get isRetryable => boolean()();

  /// Raw snapshot of incoming payload JSON
  TextColumn get payload => text().nullable()();

  /// Number of ingestion attempts recorded for this quarantined item
  IntColumn get attempts => integer().withDefault(const Constant(1))();

  /// Timestamp when the item was first quarantined
  DateTimeColumn get firstSeenAt => dateTime()();

  /// Timestamp when the item was most recently seen or retried
  DateTimeColumn get lastSeenAt => dateTime()();

  /// Record creation timestamp
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
        {tenantId, entityType, entityId},
      ];
}
