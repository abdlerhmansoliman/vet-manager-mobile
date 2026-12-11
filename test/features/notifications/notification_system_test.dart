import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'package:bloc_test/bloc_test.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sqlite3/open.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:vet_manager_mobile/core/network/api_client.dart';
import 'package:vet_manager_mobile/core/storage/secure_storage_service.dart';
import 'package:vet_manager_mobile/database/app_database.dart';
import 'package:vet_manager_mobile/features/clinical_cases/data/repositories/case_repository_impl.dart';
import 'package:vet_manager_mobile/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:vet_manager_mobile/features/notifications/data/services/reverb_notification_service.dart';
import 'package:vet_manager_mobile/features/notifications/data/services/unsigned_visit_reminder_service.dart';
import 'package:vet_manager_mobile/features/notifications/domain/entities/notification_entity.dart';
import 'package:vet_manager_mobile/features/notifications/domain/repositories/notification_repository.dart';
import 'package:vet_manager_mobile/features/notifications/presentation/cubit/notification_cubit.dart';
import 'package:vet_manager_mobile/features/notifications/presentation/cubit/notification_state.dart';
import 'package:vet_manager_mobile/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:vet_manager_mobile/features/notifications/presentation/widgets/notification_bell_button.dart';
import 'package:vet_manager_mobile/features/settings/data/clinic_settings_repository.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

class MockSecureStorageService extends Mock implements ISecureStorageService {}

class MockApiClient extends Mock implements ApiClient {}

class MockNotificationRepository extends Mock implements INotificationRepository {}

class MockNotificationCubit extends MockCubit<NotificationState>
    implements NotificationCubit {}

class FakeLocalNotificationDriver implements ILocalNotificationDriver {
  bool initialized = false;
  final Map<int, ({String title, String body, DateTime scheduledAt, String? payload})>
      scheduled = {};
  final List<int> cancelledIds = [];

  @override
  Future<void> initialize({void Function(String? payload)? onNotificationTap}) async {
    initialized = true;
  }

  @override
  Future<void> scheduleAt({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
    String? payload,
  }) async {
    scheduled[id] = (
      title: title,
      body: body,
      scheduledAt: scheduledAt,
      payload: payload,
    );
  }

  @override
  Future<void> cancel(int id) async {
    scheduled.remove(id);
    cancelledIds.add(id);
  }
}

class FakeWebSocketSink implements WebSocketSink {
  final StreamController<dynamic> outgoing;

  FakeWebSocketSink(this.outgoing);

  @override
  void add(dynamic data) => outgoing.add(data);

  @override
  void addError(Object error, [StackTrace? stackTrace]) =>
      outgoing.addError(error, stackTrace);

  @override
  Future<void> addStream(Stream<dynamic> stream) => outgoing.addStream(stream);

  @override
  Future<void> close([int? closeCode, String? closeReason]) async {
    if (!outgoing.isClosed) {
      unawaited(outgoing.close());
    }
  }

  @override
  Future<void> get done => outgoing.done;
}

class FakeWebSocketChannel extends Fake implements WebSocketChannel {
  final StreamController<dynamic> incoming = StreamController<dynamic>.broadcast();
  final StreamController<dynamic> outgoing = StreamController<dynamic>.broadcast();
  late final FakeWebSocketSink _sink = FakeWebSocketSink(outgoing);

  @override
  int? get closeCode => null;

  @override
  String? get closeReason => null;

  @override
  String? get protocol => null;

  @override
  Future<void> get ready => Future.value();

  @override
  WebSocketSink get sink => _sink;

  @override
  Stream<dynamic> get stream => incoming.stream;
}

