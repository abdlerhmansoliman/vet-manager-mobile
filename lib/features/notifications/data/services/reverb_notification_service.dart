import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../../core/config/app_env.dart';
import '../../../../core/network/api_client.dart';

typedef WebSocketChannelFactory = WebSocketChannel Function(Uri uri);

/// Lightweight Pusher v7 / Laravel Reverb WebSocket client for tenant-scoped user notifications.
class ReverbNotificationService {
  final ApiClient _apiClient;
  final WebSocketChannelFactory _channelFactory;
  final Uri Function() _wsUriBuilder;

  final StreamController<Map<String, dynamic>> _notificationController =
      StreamController<Map<String, dynamic>>.broadcast();

  WebSocketChannel? _channel;
  StreamSubscription<dynamic>? _channelSubscription;
  Timer? _reconnectTimer;

  bool _shouldBeConnected = false;
  bool _isDisposed = false;
  int _reconnectAttempts = 0;
  int _connectionEpoch = 0;
  String? _tenantId;
  String? _userId;

  ReverbNotificationService({
    required ApiClient apiClient,
    WebSocketChannelFactory? channelFactory,
    Uri Function()? wsUriBuilder,
  })  : _apiClient = apiClient,
        _channelFactory = channelFactory ?? WebSocketChannel.connect,
        _wsUriBuilder = wsUriBuilder ?? (() => AppEnv.reverbWsUri);

  /// Stream of raw notification payloads received over Reverb.
  Stream<Map<String, dynamic>> get onNotification =>
      _notificationController.stream;

  bool get isConnected => _channel != null && _shouldBeConnected;

  /// Connect and subscribe to `private-tenant.{tenantId}.user.{userId}`.
  Future<void> connect({
    required String tenantId,
    required String userId,
  }) async {
    if (_isDisposed || tenantId.isEmpty || userId.isEmpty) return;

    if (_shouldBeConnected &&
        _tenantId == tenantId &&
        _userId == userId &&
        _channel != null) {
      return;
    }

    await disconnect();
    final epoch = ++_connectionEpoch;
    _tenantId = tenantId;
    _userId = userId;
    _shouldBeConnected = true;
    _reconnectAttempts = 0;

    await _openSocket(epoch);
  }

  Future<void> _openSocket(int epoch) async {
    if (!_shouldBeConnected || _isDisposed || epoch != _connectionEpoch) return;

    try {
      final uri = _wsUriBuilder();
      final channel = _channelFactory(uri);
      _channel = channel;

      await channel.ready;
      if (!_shouldBeConnected || _isDisposed || epoch != _connectionEpoch) {
        try {
          await channel.sink.close();
        } catch (_) {}
        return;
      }

      _channelSubscription = channel.stream.listen(
        (raw) => _handleMessage(raw, epoch),
        onError: (_) => _scheduleReconnect(epoch),
        onDone: () => _scheduleReconnect(epoch),
        cancelOnError: true,
      );
    } catch (_) {
      _scheduleReconnect(epoch);
    }
  }

  Future<void> _handleMessage(dynamic raw, int epoch) async {
    if (raw is! String || raw.isEmpty || epoch != _connectionEpoch) return;

    try {
      final frame = jsonDecode(raw);
      if (frame is! Map) return;

      final event = frame['event']?.toString() ?? '';
      final rawData = frame['data'];

      if (event == 'pusher:ping') {
        _sendFrame({'event': 'pusher:pong', 'data': <String, dynamic>{}});
        return;
      }

      if (event == 'pusher:connection_established') {
        final dataMap = _decodeDataMap(rawData);
        final socketId = dataMap?['socket_id']?.toString() ?? '';
        if (socketId.isNotEmpty) {
          await _authorizeAndSubscribe(socketId, epoch);
        }
        return;
      }

      if (event == 'pusher_internal:subscription_succeeded') {
        _reconnectAttempts = 0;
        return;
      }

      if (event == 'TenantNotificationCreated' ||
          event == '.TenantNotificationCreated') {
        final payload = _decodeDataMap(rawData);
        if (payload != null && !_notificationController.isClosed) {
          _notificationController.add(payload);
        }
      }
    } catch (_) {
      // Ignore malformed WebSocket frames gracefully
    }
  }

  Future<void> _authorizeAndSubscribe(String socketId, int epoch) async {
    final tenantId = _tenantId;
    final userId = _userId;
    if (tenantId == null ||
        userId == null ||
        !_shouldBeConnected ||
        epoch != _connectionEpoch) {
      return;
    }

    final channelName = 'private-tenant.$tenantId.user.$userId';
    try {
      final authResponse = await _apiClient.post<Map<String, dynamic>>(
        '/broadcasting/auth',
        data: {
          'socket_id': socketId,
          'channel_name': channelName,
        },
      );

      final authSignature = authResponse.data?['auth']?.toString() ?? '';
      if (authSignature.isEmpty ||
          !_shouldBeConnected ||
          epoch != _connectionEpoch) {
        return;
      }

      _sendFrame({
        'event': 'pusher:subscribe',
        'data': {
          'channel': channelName,
          'auth': authSignature,
        },
      });
    } catch (_) {
      _scheduleReconnect(epoch);
    }
  }

  void _sendFrame(Map<String, dynamic> frame) {
    try {
      _channel?.sink.add(jsonEncode(frame));
    } catch (_) {}
  }

  Map<String, dynamic>? _decodeDataMap(dynamic rawData) {
    if (rawData is Map<String, dynamic>) return rawData;
    if (rawData is Map) return Map<String, dynamic>.from(rawData);
    if (rawData is String && rawData.isNotEmpty) {
      final decoded = jsonDecode(rawData);
      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }
    }
    return null;
  }

  void _scheduleReconnect(int epoch) {
    if (epoch != _connectionEpoch) return;

    _channelSubscription?.cancel();
    _channelSubscription = null;
    try {
      _channel?.sink.close();
    } catch (_) {}
    _channel = null;

    if (!_shouldBeConnected || _isDisposed) return;

    _reconnectTimer?.cancel();
    final delaySeconds = [2, 4, 8, 16, 30]
        [_reconnectAttempts.clamp(0, 4)];
    _reconnectAttempts++;

    _reconnectTimer = Timer(Duration(seconds: delaySeconds), () {
      if (_shouldBeConnected && !_isDisposed && epoch == _connectionEpoch) {
        _openSocket(epoch);
      }
    });
  }

  /// Close active WebSocket connection and stop reconnection attempts.
  Future<void> disconnect() async {
    _connectionEpoch++;
    _shouldBeConnected = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    await _channelSubscription?.cancel();
    _channelSubscription = null;
    try {
      await _channel?.sink.close();
    } catch (_) {}
    _channel = null;
  }

  Future<void> dispose() async {
    _isDisposed = true;
    await disconnect();
    await _notificationController.close();
  }
}
