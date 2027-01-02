import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sqlite3/open.dart';
import 'package:vet_manager_mobile/core/errors/app_exceptions.dart';
import 'package:vet_manager_mobile/core/network/api_client.dart';
import 'package:vet_manager_mobile/core/storage/secure_storage_service.dart';
import 'package:vet_manager_mobile/database/app_database.dart';
import 'package:vet_manager_mobile/features/clients_patients/domain/entities/patient_entity.dart';
import 'package:vet_manager_mobile/features/clients_patients/domain/repositories/patient_repository.dart';
import 'package:vet_manager_mobile/features/clients_patients/presentation/screens/client_detail_screen.dart';
import 'package:vet_manager_mobile/features/media/data/repositories/media_repository_impl.dart';
import 'package:vet_manager_mobile/features/media/data/services/image_compression_service.dart';
import 'package:vet_manager_mobile/features/media/data/services/r2_direct_uploader.dart';
import 'package:vet_manager_mobile/features/media/domain/entities/diagnostic_image_entity.dart';
import 'package:vet_manager_mobile/features/media/domain/repositories/media_repository.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

class _MockApiClient extends Mock implements ApiClient {}

class _MockSecureStorage extends Mock implements ISecureStorageService {}

class _MockCompressionService extends Mock implements ImageCompressionService {}

class _MockR2Uploader extends Mock implements R2DirectUploader {}

class _MockPatientRepository extends Mock implements IPatientRepository {}

