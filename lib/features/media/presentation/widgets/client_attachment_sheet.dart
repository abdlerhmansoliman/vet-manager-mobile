import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/errors/clinical_error_formatter.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../domain/repositories/media_repository.dart';

/// Modal bottom sheet for attaching an image (camera/gallery) or PDF document to a Client profile.
class ClientAttachmentSheet extends StatefulWidget {
  final String clientId;
  final IMediaRepository mediaRepository;
  final ImagePicker? imagePicker;

  const ClientAttachmentSheet({
    super.key,
    required this.clientId,
    required this.mediaRepository,
    this.imagePicker,
  });

  @override
  State<ClientAttachmentSheet> createState() => _ClientAttachmentSheetState();
}

class _ClientAttachmentSheetState extends State<ClientAttachmentSheet> {
  late final ImagePicker _picker;
  final TextEditingController _titleController = TextEditingController();

  File? _selectedFile;
  bool _isPdf = false;
  bool _isUploading = false;
  double _progress = 0;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _picker = widget.imagePicker ?? ImagePicker();
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(source: source, imageQuality: 90);
      if (picked != null && mounted) {
        setState(() {
          _selectedFile = File(picked.path);
          _isPdf = false;
          _errorMessage = null;
        });
      }
    } catch (_) {
      if (mounted) {
        AppSnackbar.showError(context, context.l10n.unableToPickFile);
      }
    }
  }

  Future<void> _pickPdf() async {
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['pdf'],
      );
      final path = result?.files.single.path;
      if (path != null && mounted) {
        setState(() {
          _selectedFile = File(path);
          _isPdf = true;
          _errorMessage = null;
        });
      }
    } catch (_) {
      if (mounted) {
        AppSnackbar.showError(context, context.l10n.unableToPickFile);
      }
    }
  }

  Future<void> _submit() async {
    if (_selectedFile == null || _isUploading) return;

    setState(() {
      _isUploading = true;
      _progress = 0;
      _errorMessage = null;
    });

    try {
      final uploaded = await widget.mediaRepository.uploadClientAttachment(
        clientId: widget.clientId,
        sourceFilePath: _selectedFile!.path,
        isPdf: _isPdf,
        title: _titleController.text.trim().isNotEmpty ? _titleController.text.trim() : null,
        onProgress: (p) {
          if (mounted) {
            setState(() => _progress = p);
          }
        },
      );

      if (!mounted) return;
      Navigator.of(context).pop(uploaded);
    } on AppException catch (e) {
      if (!mounted) return;
      setState(() {
        _isUploading = false;
        _errorMessage = ClinicalErrorFormatter.format(e);
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isUploading = false;
        _errorMessage = ClinicalErrorFormatter.format(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filename = _selectedFile?.path.split(Platform.pathSeparator).last ?? '';

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: AppColors.borderWarm,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primaryEmerald.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.attach_file_rounded,
                    color: AppColors.primaryEmerald,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.addAttachmentAction,
                    style: AppTextStyles.titleMedium.copyWith(
                      color: AppColors.textCharcoal,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, color: AppColors.textMuted),
                  onPressed: _isUploading ? null : () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_selectedFile == null) ...[
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      key: const Key('client_attachment_camera_btn'),
                      onPressed: _isUploading ? null : () => _pickImage(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt_rounded, size: 18),
                      label: Text(l10n.cameraSourceLabel),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryEmerald,
                        side: const BorderSide(color: AppColors.primaryEmerald),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      key: const Key('client_attachment_gallery_btn'),
                      onPressed: _isUploading ? null : () => _pickImage(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library_rounded, size: 18),
                      label: Text(l10n.gallerySourceLabel),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryEmerald,
                        side: const BorderSide(color: AppColors.borderWarm),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      key: const Key('client_attachment_pdf_btn'),
                      onPressed: _isUploading ? null : _pickPdf,
                      icon: const Icon(Icons.picture_as_pdf_rounded, size: 18),
                      label: Text(l10n.pdfDocumentSourceLabel),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red.shade700,
                        side: BorderSide(color: Colors.red.shade200),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ] else ...[
              if (_isPdf)
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.picture_as_pdf_rounded, color: Colors.red.shade700, size: 32),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          filename,
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textCharcoal,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (!_isUploading)
                        IconButton(
                          icon: const Icon(Icons.refresh_rounded),
                          onPressed: () => setState(() => _selectedFile = null),
                        ),
                    ],
                  ),
                )
              else
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.file(
                        _selectedFile!,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    if (!_isUploading)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: CircleAvatar(
                          backgroundColor: Colors.black54,
                          radius: 16,
                          child: IconButton(
                            icon: const Icon(Icons.refresh_rounded, color: Colors.white, size: 16),
                            onPressed: () => setState(() => _selectedFile = null),
                          ),
                        ),
                      ),
                  ],
                ),
              const SizedBox(height: 16),
              TextField(
                key: const Key('client_attachment_title_field'),
                controller: _titleController,
                enabled: !_isUploading,
                decoration: InputDecoration(
                  labelText: l10n.attachmentTitleOptionalLabel,
                  hintText: l10n.attachmentTitleHint,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.label_outline_rounded),
                ),
              ),
              const SizedBox(height: 16),
            ],
            if (_isUploading) ...[
              LinearProgressIndicator(
                value: _progress > 0 ? _progress : null,
                backgroundColor: AppColors.borderWarm,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primaryEmerald),
                minHeight: 6,
              ),
              const SizedBox(height: 16),
            ],
            if (_errorMessage != null) ...[
              Container(
                key: const Key('client_attachment_error_banner'),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.badgeCriticalRose,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline_rounded, color: AppColors.badgeCriticalRoseText, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.badgeCriticalRoseText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
            ],
            ElevatedButton.icon(
              key: const Key('submit_client_attachment_btn'),
              onPressed: (_selectedFile != null && !_isUploading) ? _submit : null,
              icon: _isUploading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Icon(Icons.cloud_upload_rounded),
              label: Text(_isUploading ? l10n.uploadingAttachment : l10n.uploadAttachmentAction),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryEmerald,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
