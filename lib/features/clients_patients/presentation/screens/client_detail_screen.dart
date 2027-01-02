import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:printing/printing.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../clinical_cases/domain/repositories/case_repository.dart';
import '../../../media/domain/entities/diagnostic_image_entity.dart';
import '../../../media/domain/repositories/media_repository.dart';
import '../../../media/presentation/screens/photo_viewer_screen.dart';
import '../../../media/presentation/widgets/client_attachment_sheet.dart';
import '../../domain/entities/patient_entity.dart';
import '../../domain/repositories/patient_repository.dart';
import '../widgets/patient_card.dart';
import 'client_form_screen.dart';
import 'create_patient_screen.dart';

/// Client Profile & Registered Patients Screen.
class ClientDetailScreen extends StatefulWidget {
  final ClientSummaryEntity client;
  final IPatientRepository repository;
  final ICaseRepository? caseRepository;
  final IMediaRepository? mediaRepository;
  final VoidCallback? onSync;

  const ClientDetailScreen({
    super.key,
    required this.client,
    required this.repository,
    this.caseRepository,
    this.mediaRepository,
    this.onSync,
  });

  @override
  State<ClientDetailScreen> createState() => _ClientDetailScreenState();
}

class _ClientDetailScreenState extends State<ClientDetailScreen> {
  late ClientSummaryEntity _client;
  List<DiagnosticImageEntity> _attachments = [];
  bool _loadingAttachments = false;
  bool _openingPdf = false;

  @override
  void initState() {
    super.initState();
    _client = widget.client;
    _loadAttachments();
  }

  IMediaRepository? _resolveMediaRepository() {
    if (widget.mediaRepository != null) return widget.mediaRepository;
    try {
      return RepositoryProvider.of<IMediaRepository>(context);
    } catch (_) {
      return null;
    }
  }

  Future<void> _loadAttachments() async {
    final repo = _resolveMediaRepository();
    if (repo == null) return;

    setState(() => _loadingAttachments = true);
    try {
      final items = await repo.getAttachmentsForClient(_client.id);
      if (mounted) {
        setState(() {
          _attachments = items;
          _loadingAttachments = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _loadingAttachments = false);
      }
    }
  }

  Future<void> _openAddAttachmentSheet() async {
    final repo = _resolveMediaRepository();
    if (repo == null) return;

    final uploaded = await showModalBottomSheet<DiagnosticImageEntity>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ClientAttachmentSheet(
        clientId: _client.id,
        mediaRepository: repo,
      ),
    );

    if (uploaded != null && mounted) {
      setState(() {
        _attachments = [uploaded, ..._attachments.where((a) => a.id != uploaded.id)];
      });
      AppSnackbar.showSuccess(context, context.l10n.clientAttachmentUploadedSuccess);
    }
  }