class _MockMediaRepository extends Mock implements IMediaRepository {}

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
    GoogleFonts.config.allowRuntimeFetching = false;
    registerFallbackValue(FormData());
    registerFallbackValue(File(''));
  });

  group('MediaRepositoryImpl Client Attachments', () {
    late AppDatabase db;
    late _MockApiClient mockApi;
    late _MockSecureStorage mockStorage;
    late _MockCompressionService mockCompression;
    late _MockR2Uploader mockUploader;
    late MediaRepositoryImpl repo;
    late Directory tempDir;

    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      mockApi = _MockApiClient();
      mockStorage = _MockSecureStorage();
      mockCompression = _MockCompressionService();
      mockUploader = _MockR2Uploader();
      tempDir = await Directory.systemTemp.createTemp('vet_client_att_test_');

      when(() => mockStorage.getTenantId()).thenAnswer((_) async => 'tenant-1');

      await db.into(db.clientsTable).insert(
            ClientsTableCompanion.insert(
              id: 'client-1',
              tenantId: 'tenant-1',
              name: 'Test Owner',
              phonePrimary: '01000000000',
              createdAt: DateTime(2027, 1, 1),
              updatedAt: DateTime(2027, 1, 1),
            ),
          );

      repo = MediaRepositoryImpl(
        compressionService: mockCompression,
        uploader: mockUploader,
        apiClient: mockApi,
        db: db,
        storageService: mockStorage,
      );
    });

    tearDown(() async {
      await db.close();
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('uploads PDF attachment to /clients/{id}/attachments and persists completed row', () async {
      final pdfFile = File('${tempDir.path}/contract.pdf');
      await pdfFile.writeAsBytes(Uint8List.fromList([0x25, 0x50, 0x44, 0x46, 0x2D, 0x31, 0x2E, 0x34]));

      when(
        () => mockApi.post<Map<String, dynamic>>(
          '/clients/client-1/attachments',
          data: any<dynamic>(named: 'data'),
          onSendProgress: any<void Function(int, int)?>(named: 'onSendProgress'),
        ),
      ).thenAnswer(
        (_) async => Response<Map<String, dynamic>>(
          requestOptions: RequestOptions(path: '/clients/client-1/attachments'),
          statusCode: 201,
          data: {
            'data': {
              'id': 'srv-pdf-1',
              'imageable_type': 'clients',
              'imageable_id': 'client-1',
              'url': 'https://cdn.example.com/contract.pdf',
              'title': 'Boarding Contract',
              'category': 'client_attachment',
              'mime_type': 'application/pdf',
              'file_size_bytes': 8,
            },
          },
        ),
      );

      final result = await repo.uploadClientAttachment(
        clientId: 'client-1',
        sourceFilePath: pdfFile.path,
        isPdf: true,
        title: 'Boarding Contract',
      );

      expect(result.id, 'srv-pdf-1');
      expect(result.isPdf, isTrue);
      expect(result.isPending, isFalse);
      expect(result.url, 'https://cdn.example.com/contract.pdf');

      final rows = await db.select(db.mediaUploadQueueTable).get();
      expect(rows.length, 1);
      expect(rows.first.clientId, 'client-1');
      expect(rows.first.status, 'completed');
      expect(rows.first.mimeType, 'application/pdf');
    });

    test('throws ValidationException and cleans up queue row on 422 storage quota exceeded', () async {
      final pdfFile = File('${tempDir.path}/oversized.pdf');
      await pdfFile.writeAsBytes(Uint8List.fromList([0x25, 0x50, 0x44, 0x46]));

      when(
        () => mockApi.post<Map<String, dynamic>>(
          '/clients/client-1/attachments',
          data: any<dynamic>(named: 'data'),
          onSendProgress: any<void Function(int, int)?>(named: 'onSendProgress'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/clients/client-1/attachments'),
          response: Response(
            requestOptions: RequestOptions(path: '/clients/client-1/attachments'),
            statusCode: 422,
            data: {
              'message': 'Clinic storage quota exceeded.',
              'errors': {
                'file': ['Clinic storage quota exceeded.'],
              },
            },
          ),
          type: DioExceptionType.badResponse,
        ),
      );

      await expectLater(
        () => repo.uploadClientAttachment(
          clientId: 'client-1',
          sourceFilePath: pdfFile.path,
          isPdf: true,
        ),
        throwsA(isA<ValidationException>()),
      );

      final rows = await db.select(db.mediaUploadQueueTable).get();
      expect(rows, isEmpty);
    });

    test('falls back to pending queue item when offline and lists local + remote attachments', () async {
      final imgFile = File('${tempDir.path}/id.webp');
      await imgFile.writeAsBytes(Uint8List.fromList([1, 2, 3, 4]));

      when(() => mockCompression.compressImage(sourceFile: any(named: 'sourceFile'))).thenAnswer(
        (_) async => CompressedImageResult(
          file: imgFile,
          fileSizeBytes: 4,
          checksumSha256: 'a' * 64,
          mimeType: 'image/webp',
        ),
      );

      when(
        () => mockApi.post<Map<String, dynamic>>(
          '/clients/client-1/attachments',
          data: any<dynamic>(named: 'data'),
          onSendProgress: any<void Function(int, int)?>(named: 'onSendProgress'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/clients/client-1/attachments'),
          type: DioExceptionType.connectionError,
        ),
      );

      final pendingEntity = await repo.uploadClientAttachment(
        clientId: 'client-1',
        sourceFilePath: imgFile.path,
        isPdf: false,
        title: 'Offline ID Photo',
      );

      expect(pendingEntity.isPending, isTrue);
      expect(pendingEntity.isPdf, isFalse);

      when(() => mockApi.get<Map<String, dynamic>>('/clients/client-1/attachments')).thenAnswer(
        (_) async => Response<Map<String, dynamic>>(
          requestOptions: RequestOptions(path: '/clients/client-1/attachments'),
          statusCode: 200,
          data: {
            'data': [
              {
                'id': 'remote-pdf-1',
                'imageable_type': 'clients',
                'imageable_id': 'client-1',
                'url': 'https://cdn.example.com/remote.pdf',
                'title': 'Remote Contract',
                'mime_type': 'application/pdf',
                'file_size_bytes': 2048,
                'created_at': '2027-01-02T10:00:00Z',
              },
            ],
          },
        ),
      );

      final list = await repo.getAttachmentsForClient('client-1');
      expect(list.length, 2);
      expect(list.any((e) => e.id == pendingEntity.id && e.isPending), isTrue);
      expect(list.any((e) => e.id == 'remote-pdf-1' && e.isPdf && !e.isPending), isTrue);

      when(() => mockApi.delete<void>('/clients/client-1/attachments/${pendingEntity.id}')).thenAnswer(
        (_) async => Response<void>(
          requestOptions: RequestOptions(path: '/clients/client-1/attachments/${pendingEntity.id}'),
          statusCode: 200,
        ),
      );

      await repo.deleteClientAttachment('client-1', pendingEntity.id);
      final remaining = await db.select(db.mediaUploadQueueTable).get();
      expect(remaining, isEmpty);
    });
  });

  group('ClientDetailScreen Attachments Widget', () {
    late _MockPatientRepository mockPatientRepo;
    late _MockMediaRepository mockMediaRepo;

    const sampleClient = ClientSummaryEntity(
      id: 'client-ui-1',
      tenantId: 'tenant-1',
      clientType: 'individual',
      name: 'Ahmed Hassan',
      phonePrimary: '+201001234567',
    );

    Widget buildTestApp(Widget child) {
      return MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en'), Locale('ar')],
        home: child,
      );
    }

    setUp(() {
      mockPatientRepo = _MockPatientRepository();
      mockMediaRepo = _MockMediaRepository();
      when(() => mockPatientRepo.watchPatientsForClient('client-ui-1')).thenAnswer((_) => Stream.value(const []));
    });

    testWidgets('renders image and PDF attachments and supports deleting an attachment', (tester) async {
      final attachments = [
        DiagnosticImageEntity(
          id: 'att-img-1',
          imageableType: 'clients',
          imageableId: 'client-ui-1',
          url: '/tmp/nonexistent-preview.jpg',
          title: 'Owner ID Card',
          mimeType: 'image/webp',
          fileSizeBytes: 1536,
          createdAt: DateTime(2027, 1, 2),
        ),
        DiagnosticImageEntity(
          id: 'att-pdf-1',
          imageableType: 'clients',
          imageableId: 'client-ui-1',
          url: 'https://cdn.example.com/contract.pdf',
          title: 'Signed Contract PDF',
          mimeType: 'application/pdf',
          fileSizeBytes: 4096,
          createdAt: DateTime(2027, 1, 2),
        ),
      ];

      when(() => mockMediaRepo.getAttachmentsForClient('client-ui-1')).thenAnswer((_) async => attachments);
      when(() => mockMediaRepo.deleteClientAttachment('client-ui-1', 'att-pdf-1')).thenAnswer((_) async {});

      await tester.pumpWidget(
        buildTestApp(
          ClientDetailScreen(
            client: sampleClient,
            repository: mockPatientRepo,
            mediaRepository: mockMediaRepo,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Client Attachments (2)'), findsOneWidget);
      expect(find.text('Owner ID Card'), findsOneWidget);
      expect(find.text('Signed Contract PDF'), findsOneWidget);
      expect(find.byKey(const Key('client_add_attachment_btn')), findsOneWidget);

      await tester.ensureVisible(find.byKey(const Key('delete_client_attachment_att-pdf-1')));
      await tester.tap(find.byKey(const Key('delete_client_attachment_att-pdf-1')));
      await tester.pumpAndSettle();

      // Confirm deletion dialog
      expect(find.text('Are you sure you want to delete this attachment?'), findsOneWidget);
      await tester.tap(find.widgetWithText(TextButton, 'Delete Attachment'));
      await tester.pumpAndSettle();

      verify(() => mockMediaRepo.deleteClientAttachment('client-ui-1', 'att-pdf-1')).called(1);
      expect(find.text('Signed Contract PDF'), findsNothing);
      expect(find.text('Owner ID Card'), findsOneWidget);
    });
  });
}
