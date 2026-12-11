import '../entities/notification_entity.dart';

/// Contract for tenant-isolated offline-first notification persistence & sync.
abstract class INotificationRepository {
  Stream<List<NotificationEntity>> watchNotifications({
    required String tenantId,
    required String userId,
  });

  Stream<int> watchUnreadCount({
    required String tenantId,
    required String userId,
  });

  Future<void> syncPendingReads({
    required String tenantId,
    required String userId,
  });

  Future<void> fetchFromServer({
    required String tenantId,
    required String userId,
    bool unreadOnly = false,
    int page = 1,
  });

  Future<NotificationEntity> ingestRealtimeNotification({
    required String tenantId,
    required String userId,
    required Map<String, dynamic> payload,
  });

  Future<void> markAsRead(String id);

  Future<void> markAllAsRead({
    required String tenantId,
    required String userId,
  });

  Future<void> markAssignedEntityRead({
    required String tenantId,
    required String userId,
    required String entityType,
    required String entityId,
  });
}
