import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../database/app_database.dart';
import '../../data/services/reverb_notification_service.dart';
import '../../data/services/unsigned_visit_reminder_service.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import 'notification_state.dart';

/// Orchestrates offline Drift notification inbox, Reverb live stream, and 24h local visit reminders.
class NotificationCubit extends Cubit<NotificationState> {
  final INotificationRepository _repository;
  final ReverbNotificationService _reverbService;
  final UnsignedVisitReminderService? _reminderService;
  final AppDatabase? _db;

  StreamSubscription<List<NotificationEntity>>? _listSub;
  StreamSubscription<int>? _unreadSub;
  StreamSubscription<Map<String, dynamic>>? _reverbSub;
  Timer? _bannerTimer;

  String? _tenantId;
  String? _userId;
  String _localeCode = 'en';

  NotificationCubit({
    required INotificationRepository repository,
    required ReverbNotificationService reverbService,
    UnsignedVisitReminderService? reminderService,
    AppDatabase? db,
  })  : _repository = repository,
        _reverbService = reverbService,
        _reminderService = reminderService,
        _db = db,
        super(const NotificationState());

  String? get activeTenantId => _tenantId;
  String? get activeUserId => _userId;

  Future<void> startSession({
    required String tenantId,
    required String userId,
    String localeCode = 'en',
  }) async {
    if (tenantId.isEmpty || userId.isEmpty) return;
    _localeCode = localeCode;

    if (_tenantId == tenantId && _userId == userId && _listSub != null) {
      await _reverbService.connect(tenantId: tenantId, userId: userId);
      await refresh();
      return;
    }

    await stopSession();
    _tenantId = tenantId;
    _userId = userId;

    _listSub = _repository
        .watchNotifications(tenantId: tenantId, userId: userId)
        .listen((items) {
      if (!isClosed) {
        emit(state.copyWith(notifications: items));
      }
    });

    _unreadSub = _repository
        .watchUnreadCount(tenantId: tenantId, userId: userId)
        .listen((count) {
      if (!isClosed) {
        emit(state.copyWith(unreadCount: count));
      }
    });

    _reverbSub = _reverbService.onNotification.listen((payload) async {
      final activeTenant = _tenantId;
      final activeUser = _userId;
      if (activeTenant == null || activeUser == null || isClosed) return;

      final entity = await _repository.ingestRealtimeNotification(
        tenantId: activeTenant,
        userId: activeUser,
        payload: payload,
      );

      if (!isClosed && entity.id.isNotEmpty) {
        _bannerTimer?.cancel();
        emit(state.copyWith(latestBanner: entity));
        _bannerTimer = Timer(const Duration(seconds: 6), dismissBanner);
      }
    });

    await _reverbService.connect(tenantId: tenantId, userId: userId);
    await refresh();

    if (_db != null && _reminderService != null) {
      await _reminderService.initialize();
      await _reminderService.reconcileUnsignedVisits(
        db: _db,
        tenantId: tenantId,
        userId: userId,
        localeCode: _localeCode,
      );
    }
  }

  Future<void> stopSession() async {
    _bannerTimer?.cancel();
    _bannerTimer = null;
    await _listSub?.cancel();
    await _unreadSub?.cancel();
    await _reverbSub?.cancel();
    _listSub = null;
    _unreadSub = null;
    _reverbSub = null;
    _tenantId = null;
    _userId = null;
    await _reverbService.disconnect();
    if (!isClosed) {
      emit(const NotificationState());
    }
  }

  Future<void> refresh() async {
    final tenantId = _tenantId;
    final userId = _userId;
    if (tenantId == null || userId == null || isClosed) return;

    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      await _repository.fetchFromServer(tenantId: tenantId, userId: userId);
      if (!isClosed) {
        emit(state.copyWith(isLoading: false));
      }
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      }
    }
  }

  Future<void> onAppResumed() async {
    final tenantId = _tenantId;
    final userId = _userId;
    if (tenantId == null || userId == null) return;
    await _reverbService.connect(tenantId: tenantId, userId: userId);
    await refresh();
  }

  Future<void> onAppPaused() async {
    await _reverbService.disconnect();
  }

  Future<void> onNetworkReconnected() async {
    final tenantId = _tenantId;
    final userId = _userId;
    if (tenantId == null || userId == null) return;
    await _reverbService.connect(tenantId: tenantId, userId: userId);
    await refresh();
  }

  Future<void> markAsRead(String id) async {
    await _repository.markAsRead(id);
  }

  Future<void> markAllAsRead() async {
    final tenantId = _tenantId;
    final userId = _userId;
    if (tenantId == null || userId == null) return;
    await _repository.markAllAsRead(tenantId: tenantId, userId: userId);
  }

  Future<void> markAssignedEntityRead({
    required String entityType,
    required String entityId,
  }) async {
    final tenantId = _tenantId;
    final userId = _userId;
    if (tenantId == null || userId == null) return;
    await _repository.markAssignedEntityRead(
      tenantId: tenantId,
      userId: userId,
      entityType: entityType,
      entityId: entityId,
    );
  }

  void dismissBanner() {
    _bannerTimer?.cancel();
    _bannerTimer = null;
    if (!isClosed && state.latestBanner != null) {
      emit(state.copyWith(clearBanner: true));
    }
  }

  @override
  Future<void> close() async {
    await stopSession();
    return super.close();
  }
}