void main() {
  late AppDatabase db;
  late MockSecureStorageService mockStorage;
  late MockApiClient mockApiClient;

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  setUp(() async {
    mockStorage = MockSecureStorageService();
    mockApiClient = MockApiClient();
    when(() => mockStorage.getTenantId()).thenAnswer((_) async => 'tenant-1');
    when(() => mockStorage.read(any())).thenAnswer((_) async => null);
    when(() => mockStorage.write(any(), any())).thenAnswer((_) async {});
  });

  group('NotificationDao & NotificationRepositoryImpl', () {
    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
    });

    tearDown(() async {
      await db.close();
    });
    test('upserts, watches unread count, preserves offline pendingReadSync, and syncs on fetch', () async {
      final repo = NotificationRepositoryImpl(
        dao: db.notificationDao,
        apiClient: mockApiClient,
      );

      final now = DateTime.now().toUtc();
      when(
        () => mockApiClient.get<Map<String, dynamic>>(
          '/notifications',
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(path: '/notifications'),
            data: {
              'data': [
                {
                  'id': 'notif-1',
                  'type': 'case_assigned',
                  'title': 'إسناد حالة جديدة',
                  'body': 'تم إسناد الحالة C-001 إليك',
                  'entity_type': 'case',
                  'entity_id': 'case-1',
                  'meta': {
                    'translations': {
                      'en': {'title': 'New Case Assigned', 'body': 'Case C-001 assigned to you'},
                      'ar': {'title': 'إسناد حالة جديدة', 'body': 'تم إسناد الحالة C-001 إليك'},
                    },
                  },
                  'read_at': null,
                  'created_at': now.toIso8601String(),
                },
              ],
            },
          ));

      await repo.fetchFromServer(tenantId: 'tenant-1', userId: 'user-1');

      var items = await repo.watchNotifications(tenantId: 'tenant-1', userId: 'user-1').first;
      expect(items.length, 1);
      expect(items.first.isRead, isFalse);
      expect(items.first.localizedTitle('en'), 'New Case Assigned');
      expect(items.first.localizedTitle('ar'), 'إسناد حالة جديدة');

      // Mark read while offline (POST fails)
      when(() => mockApiClient.post<dynamic>('/notifications/notif-1/read'))
          .thenThrow(DioException(requestOptions: RequestOptions(path: '/notifications/notif-1/read')));

      await repo.markAsRead('notif-1');
      final unreadAfterLocalRead =
          await repo.watchUnreadCount(tenantId: 'tenant-1', userId: 'user-1').first;
      expect(unreadAfterLocalRead, 0);

      // Even if server still returns read_at: null before sync succeeds, pendingReadSync preserves read state,
      // and syncPendingReads retries POST
      when(() => mockApiClient.post<dynamic>('/notifications/notif-1/read'))
          .thenAnswer((_) async => Response(
                requestOptions: RequestOptions(path: '/notifications/notif-1/read'),
                statusCode: 200,
              ));

      await repo.fetchFromServer(tenantId: 'tenant-1', userId: 'user-1');
      verify(() => mockApiClient.post<dynamic>('/notifications/notif-1/read')).called(2);

      final pendingAfterSync = await db.notificationDao.getPendingReadSyncIds(
        tenantId: 'tenant-1',
        userId: 'user-1',
      );
      expect(pendingAfterSync, isEmpty);
    });

    test('auto-marks case_assigned notifications as read when opening case directly', () async {
      final repo = NotificationRepositoryImpl(
        dao: db.notificationDao,
        apiClient: mockApiClient,
      );

      await repo.ingestRealtimeNotification(
        tenantId: 'tenant-1',
        userId: 'user-1',
        payload: {
          'id': 'notif-case-1',
          'type': 'case_assigned',
          'title': 'Assigned',
          'body': 'Case assigned',
          'entity_type': 'case',
          'entity_id': 'case-42',
          'created_at': DateTime.now().toUtc().toIso8601String(),
        },
      );

      when(() => mockApiClient.post<dynamic>('/notifications/notif-case-1/read'))
          .thenAnswer((_) async => Response(
                requestOptions: RequestOptions(path: '/notifications/notif-case-1/read'),
                statusCode: 200,
              ));

      await repo.markAssignedEntityRead(
        tenantId: 'tenant-1',
        userId: 'user-1',
        entityType: 'case',
        entityId: 'case-42',
      );

      final unread = await repo.watchUnreadCount(tenantId: 'tenant-1', userId: 'user-1').first;
      expect(unread, 0);
      verify(() => mockApiClient.post<dynamic>('/notifications/notif-case-1/read')).called(1);
    });
  });

  group('ReverbNotificationService', () {
    test('completes Pusher v7 auth handshake, subscribes to private tenant user channel, and emits events', () async {
      final fakeChannel = FakeWebSocketChannel();
      final sentFrames = <Map<String, dynamic>>[];
      fakeChannel.outgoing.stream.listen((raw) {
        if (raw is String) {
          sentFrames.add(Map<String, dynamic>.from(jsonDecode(raw) as Map));
        }
      });

      when(
        () => mockApiClient.post<Map<String, dynamic>>(
          '/broadcasting/auth',
          data: any<dynamic>(named: 'data'),
        ),
      ).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(path: '/broadcasting/auth'),
            data: {'auth': 'vetmanager-reverb-key:signed-token'},
          ));

      final service = ReverbNotificationService(
        apiClient: mockApiClient,
        channelFactory: (_) => fakeChannel,
        wsUriBuilder: () => Uri.parse('ws://localhost:8080/app/vetmanager-reverb-key'),
      );

      final received = <Map<String, dynamic>>[];
      final sub = service.onNotification.listen(received.add);

      await service.connect(tenantId: 'tenant-abc', userId: 'user-xyz');

      // 1. Simulate Reverb connection_established
      fakeChannel.incoming.add(jsonEncode({
        'event': 'pusher:connection_established',
        'data': jsonEncode({'socket_id': '999.111'}),
      }));

      await Future<void>.delayed(const Duration(milliseconds: 20));

      verify(
        () => mockApiClient.post<Map<String, dynamic>>(
          '/broadcasting/auth',
          data: {
            'socket_id': '999.111',
            'channel_name': 'private-tenant.tenant-abc.user.user-xyz',
          },
        ),
      ).called(1);

      expect(
        sentFrames.any(
          (f) =>
              f['event'] == 'pusher:subscribe' &&
              (f['data'] as Map)['channel'] == 'private-tenant.tenant-abc.user.user-xyz' &&
              (f['data'] as Map)['auth'] == 'vetmanager-reverb-key:signed-token',
        ),
        isTrue,
      );

      // 2. Simulate TenantNotificationCreated broadcast frame
      fakeChannel.incoming.add(jsonEncode({
        'event': 'TenantNotificationCreated',
        'channel': 'private-tenant.tenant-abc.user.user-xyz',
        'data': jsonEncode({
          'id': 'notif-live-1',
          'type': 'low_stock',
          'title': 'تنبيه انخفاض المخزون',
          'body': 'Amoxicillin low',
          'entity_type': 'inventory_product',
          'entity_id': 'prod-1',
        }),
      }));

      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(received.length, 1);
      expect(received.first['id'], 'notif-live-1');
      expect(received.first['type'], 'low_stock');

      await sub.cancel();
      await service.dispose();
    });
  });

  group('UnsignedVisitReminderService + CaseRepositoryImpl', () {
    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
    });

    tearDown(() async {
      await db.close();
    });
    test('schedules 24h local reminder on startVisit and cancels it immediately on signVisit', () async {
      final now = DateTime.now().toUtc();
      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'c1',
              tenantId: 'tenant-1',
              name: 'Client 1',
              phonePrimary: '0100',
              createdAt: now,
              updatedAt: now,
            ),
          );
      await db.into(db.patientsTable).insert(
            PatientsTableCompanion.insert(
              id: 'p1',
              tenantId: 'tenant-1',
              clientId: 'c1',
              nameOrTag: 'Storm',
              species: 'equine',
              gender: const Value('male'),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await db.into(db.clinicalCasesTable).insert(
            ClinicalCasesTableCompanion.insert(
              id: 'case-1',
              tenantId: 'tenant-1',
              caseNumber: 'C-001',
              patientId: 'p1',
              primaryVeterinarianId: 'user-1',
              chiefComplaint: 'Colic',
              admittedAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

      final fakeDriver = FakeLocalNotificationDriver();
      final reminderService = UnsignedVisitReminderService(driver: fakeDriver);
      final caseRepo = CaseRepositoryImpl(
        dao: db.clinicalCaseDao,
        storageService: mockStorage,
        apiClient: mockApiClient,
        reminderService: reminderService,
      );

      final visit = await caseRepo.startVisit(
        caseId: 'case-1',
        patientId: 'p1',
        veterinarianId: 'user-1',
        veterinarianName: 'Dr. Ali',
        title: 'Initial Farm Visit',
      );

      final expectedNotifId = UnsignedVisitReminderService.notificationIdForVisit(visit.id);
      expect(fakeDriver.scheduled.containsKey(expectedNotifId), isTrue);
      final scheduledItem = fakeDriver.scheduled[expectedNotifId]!;
      expect(
        scheduledItem.scheduledAt.difference(visit.createdAt.toLocal()).inHours,
        24,
      );

      await caseRepo.signVisit(visitId: visit.id, signedBy: 'Dr. Ali');
      expect(fakeDriver.scheduled.containsKey(expectedNotifId), isFalse);
      expect(fakeDriver.cancelledIds, contains(expectedNotifId));
    });
  });

  group('ClinicSettingsRepository', () {
    test('fetches and updates low_stock_threshold via PATCH /clinic/settings', () async {
      final repo = ClinicSettingsRepository(
        apiClient: mockApiClient,
        storageService: mockStorage,
      );

      when(
        () => mockApiClient.patch<Map<String, dynamic>>(
          '/clinic/settings',
          data: {'low_stock_threshold': '2.5000'},
        ),
      ).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(path: '/clinic/settings'),
            data: {
              'data': {
                'low_stock_threshold': '2.5000',
                'notify_on_low_stock': true,
              },
            },
          ));

      final updated = await repo.updateLowStockThreshold('2.5000');
      expect(updated.lowStockThreshold, '2.5000');
      verify(() => mockStorage.write('clinic_low_stock_threshold', '2.5000')).called(1);
    });
  });

  group('NotificationCubit & Widgets: NotificationBellButton & NotificationsScreen', () {
    test('NotificationCubit orchestrates Drift streams, Reverb banner, and markAllAsRead', () async {
      final mockRepo = MockNotificationRepository();
      final sampleItem = NotificationEntity(
        id: 'n-cubit-1',
        type: 'low_stock',
        title: 'تنبيه انخفاض المخزون',
        body: 'رصيد Amoxicillin منخفض',
        entityType: 'inventory_product',
        entityId: 'prod-99',
        meta: const {
          'translations': {
            'en': {'title': 'Low Stock Alert', 'body': 'Amoxicillin is low'},
            'ar': {'title': 'تنبيه انخفاض المخزون', 'body': 'رصيد Amoxicillin منخفض'},
          },
        },
        readAt: null,
        createdAt: DateTime.now().toUtc(),
      );

      final itemsController = StreamController<List<NotificationEntity>>.broadcast();
      final unreadController = StreamController<int>.broadcast();

      when(() => mockRepo.watchNotifications(tenantId: 'tenant-1', userId: 'user-1'))
          .thenAnswer((_) => itemsController.stream);
      when(() => mockRepo.watchUnreadCount(tenantId: 'tenant-1', userId: 'user-1'))
          .thenAnswer((_) => unreadController.stream);
      when(() => mockRepo.fetchFromServer(tenantId: 'tenant-1', userId: 'user-1'))
          .thenAnswer((_) async {
        itemsController.add([sampleItem]);
        unreadController.add(1);
      });
      when(() => mockRepo.markAllAsRead(tenantId: 'tenant-1', userId: 'user-1'))
          .thenAnswer((_) async {
        itemsController.add([sampleItem.copyWith(readAt: DateTime.now().toUtc())]);
        unreadController.add(0);
      });

      final reverb = ReverbNotificationService(
        apiClient: mockApiClient,
        channelFactory: (_) => FakeWebSocketChannel(),
      );

      final cubit = NotificationCubit(
        repository: mockRepo,
        reverbService: reverb,
      );

      await cubit.startSession(tenantId: 'tenant-1', userId: 'user-1', localeCode: 'ar');
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(cubit.state.unreadCount, 1);
      expect(cubit.state.notifications.length, 1);

      await cubit.markAllAsRead();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(cubit.state.unreadCount, 0);

      await cubit.close();
      await reverb.dispose();
      await itemsController.close();
      await unreadController.close();
    });

    testWidgets(
      'renders live unread badge and localized Arabic notifications inbox',
      timeout: const Timeout(Duration(seconds: 20)),
      (tester) async {
        final mockCubit = MockNotificationCubit();
        final sampleItem = NotificationEntity(
          id: 'n-widget-1',
          type: 'low_stock',
          title: 'تنبيه انخفاض المخزون',
          body: 'رصيد Amoxicillin منخفض',
          entityType: 'inventory_product',
          entityId: 'prod-99',
          meta: const {
            'remaining_stock': '3.0000',
            'threshold': '5.0000',
            'base_unit': 'ml',
            'translations': {
              'en': {'title': 'Low Stock Alert', 'body': 'Amoxicillin is low'},
              'ar': {'title': 'تنبيه انخفاض المخزون', 'body': 'رصيد Amoxicillin منخفض'},
            },
          },
          readAt: null,
          createdAt: DateTime.now().toUtc(),
        );

        final stateController = StreamController<NotificationState>.broadcast();
        final initialState = NotificationState(
          notifications: [sampleItem],
          unreadCount: 1,
        );

        whenListen(mockCubit, stateController.stream, initialState: initialState);
        when(() => mockCubit.markAllAsRead()).thenAnswer((_) async {
          stateController.add(
            NotificationState(
              notifications: [sampleItem.copyWith(readAt: DateTime.now().toUtc())],
              unreadCount: 0,
            ),
          );
        });

        await tester.pumpWidget(
          BlocProvider<NotificationCubit>.value(
            value: mockCubit,
            child: MaterialApp(
              locale: const Locale('ar'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: Scaffold(
                appBar: AppBar(actions: const [NotificationBellButton()]),
                body: NotificationsScreen(cubit: mockCubit),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('notification_unread_badge')), findsOneWidget);
        expect(find.text('1'), findsOneWidget);
        expect(find.text('تنبيه انخفاض المخزون'), findsOneWidget);
        expect(find.text('رصيد Amoxicillin منخفض'), findsOneWidget);

        await tester.tap(find.byKey(const Key('mark_all_notifications_read_button')));
        await tester.pumpAndSettle();

        verify(() => mockCubit.markAllAsRead()).called(1);
        expect(find.byKey(const Key('notification_unread_badge')), findsNothing);

        await stateController.close();
      },
    );
  });
}