  Future<void> _openAttachment(DiagnosticImageEntity attachment) async {
    if (!attachment.isPdf) {
      await Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (_) => PhotoViewerScreen(image: attachment),
        ),
      );
      return;
    }

    if (_openingPdf) return;
    final repo = _resolveMediaRepository();
    if (repo == null) return;

    setState(() => _openingPdf = true);
    try {
      final bytes = await repo.downloadAttachmentBytes(attachment);
      if (!mounted) return;
      if (bytes == null || bytes.isEmpty) {
        AppSnackbar.showError(context, context.l10n.unableToOpenPdf);
        return;
      }

      final title = (attachment.title?.trim().isNotEmpty ?? false)
          ? attachment.title!.trim().replaceAll(RegExp(r'[^a-zA-Z0-9_\-\u0600-\u06FF ]'), '_')
          : 'Client_Attachment';

      await Printing.layoutPdf(
        onLayout: (_) async => bytes,
        name: '$title.pdf',
      );
    } catch (_) {
      if (mounted) {
        AppSnackbar.showError(context, context.l10n.unableToOpenPdf);
      }
    } finally {
      if (mounted) {
        setState(() => _openingPdf = false);
      }
    }
  }

  Future<void> _deleteAttachment(DiagnosticImageEntity attachment) async {
    final repo = _resolveMediaRepository();
    if (repo == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.deleteAttachmentTitle),
        content: Text(context.l10n.deleteAttachmentConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.badgeCriticalRoseText),
            child: Text(context.l10n.deleteAttachmentTitle),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    await repo.deleteClientAttachment(_client.id, attachment.id);
    if (!mounted) return;

    setState(() {
      _attachments = _attachments.where((a) => a.id != attachment.id).toList();
    });
    AppSnackbar.showSuccess(context, context.l10n.clientAttachmentDeletedSuccess);
  }

  Future<void> _navigateToEdit() async {
    final updated = await Navigator.of(context).push<ClientSummaryEntity>(
      MaterialPageRoute(
        builder: (context) => ClientFormScreen(
          repository: widget.repository,
          initialClient: _client,
          onSync: widget.onSync,
        ),
      ),
    );

    if (updated != null && mounted) {
      setState(() => _client = updated);
    }
  }

  Future<void> _navigateToAddPatient() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (context) => CreatePatientScreen(
          repository: widget.repository,
          preselectedClient: _client,
          onSync: widget.onSync,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundCream,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.l10n.clientDetails,
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.textCharcoal,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: AppColors.primaryEmerald),
            tooltip: context.l10n.editClient,
            onPressed: _navigateToEdit,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _buildProfileCard(context),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.l10n.registeredPatients,
                style: AppTextStyles.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textCharcoal,
                ),
              ),
              TextButton.icon(
                onPressed: _navigateToAddPatient,
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(context.l10n.addPatientForClient),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primaryEmerald,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          StreamBuilder<List<PatientEntity>>(
            stream: widget.repository.watchPatientsForClient(_client.id),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
                return const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primaryEmerald),
                  ),
                );
              }

              final patients = snapshot.data ?? [];
              if (patients.isEmpty) {
                return Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.borderWarm),
                  ),
                  child: Text(
                    context.l10n.noPatientsForClient,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
                  ),
                );
              }

              return Column(
                children: [
                  for (int i = 0; i < patients.length; i++)
                    PatientCard(
                      patient: patients[i],
                      index: i,
                      repository: widget.repository,
                      caseRepository: widget.caseRepository,
                      mediaRepository: widget.mediaRepository,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          _buildAttachmentsSection(context),
        ],
      ),
    );
  }

  Widget _buildAttachmentsSection(BuildContext context) {
    final l10n = context.l10n;
    final hasMediaRepo = _resolveMediaRepository() != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${l10n.clientAttachmentsTitle} (${_attachments.length})',
                    style: AppTextStyles.titleMedium.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textCharcoal,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.clientAttachmentsSubtitle,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textMuted,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            if (hasMediaRepo)
              TextButton.icon(
                key: const Key('client_add_attachment_btn'),
                onPressed: _openAddAttachmentSheet,
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(l10n.addAttachmentAction),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primaryEmerald,
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (_loadingAttachments)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(
              child: CircularProgressIndicator(color: AppColors.primaryEmerald),
            ),
          )
        else if (_attachments.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.borderWarm),
            ),
            child: Text(
              l10n.noClientAttachments,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
            ),
          )
        else
          Column(
            children: [
              for (final att in _attachments)
                Padding(
                  key: Key('client_attachment_item_${att.id}'),
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: AppColors.surfaceWhite,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: const BorderSide(color: AppColors.borderWarm),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      onTap: () => _openAttachment(att),
                      leading: _buildAttachmentLeading(att),
                      title: Text(
                        (att.title?.trim().isNotEmpty ?? false)
                            ? att.title!
                            : (att.isPdf ? l10n.pdfDocumentLabel : l10n.imageAttachmentLabel),
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textCharcoal,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Row(
                        children: [
                          Text(
                            '${att.isPdf ? l10n.pdfDocumentSourceLabel : l10n.imageAttachmentLabel} • ${att.formattedFileSize}',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textMuted,
                              fontSize: 11,
                            ),
                          ),
                          if (att.isPending) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.amber.shade100,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                l10n.pendingSyncLabel,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.amber.shade900,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      trailing: hasMediaRepo
                          ? IconButton(
                              key: Key('delete_client_attachment_${att.id}'),
                              icon: const Icon(Icons.delete_outline_rounded, color: AppColors.badgeCriticalRoseText),
                              tooltip: l10n.deleteAttachmentTitle,
                              onPressed: () => _deleteAttachment(att),
                            )
                          : null,
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }

  Widget _buildAttachmentLeading(DiagnosticImageEntity att) {
    if (att.isPdf) {
      return Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.red.shade200),
        ),
        child: Icon(Icons.picture_as_pdf_rounded, color: Colors.red.shade700, size: 26),
      );
    }

    Widget imageWidget;
    if (att.isLocalOnly && att.localPath != null && File(att.localPath!).existsSync()) {
      imageWidget = Image.file(
        File(att.localPath!),
        width: 48,
        height: 48,
        fit: BoxFit.cover,
      );
    } else if (att.url.startsWith('http')) {
      imageWidget = CachedNetworkImage(
        imageUrl: att.url,
        cacheKey: att.id,
        width: 48,
        height: 48,
        fit: BoxFit.cover,
        placeholder: (_, __) => Container(
          width: 48,
          height: 48,
          color: AppColors.backgroundCream,
          child: const Icon(Icons.image_outlined, color: AppColors.textMuted),
        ),
        errorWidget: (_, __, ___) => Container(
          width: 48,
          height: 48,
          color: AppColors.backgroundCream,
          child: const Icon(Icons.broken_image_outlined, color: AppColors.textMuted),
        ),
      );
    } else {
      imageWidget = Container(
        width: 48,
        height: 48,
        color: AppColors.backgroundCream,
        child: const Icon(Icons.image_outlined, color: AppColors.textMuted),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: imageWidget,
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    final initial = _client.name.isNotEmpty ? _client.name[0].toUpperCase() : 'C';
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderWarm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: AppColors.primaryEmeraldLight,
                child: Text(
                  initial,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryEmeraldDark,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _client.name,
                      style: AppTextStyles.titleMedium.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.textCharcoal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.primaryEmeraldLight,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        context.formatClientType(_client.clientType),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryEmeraldDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24, color: AppColors.borderWarm),
          _buildInfoRow(Icons.phone_rounded, context.l10n.primaryPhone, _client.phonePrimary),
          if (_client.phoneSecondary != null && _client.phoneSecondary!.isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildInfoRow(Icons.phone_in_talk_outlined, context.l10n.secondaryPhone, _client.phoneSecondary!),
          ],
          if (_client.contactPerson != null && _client.contactPerson!.isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildInfoRow(Icons.person_outline_rounded, context.l10n.contactPerson, _client.contactPerson!),
          ],
          if (_client.physicalAddress != null && _client.physicalAddress!.isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildInfoRow(Icons.location_on_outlined, context.l10n.clientAddress, _client.physicalAddress!),
          ],
          if (_client.notes != null && _client.notes!.isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildInfoRow(Icons.notes_rounded, context.l10n.clientNotes, _client.notes!),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.textMuted),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textMuted,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textCharcoal,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
