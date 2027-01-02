import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../../database/app_database.dart';
import '../../domain/entities/diagnostic_image_entity.dart';
import '../../domain/repositories/media_repository.dart';
import '../services/image_compression_service.dart';
import '../services/r2_direct_uploader.dart';

/// Concrete repository coordinating image compression, MinIO S3 backend storage, and Drift persistence.
class MediaRepositoryImpl implements IMediaRepository {
  final ImageCompressionService _compressionService;
  final R2DirectUploader _uploader;
  final ApiClient? _apiClient;
  final AppDatabase _db;
  final ISecureStorageService _storageService;
  final Uuid _uuid;

  MediaRepositoryImpl({
    ImageCompressionService? compressionService,
    R2DirectUploader? uploader,
    ApiClient? apiClient,
    required AppDatabase db,
    ISecureStorageService? storageService,
    Uuid? uuid,
  })  : _compressionService = compressionService ?? ImageCompressionService(),
        _uploader = uploader ?? R2DirectUploader(),
        _apiClient = apiClient,
        _db = db,
        _storageService = storageService ?? SecureStorageService(),
        _uuid = uuid ?? const Uuid();

  @override
  Future<DiagnosticImageEntity> captureAndUploadImage({
    required String imageableType,
    required String imageableId,
    required String sourceFilePath,
    String? parentCaseId,
    String? title,
    String? tenantId,
    void Function(double progress)? onProgress,
  }) async {
    final imageId = _uuid.v7();
    final effectiveTenantId = tenantId ?? await _storageService.getTenantId() ?? 'default';
    final now = DateTime.now();

    // 1. Optimize raw photo into WebP with checksum verification
    final compressed = await _compressionService.compressImage(
      sourceFile: File(sourceFilePath),
    );

    final isVisit = imageableType == 'visit';
    final isCase = imageableType == 'clinical_case' || imageableType == 'cases';

    // Resolve parent Case ID to authorize Presigned S3 upload for offline-generated visits
    String? resolvedCaseId = parentCaseId;
    if (resolvedCaseId == null && isVisit) {
      final visitRow = await (_db.select(_db.visitsTable)..where((t) => t.id.equals(imageableId))).getSingleOrNull();
      resolvedCaseId = visitRow?.caseId;
    } else if (isCase) {
      resolvedCaseId = imageableId;
    }

    // 2. Register entry into local Drift SQLite upload queue
    await _db.into(_db.mediaUploadQueueTable).insert(
          MediaUploadQueueTableCompanion.insert(
            id: imageId,
            tenantId: effectiveTenantId,
            caseId: Value(resolvedCaseId ?? (isCase ? imageableId : null)),
            visitId: Value(isVisit ? imageableId : null),
            patientId: Value(imageableType == 'patient' ? imageableId : null),
            localFilePath: compressed.file.path,
            mimeType: Value(compressed.mimeType),
            fileSizeBytes: compressed.fileSizeBytes,
            checksumSha256: compressed.checksumSha256,
            title: Value(title),
            status: const Value('uploading'),
            createdAt: now,
          ),
        );

    // 3. Attempt direct upload to MinIO S3 via Presigned URL authorized by parent Case ID
    try {
      String remoteUrl = '';

      if (_apiClient != null && resolvedCaseId != null) {
        // Step A: Request Presigned URL from backend (authorized by case_id, handles offline visit_id)
        final presignedRes = await _apiClient.post<Map<String, dynamic>>(
          '/cases/$resolvedCaseId/media/presigned-url',
          data: {
            'filename': '$imageId.webp',
            'visit_id': isVisit ? imageableId : null,
            'content_type': compressed.mimeType,
            'title': title,
          },
        );

        final presignedData = presignedRes.data?['data'] as Map<String, dynamic>?;
        final uploadUrl = presignedData?['upload_url']?.toString();
        final fileUrl = presignedData?['file_url']?.toString();
        final headers = (presignedData?['headers'] as Map<String, dynamic>?) ?? {};

        if (uploadUrl != null && uploadUrl.isNotEmpty) {
          // Step B: Direct PUT stream to MinIO S3 using presigned URL
          await _uploader.uploadToPresignedUrl(
            file: compressed.file,
            presignedUrl: uploadUrl,
            mimeType: compressed.mimeType,
            extraHeaders: headers,
            onProgress: onProgress,
          );

          // Step C: Confirm upload with backend so Image metadata is registered in MySQL
          String? confirmedUrl;
          try {
            final confirmRes = await _apiClient.post<Map<String, dynamic>>(
              '/cases/$resolvedCaseId/media/confirm',
              data: {
                'file_url': fileUrl ?? uploadUrl,
                'visit_id': isVisit ? imageableId : null,
                'image_id': imageId,
                'title': title,
                'file_size_bytes': compressed.fileSizeBytes,
                'mime_type': compressed.mimeType,
              },
            );
            confirmedUrl = (confirmRes.data?['data'] as Map<String, dynamic>?)?['url']?.toString();
          } catch (_) {
            // Even if immediate confirmation fails, file is safely in MinIO S3 and queue tracks it
          }

          remoteUrl = (confirmedUrl != null && confirmedUrl.isNotEmpty)
              ? confirmedUrl
              : (fileUrl ?? uploadUrl);
        }
      }

      if (remoteUrl.isEmpty) {
        // Fallback direct upload if presigned url was not available
        final remotePath = 'media/$effectiveTenantId/${imageableType}s/$imageableId/$imageId.webp';
        remoteUrl = await _uploader.uploadFile(
          file: compressed.file,
          remotePath: remotePath,
          mimeType: compressed.mimeType,
          tenantId: effectiveTenantId,
          checksumSha256: compressed.checksumSha256,
          onProgress: onProgress,
        );
      }

      // 4. Mark completed in local database
      await (_db.update(_db.mediaUploadQueueTable)..where((t) => t.id.equals(imageId))).write(
        MediaUploadQueueTableCompanion(
          remoteUrl: Value(remoteUrl.isNotEmpty ? remoteUrl : null),
          status: const Value('completed'),
          uploadedAt: Value(DateTime.now()),
        ),
      );

      return DiagnosticImageEntity(
        id: imageId,
        imageableType: imageableType,
        imageableId: imageableId,
        url: remoteUrl.isNotEmpty ? remoteUrl : compressed.file.path,
        localPath: compressed.file.path,
        title: title,
        mimeType: compressed.mimeType,
        fileSizeBytes: compressed.fileSizeBytes,
        createdAt: now,
      );
    } catch (e) {
      // Offline fallback: Keep local file referenced, mark pending in queue for background sync
      await (_db.update(_db.mediaUploadQueueTable)..where((t) => t.id.equals(imageId))).write(
        MediaUploadQueueTableCompanion(
          status: const Value('pending'),
          errorMessage: Value(e.toString()),
        ),
      );

      return DiagnosticImageEntity(
        id: imageId,
        imageableType: imageableType,
        imageableId: imageableId,
        url: compressed.file.path,
        localPath: compressed.file.path,
        title: title,
        mimeType: compressed.mimeType,
        fileSizeBytes: compressed.fileSizeBytes,
        createdAt: now,
      );
    }
  }

