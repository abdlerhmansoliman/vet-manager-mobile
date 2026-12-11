import 'dart:convert';
import 'package:drift/drift.dart';
import '../../../../core/network/api_client.dart';
import '../../../../database/app_database.dart';
import '../../../../database/daos/notification_dao.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';

/// Offline-first [INotificationRepository] backed by Drift [NotificationDao] & REST API.
class NotificationRepositoryImpl implements INotificationRepository {
  final NotificationDao _dao;
  final ApiClient _apiClient;

  NotificationRepositoryImpl({
    required NotificationDao dao,
    required ApiClient apiClient,
  })  : _dao = dao,
        _apiClient = apiClient;

  @override
  Stream<List<NotificationEntity>> watchNotifications({
    required String tenantId,
    required String userId,
  }) {
    return _dao
        .watchNotifications(tenantId: tenantId, userId: userId)
        .map((rows) => rows.map(_mapRowToEntity).toList());
  }

  @override
  Stream<int> watchUnreadCount({
    required String tenantId,
    required String userId,
  }) {
    return _dao.watchUnreadCount(tenantId: tenantId, userId: userId);
  }

  @override
  Future<void> syncPendingReads({
    required String tenantId,
    required String userId,
  }) async {
    final pendingIds = await _dao.getPendingReadSyncIds(
      tenantId: tenantId,
      userId: userId,
    );
    if (pendingIds.isEmpty) return;

    final syncedIds = <String>[];
    for (final id in pendingIds) {
      try {
        await _apiClient.post<dynamic>('/notifications/$id/read');
        syncedIds.add(id);
      } catch (_) {
        // Keep pending for next reconnect
      }
    }

    if (syncedIds.isNotEmpty) {
      await _dao.clearPendingReadSync(syncedIds);
    }
  }

  @override
  Future<void> fetchFromServer({
    required String tenantId,
    required String userId,
    bool unreadOnly = false,
    int page = 1,
  }) async {
    await syncPendingReads(tenantId: tenantId, userId: userId);

    final response = await _apiClient.get<Map<String, dynamic>>(
      '/notifications',
      queryParameters: {
        'page': page,
        'per_page': 50,
        if (unreadOnly) 'unread_only': 1,
      },
    );

    final rawList = response.data?['data'];
    if (rawList is! List) return;

    final companions = <NotificationsTableCompanion>[];
    for (final item in rawList) {
      if (item is Map) {
        final entity = NotificationEntity.fromJson(Map<String, dynamic>.from(item));
        if (entity.id.isEmpty) continue;
        companions.add(_mapEntityToCompanion(
          tenantId: tenantId,
          userId: userId,
          entity: entity,
        ));
      }
    }

    await _dao.upsertAll(companions);
  }

  @override
  Future<NotificationEntity> ingestRealtimeNotification({
    required String tenantId,
    required String userId,
    required Map<String, dynamic> payload,
  }) async {
    final entity = NotificationEntity.fromJson(payload);
    if (entity.id.isNotEmpty) {
      await _dao.upsertNotification(
        _mapEntityToCompanion(
          tenantId: tenantId,
          userId: userId,
          entity: entity,
        ),
      );
    }
    return entity;
  }

  @override
  Future<void> markAsRead(String id) async {
    final now = DateTime.now().toUtc();
    await _dao.markAsReadLocal(id: id, readAt: now, pendingSync: true);

    try {
      await _apiClient.post<dynamic>('/notifications/$id/read');
      await _dao.clearPendingReadSync([id]);
    } catch (_) {
      // Remains pendingReadSync=true for offline sync
    }
  }

  @override
  Future<void> markAllAsRead({
    required String tenantId,
    required String userId,
  }) async {
    final now = DateTime.now().toUtc();
    await _dao.markAllAsReadLocal(
      tenantId: tenantId,
      userId: userId,
      readAt: now,
      pendingSync: true,
    );

    try {
      await _apiClient.post<dynamic>('/notifications/read-all');
      final pendingIds = await _dao.getPendingReadSyncIds(
        tenantId: tenantId,
        userId: userId,
      );
      await _dao.clearPendingReadSync(pendingIds);
    } catch (_) {
      // Remains pendingReadSync=true for offline sync
    }
  }

  @override
  Future<void> markAssignedEntityRead({
    required String tenantId,
    required String userId,
    required String entityType,
    required String entityId,
  }) async {
    final updatedIds = await _dao.markAssignedEntityReadLocal(
      tenantId: tenantId,
      userId: userId,
      entityType: entityType,
      entityId: entityId,
      readAt: DateTime.now().toUtc(),
    );
    if (updatedIds.isEmpty) return;

    final synced = <String>[];
    for (final id in updatedIds) {
      try {
        await _apiClient.post<dynamic>('/notifications/$id/read');
        synced.add(id);
      } catch (_) {}
    }

    if (synced.isNotEmpty) {
      await _dao.clearPendingReadSync(synced);
    }
  }

  NotificationsTableCompanion _mapEntityToCompanion({
    required String tenantId,
    required String userId,
    required NotificationEntity entity,
  }) {
    return NotificationsTableCompanion.insert(
      id: entity.id,
      tenantId: tenantId,
      userId: userId,
      type: entity.type,
      title: entity.title,
      body: entity.body,
      entityType: entity.entityType,
      entityId: entity.entityId,
      metaJson: Value(jsonEncode(entity.meta)),
      readAt: Value(entity.readAt),
      createdAt: entity.createdAt,
      pendingReadSync: const Value(false),
    );
  }

  NotificationEntity _mapRowToEntity(NotificationData row) {
    Map<String, dynamic> decodedMeta = const {};
    if (row.metaJson.isNotEmpty) {
      try {
        final raw = jsonDecode(row.metaJson);
        if (raw is Map) {
          decodedMeta = Map<String, dynamic>.from(raw);
        }
      } catch (_) {}
    }

    return NotificationEntity(
      id: row.id,
      type: row.type,
      title: row.title,
      body: row.body,
      entityType: row.entityType,
      entityId: row.entityId,
      meta: decodedMeta,
      readAt: row.readAt?.toUtc(),
      createdAt: row.createdAt.toUtc(),
    );
  }
}
