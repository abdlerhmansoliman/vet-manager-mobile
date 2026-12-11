import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/notifications_table.dart';

part 'notification_dao.g.dart';

/// Data Access Object for tenant-isolated offline notifications.
@DriftAccessor(tables: [NotificationsTable])
class NotificationDao extends DatabaseAccessor<AppDatabase>
    with _$NotificationDaoMixin {
  NotificationDao(super.db);

  /// Watch all notifications for a user within a tenant, newest first.
  Stream<List<NotificationData>> watchNotifications({
    required String tenantId,
    required String userId,
  }) {
    final query = select(notificationsTable)
      ..where(
        (n) => n.tenantId.equals(tenantId) & n.userId.equals(userId),
      )
      ..orderBy([
        (n) => OrderingTerm(expression: n.createdAt, mode: OrderingMode.desc),
      ]);
    return query.watch();
  }

  /// Watch live unread notification count for a user within a tenant.
  Stream<int> watchUnreadCount({
    required String tenantId,
    required String userId,
  }) {
    final query = select(notificationsTable)
      ..where(
        (n) =>
            n.tenantId.equals(tenantId) &
            n.userId.equals(userId) &
            n.readAt.isNull(),
      );
    return query.watch().map((rows) => rows.length);
  }

  /// Upsert a single notification while preserving any un-synced local read state.
  Future<void> upsertNotification(NotificationsTableCompanion entry) async {
    await upsertAll([entry]);
  }

  /// Upsert multiple notifications atomically while preserving un-synced local read state.
  Future<void> upsertAll(List<NotificationsTableCompanion> entries) async {
    if (entries.isEmpty) return;

    await transaction(() async {
      final ids = entries
          .where((e) => e.id.present)
          .map((e) => e.id.value)
          .toList();

      final existingMap = <String, NotificationData>{};
      if (ids.isNotEmpty) {
        final existingRows = await (select(notificationsTable)
              ..where((n) => n.id.isIn(ids)))
            .get();
        for (final row in existingRows) {
          existingMap[row.id] = row;
        }
      }

      for (final entry in entries) {
        final id = entry.id.present ? entry.id.value : null;
        final existing = id != null ? existingMap[id] : null;

        if (existing != null && existing.pendingReadSync) {
          final merged = entry.copyWith(
            readAt: Value(existing.readAt),
            pendingReadSync: const Value(true),
          );
          await into(notificationsTable).insertOnConflictUpdate(merged);
        } else {
          await into(notificationsTable).insertOnConflictUpdate(entry);
        }
      }
    });
  }

  /// Mark a single notification as read locally.
  Future<void> markAsReadLocal({
    required String id,
    required DateTime readAt,
    required bool pendingSync,
  }) async {
    await (update(notificationsTable)..where((n) => n.id.equals(id))).write(
      NotificationsTableCompanion(
        readAt: Value(readAt),
        pendingReadSync: Value(pendingSync),
      ),
    );
  }

  /// Mark all unread notifications for a user/tenant as read locally.
  Future<void> markAllAsReadLocal({
    required String tenantId,
    required String userId,
    required DateTime readAt,
    required bool pendingSync,
  }) async {
    await (update(notificationsTable)
          ..where(
            (n) =>
                n.tenantId.equals(tenantId) &
                n.userId.equals(userId) &
                n.readAt.isNull(),
          ))
        .write(
      NotificationsTableCompanion(
        readAt: Value(readAt),
        pendingReadSync: Value(pendingSync),
      ),
    );
  }

  /// Mark unread assignment notifications for a specific case/patient as read.
  /// Returns the IDs of notifications that were updated.
  Future<List<String>> markAssignedEntityReadLocal({
    required String tenantId,
    required String userId,
    required String entityType,
    required String entityId,
    required DateTime readAt,
  }) async {
    final matching = await (select(notificationsTable)
          ..where(
            (n) =>
                n.tenantId.equals(tenantId) &
                n.userId.equals(userId) &
                n.entityType.equals(entityType) &
                n.entityId.equals(entityId) &
                n.type.isIn(['case_assigned', 'patient_assigned']) &
                n.readAt.isNull(),
          ))
        .get();

    if (matching.isEmpty) return const [];

    final ids = matching.map((n) => n.id).toList();
    await (update(notificationsTable)..where((n) => n.id.isIn(ids))).write(
      NotificationsTableCompanion(
        readAt: Value(readAt),
        pendingReadSync: const Value(true),
      ),
    );

    return ids;
  }

  /// Fetch notification IDs whose local read state has not yet synced to the server.
  Future<List<String>> getPendingReadSyncIds({
    required String tenantId,
    required String userId,
  }) async {
    final rows = await (select(notificationsTable)
          ..where(
            (n) =>
                n.tenantId.equals(tenantId) &
                n.userId.equals(userId) &
                n.pendingReadSync.equals(true),
          ))
        .get();
    return rows.map((r) => r.id).toList();
  }

  /// Clear pendingReadSync flag for synced notification IDs.
  Future<void> clearPendingReadSync(List<String> ids) async {
    if (ids.isEmpty) return;
    await (update(notificationsTable)..where((n) => n.id.isIn(ids))).write(
      const NotificationsTableCompanion(
        pendingReadSync: Value(false),
      ),
    );
  }
}