  @override
  Future<List<DiagnosticImageEntity>> getImagesForCase(String caseId) async {
    final records = await (_db.select(_db.mediaUploadQueueTable)
          ..where((t) => t.caseId.equals(caseId))
          ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
        .get();

    return records.map(_mapQueueDataToEntity).toList();
  }

  @override
  Future<List<DiagnosticImageEntity>> getImagesForVisit(String visitId) async {
    final records = await (_db.select(_db.mediaUploadQueueTable)
          ..where((t) => t.visitId.equals(visitId))
          ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
        .get();

    return records.map(_mapQueueDataToEntity).toList();
  }

  @override
  Future<List<DiagnosticImageEntity>> getImagesForPatient(String patientId) async {
    final records = await (_db.select(_db.mediaUploadQueueTable)
          ..where((t) => t.patientId.equals(patientId))
          ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
        .get();

    return records.map(_mapQueueDataToEntity).toList();
  }

  @override
  Future<List<DiagnosticImageEntity>> getAttachmentsForClient(String clientId) async {
    final localRecords = await (_db.select(_db.mediaUploadQueueTable)
          ..where((t) => t.clientId.equals(clientId))
          ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
        .get();

    final byId = <String, DiagnosticImageEntity>{};
    for (final row in localRecords) {
      byId[row.id] = _mapQueueDataToEntity(row);
    }

    if (_apiClient != null) {
      try {
        final response = await _apiClient.get<Map<String, dynamic>>('/clients/$clientId/attachments');
        final data = response.data?['data'];
        if (data is List) {
          final remoteIds = <String>{};
          for (final raw in data) {
            if (raw is Map<String, dynamic>) {
              final entity = DiagnosticImageEntity.fromJson(raw);
              remoteIds.add(entity.id);
              final existingLocal = byId[entity.id];
              byId[entity.id] = entity.copyWith(
                localPath: existingLocal?.localPath,
                isPending: false,
              );
            }
          }

          // Remove stale completed local rows that were deleted remotely
          for (final row in localRecords) {
            if (row.status == 'completed' && !remoteIds.contains(row.id)) {
              byId.remove(row.id);
              await (_db.delete(_db.mediaUploadQueueTable)..where((t) => t.id.equals(row.id))).go();
            }
          }
        }
      } catch (_) {
        // Offline fallback: return local cached attachments
      }
    }

    final result = byId.values.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return result;
  }

  @override
  Future<DiagnosticImageEntity> uploadClientAttachment({
    required String clientId,
    required String sourceFilePath,
    bool isPdf = false,
    String? title,
    String? tenantId,
    void Function(double progress)? onProgress,
  }) async {
    final attachmentId = _uuid.v7();
    final effectiveTenantId = tenantId ?? await _storageService.getTenantId() ?? 'default';
    final now = DateTime.now();

    late final File uploadFile;
    late final String mimeType;
    late final int fileSizeBytes;
    late final String checksum;

    if (isPdf) {
      final src = File(sourceFilePath);
      final bytes = await src.readAsBytes();
      checksum = sha256.convert(bytes).toString();
      fileSizeBytes = bytes.length;
      mimeType = 'application/pdf';

      try {
        final docsDir = await getApplicationDocumentsDirectory();
        final dir = Directory(p.join(docsDir.path, 'client_attachments'));
        if (!await dir.exists()) {
          await dir.create(recursive: true);
        }
        final copied = File(p.join(dir.path, '$attachmentId.pdf'));
        await copied.writeAsBytes(bytes, flush: true);
        uploadFile = copied;
      } catch (_) {
        uploadFile = src;
      }
    } else {
      final compressed = await _compressionService.compressImage(
        sourceFile: File(sourceFilePath),
      );
      uploadFile = compressed.file;
      mimeType = compressed.mimeType;
      fileSizeBytes = compressed.fileSizeBytes;
      checksum = compressed.checksumSha256;
    }

    await _db.into(_db.mediaUploadQueueTable).insert(
          MediaUploadQueueTableCompanion.insert(
            id: attachmentId,
            tenantId: effectiveTenantId,
            clientId: Value(clientId),
            localFilePath: uploadFile.path,
            mimeType: Value(mimeType),
            fileSizeBytes: fileSizeBytes,
            checksumSha256: checksum,
            title: Value(title),
            category: const Value('client_attachment'),
            status: const Value('uploading'),
            createdAt: now,
          ),
        );

    if (_apiClient != null) {
      try {
        final ext = isPdf ? 'pdf' : 'webp';
        final formData = FormData.fromMap({
          'file': await MultipartFile.fromFile(
            uploadFile.path,
            filename: '$attachmentId.$ext',
          ),
          if (title != null && title.trim().isNotEmpty) 'title': title.trim(),
        });

        final response = await _apiClient.post<Map<String, dynamic>>(
          '/clients/$clientId/attachments',
          data: formData,
          onSendProgress: onProgress == null
              ? null
              : (sent, total) {
                  if (total > 0) onProgress(sent / total);
                },
        );

        final dataMap = response.data?['data'] as Map<String, dynamic>?;
        if (dataMap != null) {
          final serverId = dataMap['id']?.toString() ?? attachmentId;
          final remoteUrl = dataMap['url']?.toString() ?? '';
          final serverMime = dataMap['mime_type']?.toString() ?? mimeType;
          final serverSize = (dataMap['file_size_bytes'] as num?)?.toInt() ?? fileSizeBytes;

          await (_db.delete(_db.mediaUploadQueueTable)..where((t) => t.id.equals(attachmentId))).go();
          await _db.into(_db.mediaUploadQueueTable).insertOnConflictUpdate(
                MediaUploadQueueTableCompanion.insert(
                  id: serverId,
                  tenantId: effectiveTenantId,
                  clientId: Value(clientId),
                  localFilePath: uploadFile.path,
                  remoteUrl: Value(remoteUrl.isNotEmpty ? remoteUrl : null),
                  mimeType: Value(serverMime),
                  fileSizeBytes: serverSize,
                  checksumSha256: checksum,
                  title: Value(dataMap['title']?.toString() ?? title),
                  category: const Value('client_attachment'),
                  status: const Value('completed'),
                  createdAt: now,
                  uploadedAt: Value(DateTime.now()),
                ),
              );

          return DiagnosticImageEntity(
            id: serverId,
            imageableType: 'clients',
            imageableId: clientId,
            url: remoteUrl.isNotEmpty ? remoteUrl : uploadFile.path,
            localPath: uploadFile.path,
            title: dataMap['title']?.toString() ?? title,
            mimeType: serverMime,
            fileSizeBytes: serverSize,
            createdAt: now,
            isPending: false,
          );
        }
      } on ValidationException {
        await (_db.delete(_db.mediaUploadQueueTable)..where((t) => t.id.equals(attachmentId))).go();
        rethrow;
      } on DioException catch (e) {
        if (e.response?.statusCode == 422) {
          await (_db.delete(_db.mediaUploadQueueTable)..where((t) => t.id.equals(attachmentId))).go();
          final body = e.response?.data;
          String msg = 'Unable to upload attachment.';
          if (body is Map) {
            if (body['errors'] is Map && (body['errors'] as Map)['file'] is List && ((body['errors'] as Map)['file'] as List).isNotEmpty) {
              msg = ((body['errors'] as Map)['file'] as List).first.toString();
            } else if (body['message'] != null) {
              msg = body['message'].toString();
            }
          }
          throw ValidationException(message: msg, statusCode: 422);
        }
        // Offline / transient network failure -> keep queued as pending
      } catch (_) {
        // Offline / transient failure -> keep queued as pending
      }
    }

    await (_db.update(_db.mediaUploadQueueTable)..where((t) => t.id.equals(attachmentId))).write(
      const MediaUploadQueueTableCompanion(
        status: Value('pending'),
      ),
    );

    return DiagnosticImageEntity(
      id: attachmentId,
      imageableType: 'clients',
      imageableId: clientId,
      url: uploadFile.path,
      localPath: uploadFile.path,
      title: title,
      mimeType: mimeType,
      fileSizeBytes: fileSizeBytes,
      createdAt: now,
      isPending: true,
    );
  }

  @override
  Future<void> deleteClientAttachment(String clientId, String attachmentId) async {
    if (_apiClient != null) {
      try {
        await _apiClient.delete<void>('/clients/$clientId/attachments/$attachmentId');
      } catch (_) {
        // Tolerant if offline or already deleted remotely
      }
    }
    await (_db.delete(_db.mediaUploadQueueTable)..where((t) => t.id.equals(attachmentId))).go();
  }

  @override
  Future<Uint8List?> downloadAttachmentBytes(DiagnosticImageEntity attachment) async {
    if (attachment.localPath != null && attachment.localPath!.isNotEmpty) {
      final file = File(attachment.localPath!);
      if (await file.exists()) {
        return file.readAsBytes();
      }
    }

    if (attachment.url.startsWith('/') || attachment.url.startsWith('file:')) {
      final file = File(attachment.url.replaceFirst('file://', ''));
      if (await file.exists()) {
        return file.readAsBytes();
      }
    }

    if (attachment.url.startsWith('http')) {
      try {
        // Use a clean Dio instance without Authorization/X-Tenant-ID headers so S3/R2 presigned URLs work cleanly
        final cleanDio = Dio();
        final res = await cleanDio.get<List<int>>(
          attachment.url,
          options: Options(responseType: ResponseType.bytes),
        );
        if (res.data != null) {
          return Uint8List.fromList(res.data!);
        }
      } catch (_) {
        if (_apiClient != null) {
          try {
            final res = await _apiClient.dio.get<List<int>>(
              attachment.url,
              options: Options(responseType: ResponseType.bytes),
            );
            if (res.data != null) {
              return Uint8List.fromList(res.data!);
            }
          } catch (_) {}
        }
      }
    }

    return null;
  }

  @override
  Future<void> deleteImage(String imageId) async {
    final records = await (_db.select(_db.mediaUploadQueueTable)
          ..where((t) => t.id.equals(imageId)))
        .get();

    if (_apiClient != null && records.isNotEmpty) {
      try {
        await _apiClient.delete<void>('/images/$imageId');
      } catch (_) {
        // Tolerant if server is offline or record not on remote yet
      }
    }

    await (_db.delete(_db.mediaUploadQueueTable)..where((t) => t.id.equals(imageId))).go();
  }

  @override
  Future<int> retryPendingUploads() async {
    final pending = await (_db.select(_db.mediaUploadQueueTable)
          ..where((t) => t.status.equals('pending') | t.status.equals('failed')))
        .get();

    var succeeded = 0;
    for (final item in pending) {
      final file = File(item.localFilePath);
      if (!await file.exists()) continue;

      try {
        String remoteUrl = '';

        if (_apiClient != null) {
          final isVisit = item.visitId != null;
          final isClient = item.clientId != null;
          final targetId = item.visitId ?? item.caseId ?? item.clientId ?? item.patientId ?? '';
          final endpoint = isClient
              ? '/clients/$targetId/attachments'
              : isVisit
                  ? '/visits/$targetId/images'
                  : '/cases/$targetId/images';
          final ext = item.mimeType == 'application/pdf' ? 'pdf' : 'webp';

          final formData = FormData.fromMap({
            'file': await MultipartFile.fromFile(
              file.path,
              filename: '${item.id}.$ext',
            ),
            if (item.title != null && item.title!.isNotEmpty) 'title': item.title,
          });

          final response = await _apiClient.post<Map<String, dynamic>>(
            endpoint,
            data: formData,
          );

          final responseData = response.data;
          if (responseData != null && responseData['data'] != null) {
            final dataMap = responseData['data'] as Map<String, dynamic>;
            remoteUrl = dataMap['url']?.toString() ?? '';
          }
        } else {
          final entityType = item.visitId != null
              ? 'visits'
              : item.caseId != null
                  ? 'clinical_cases'
                  : 'patients';
          final entityId = item.visitId ?? item.caseId ?? item.patientId ?? 'generic';
          final remotePath = 'media/${item.tenantId}/$entityType/$entityId/${item.id}.webp';

          remoteUrl = await _uploader.uploadFile(
            file: file,
            remotePath: remotePath,
            mimeType: item.mimeType,
            tenantId: item.tenantId,
            checksumSha256: item.checksumSha256,
          );
        }

        await (_db.update(_db.mediaUploadQueueTable)..where((t) => t.id.equals(item.id))).write(
          MediaUploadQueueTableCompanion(
            remoteUrl: Value(remoteUrl.isNotEmpty ? remoteUrl : null),
            status: const Value('completed'),
            uploadedAt: Value(DateTime.now()),
          ),
        );
        succeeded++;
      } catch (_) {
        // Will be retried on next sync pass
      }
    }
    return succeeded;
  }

  DiagnosticImageEntity _mapQueueDataToEntity(MediaUploadQueueData data) {
    return DiagnosticImageEntity(
      id: data.id,
      imageableType: data.clientId != null
          ? 'clients'
          : data.visitId != null
              ? 'visit'
              : data.caseId != null
                  ? 'clinical_case'
                  : 'patient',
      imageableId: data.clientId ?? data.visitId ?? data.caseId ?? data.patientId ?? '',
      url: data.remoteUrl ?? data.localFilePath,
      localPath: data.localFilePath,
      title: data.title,
      mimeType: data.mimeType,
      fileSizeBytes: data.fileSizeBytes,
      createdAt: data.createdAt,
      isPending: data.status != 'completed',
    );
  }
}
