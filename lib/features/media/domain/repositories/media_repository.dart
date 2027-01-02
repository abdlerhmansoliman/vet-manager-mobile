import 'dart:typed_data';
import '../entities/diagnostic_image_entity.dart';

/// Repository interface for veterinary clinical media, radiographs, and ultrasound imaging.
abstract class IMediaRepository {
  /// Compresses, hashes, and uploads an image from a local file path, returning the persistent image entity.
  Future<DiagnosticImageEntity> captureAndUploadImage({
    required String imageableType,
    required String imageableId,
    required String sourceFilePath,
    String? parentCaseId,
    String? title,
    String? tenantId,
    void Function(double progress)? onProgress,
  });

  /// Retrieves diagnostic images associated with a clinical case/encounter.
  Future<List<DiagnosticImageEntity>> getImagesForCase(String caseId);

  /// Retrieves diagnostic images associated with a specific visit encounter.
  Future<List<DiagnosticImageEntity>> getImagesForVisit(String visitId);

  /// Retrieves diagnostic images associated with a patient file.
  Future<List<DiagnosticImageEntity>> getImagesForPatient(String patientId);

  /// Retrieves images and PDF attachments associated with a client profile.
  Future<List<DiagnosticImageEntity>> getAttachmentsForClient(String clientId);

  /// Uploads an image or PDF attachment for a client profile (offline-resilient, 422-aware).
  Future<DiagnosticImageEntity> uploadClientAttachment({
    required String clientId,
    required String sourceFilePath,
    bool isPdf = false,
    String? title,
    String? tenantId,
    void Function(double progress)? onProgress,
  });

  /// Removes a client attachment from remote storage and local queue.
  Future<void> deleteClientAttachment(String clientId, String attachmentId);

  /// Loads raw bytes for a local or remote attachment (e.g., PDF viewer/share).
  Future<Uint8List?> downloadAttachmentBytes(DiagnosticImageEntity attachment);

  /// Removes an image attachment.
  Future<void> deleteImage(String imageId);

  /// Retries any queued pending uploads that were saved while offline.
  Future<int> retryPendingUploads();
}
