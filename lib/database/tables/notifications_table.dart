import 'package:drift/drift.dart';

/// Drift SQLite Table for Tenant-Scoped Offline Notification Inbox.
@DataClassName('NotificationData')
class NotificationsTable extends Table {
  @override
  String get tableName => 'notifications';

  /// Notification UUID (matches Laravel DatabaseNotification id)
  TextColumn get id => text()();

  /// Active practice tenant isolation identifier
  TextColumn get tenantId => text()();

  /// Recipient staff user UUID
  TextColumn get userId => text()();

  /// Notification type: case_assigned, patient_assigned, sync_mutation_rejected, low_stock, negative_stock, batch_expiring_soon
  TextColumn get type => text()();

  /// Default localized title
  TextColumn get title => text()();

  /// Default localized body
  TextColumn get body => text()();

  /// Target entity type: case, patient, sync_log, inventory_product, inventory_batch
  TextColumn get entityType => text()();

  /// Target entity UUID or identifier
  TextColumn get entityId => text()();

  /// JSON-encoded metadata including multilingual translations
  TextColumn get metaJson => text().withDefault(const Constant('{}'))();

  /// Timestamp when marked as read (null = unread)
  DateTimeColumn get readAt => dateTime().nullable()();

  /// Creation timestamp
  DateTimeColumn get createdAt => dateTime()();

  /// Whether a local offline read needs to be pushed to the server
  BoolColumn get pendingReadSync => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
