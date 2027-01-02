import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:printing/printing.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../auth/presentation/extensions/auth_context_extensions.dart';
import '../../../media/domain/entities/diagnostic_image_entity.dart';
import '../../data/clinic_sops_repository.dart';

class ClinicSopDetailScreen extends StatefulWidget {
  final String sopId;
  final IClinicSopsRepository? repository;

  const ClinicSopDetailScreen({
    super.key,
    required this.sopId,
    this.repository,
  });

  @override
  State<ClinicSopDetailScreen> createState() => _ClinicSopDetailScreenState();
}

class _ClinicSopDetailScreenState extends State<ClinicSopDetailScreen> {
  bool _isLoading = true;
  bool _isBusy = false;
  String? _error;
  ClinicSopDetail? _sop;

  IClinicSopsRepository get _repo =>
      widget.repository ?? RepositoryProvider.of<IClinicSopsRepository>(context);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final detail = await _repo.fetchSopDetail(widget.sopId);
      if (!mounted) return;
      setState(() {
        _sop = detail;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _exportPdf({String? version}) async {
    setState(() => _isBusy = true);
    try {
      final bytes = await _repo.fetchPdfBytes(widget.sopId, version: version);
      await Printing.layoutPdf(onLayout: (_) async => bytes);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _acknowledge() async {
    setState(() => _isBusy = true);
    try {
      await _repo.acknowledgeSop(widget.sopId);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.sopAcknowledgeSuccess)),
      );
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _approve() async {
    setState(() => _isBusy = true);
    try {
      await _repo.approveSop(widget.sopId);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.sopApproveSuccess)),
      );
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _archive() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.sopArchiveConfirmTitle),
        content: Text(l10n.sopArchiveConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              l10n.archiveAction,
              style: const TextStyle(color: AppColors.badgeCriticalRoseText),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _isBusy = true);
    try {
      await _repo.archiveSop(widget.sopId);
      if (!mounted) return;
      context.pop(true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
      setState(() => _isBusy = false);
    }
  }

  Future<void> _pickAndUploadAttachment() async {
    final l10n = context.l10n;
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.galleryOption),
              onTap: () => Navigator.pop(ctx, 'image'),
            ),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf_outlined),
              title: Text(l10n.pdfOption),
              onTap: () => Navigator.pop(ctx, 'pdf'),
            ),
          ],
        ),
      ),
    );
    if (choice == null) return;

    File? file;
    if (choice == 'image') {
      final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (picked != null) file = File(picked.path);
    } else {
      final picked = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );
      final path = picked?.files.single.path;
      if (path != null) file = File(path);
    }

    if (file == null || !mounted) return;

    setState(() => _isBusy = true);
    try {
      await _repo.uploadAttachment(widget.sopId, file);
      if (!mounted) return;
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _openAttachment(ClinicSopAttachment att) async {
    if (att.isPdf) {
      setState(() => _isBusy = true);
      try {
        final bytes = await _repo.downloadAttachmentBytes(att.url);
        await Printing.layoutPdf(onLayout: (_) async => bytes);
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      } finally {
        if (mounted) setState(() => _isBusy = false);
      }
      return;
    }

    await context.push<void>(
      AppRoutes.photoViewer,
      extra: DiagnosticImageEntity(
        id: att.id,
        imageableType: 'clinic_sop',
        imageableId: widget.sopId,
        url: att.url,
        title: att.title,
        mimeType: att.mimeType,
        fileSizeBytes: att.fileSizeBytes,
        createdAt: att.createdAt,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canManage = context.canManageStaff(watch: true);
    final sop = _sop;

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceWhite,
        elevation: 0.5,
        title: Text(
          sop?.code ?? l10n.clinicSopsTitle,
          style: AppTextStyles.titleMedium.copyWith(color: AppColors.textCharcoal),
        ),
        actions: [
          if (sop != null)
            IconButton(
              tooltip: l10n.sopExportPdf,
              icon: const Icon(Icons.picture_as_pdf_outlined),
              onPressed: _isBusy ? null : () => _exportPdf(),
            ),
          if (sop != null && canManage) ...[
            IconButton(
              tooltip: l10n.edit,
              icon: const Icon(Icons.edit_outlined),
              onPressed: _isBusy
                  ? null
                  : () async {
                      final updated =
                          await context.push<bool>(AppRoutes.sopEdit(sop.id));
                      if (updated == true) await _load();
                    },
            ),
            IconButton(
              tooltip: l10n.archiveAction,
              icon: const Icon(Icons.archive_outlined,
                  color: AppColors.badgeCriticalRoseText),
              onPressed: _isBusy ? null : _archive,
            ),
          ],
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null || sop == null
              ? Center(child: Text(_error ?? l10n.sopNoDocumentsFound))
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 36),
                    children: [
                      _SectionCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                if (sop.code != null) _Chip(sop.code!),
                                _Chip('v${sop.currentVersion}'),
                                _Chip(switch (sop.status) {
                                  ClinicSopStatus.active => l10n.sopStatusActive,
                                  ClinicSopStatus.draft => l10n.sopStatusDraft,
                                  ClinicSopStatus.archived => l10n.sopStatusArchived,
                                }),
                                if (sop.isPinned)
                                  _Chip('★ ${l10n.sopPinned}'),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              sop.title,
                              style: AppTextStyles.titleLarge.copyWith(
                                color: AppColors.textCharcoal,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            if (sop.applicableSpecies.isNotEmpty ||
                                sop.tags.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                children: [
                                  ...sop.applicableSpecies.map(_Chip.new),
                                  ...sop.tags.map((t) => _Chip('#$t')),
                                ],
                              ),
                            ],
                            const Divider(height: 22),
                            _MetaRow(l10n.sopEffectiveDate, sop.effectiveDate),
                            _MetaRow(l10n.sopReviewDate, sop.reviewDate),
                            _MetaRow(l10n.sopResponsiblePerson,
                                sop.responsiblePersonName),
                            _MetaRow(l10n.sopApprovedBy, sop.approvedByName),
                            if (sop.status == ClinicSopStatus.active) ...[
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  key: const Key('sop_acknowledge_btn'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: sop.acknowledgedByMe
                                        ? AppColors.backgroundCream
                                        : AppColors.primaryEmerald,
                                    foregroundColor: sop.acknowledgedByMe
                                        ? AppColors.primaryEmerald
                                        : Colors.white,
                                  ),
                                  onPressed: (_isBusy || sop.acknowledgedByMe)
                                      ? null
                                      : _acknowledge,
                                  icon: Icon(sop.acknowledgedByMe
                                      ? Icons.check_circle
                                      : Icons.task_alt),
                                  label: Text(
                                    sop.acknowledgedByMe
                                        ? l10n.sopAcknowledged
                                        : l10n.sopAcknowledgeRead,
                                  ),
                                ),
                              ),
                            ],
                            if (canManage &&
                                sop.status == ClinicSopStatus.draft) ...[
                              const SizedBox(height: 10),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primaryBlueAccent,
                                    foregroundColor: Colors.white,
                                  ),
                                  onPressed: _isBusy ? null : _approve,
                                  icon: const Icon(Icons.verified_outlined),
                                  label: Text(l10n.sopApproveAndPublish),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (sop.type == ClinicSopType.generalInstruction)
                        _SectionCard(
                          title: l10n.sopInstructionDetails,
                          child: Text(
                            sop.body ?? '—',
                            style: AppTextStyles.bodyMedium,
                          ),
                        )
                      else ...[
                        if (sop.purpose != null) ...[
                          _SectionCard(
                            title: l10n.sopPurpose,
                            child: Text(sop.purpose!,
                                style: AppTextStyles.bodyMedium),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (sop.scope != null) ...[
                          _SectionCard(
                            title: l10n.sopScope,
                            child: Text(sop.scope!,
                                style: AppTextStyles.bodyMedium),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (sop.rolesResponsibilities.isNotEmpty) ...[
                          _SectionCard(
                            title: l10n.sopRolesResponsibilities,
                            child: Column(
                              children: sop.rolesResponsibilities
                                  .map(
                                    (r) => Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Text(r.title,
                                                style: AppTextStyles.bodyMedium
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w700)),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            flex: 3,
                                            child: Text(r.responsibility,
                                                style: AppTextStyles.bodySmall),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (sop.procedureSteps.isNotEmpty) ...[
                          _SectionCard(
                            title: l10n.sopProcedureSteps,
                            child: Column(
                              children: sop.procedureSteps
                                  .map(
                                    (step) => Container(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: AppColors.backgroundCream,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CircleAvatar(
                                            radius: 13,
                                            backgroundColor:
                                                AppColors.badgeObsAmber,
                                            child: Text(
                                              '${step.stepNumber}',
                                              style: const TextStyle(
                                                color: AppColors.badgeObsAmberText,
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  step.phase,
                                                  style: AppTextStyles
                                                      .bodyMedium
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w700),
                                                ),
                                                if (step.description.isNotEmpty)
                                                  Text(
                                                    step.description,
                                                    style:
                                                        AppTextStyles.bodySmall,
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (sop.patientSafetyNotes != null) ...[
                          _SectionCard(
                            title: l10n.sopSafetyNotes,
                            backgroundColor: AppColors.badgeObsAmber,
                            child: Text(sop.patientSafetyNotes!,
                                style: AppTextStyles.bodyMedium),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (sop.formsChecklists.isNotEmpty) ...[
                          _SectionCard(
                            title: l10n.sopFormsChecklists,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: sop.formsChecklists
                                  .map(
                                    (c) => Padding(
                                      padding: const EdgeInsets.only(bottom: 6),
                                      child: Text(
                                        c.notes.isNotEmpty
                                            ? '✓ ${c.title} — ${c.notes}'
                                            : '✓ ${c.title}',
                                        style: AppTextStyles.bodySmall,
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (sop.regulatoryReferences != null) ...[
                          _SectionCard(
                            title: l10n.sopRegulatoryReferences,
                            child: Text(sop.regulatoryReferences!,
                                style: AppTextStyles.bodySmall),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (sop.recordsDocumentation != null) ...[
                          _SectionCard(
                            title: l10n.sopRecordsDocumentation,
                            child: Text(sop.recordsDocumentation!,
                                style: AppTextStyles.bodySmall),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (sop.monitoringReview != null) ...[
                          _SectionCard(
                            title: l10n.sopMonitoringReview,
                            child: Text(sop.monitoringReview!,
                                style: AppTextStyles.bodySmall),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (sop.compliance != null) ...[
                          _SectionCard(
                            title: l10n.sopCompliance,
                            child: Text(sop.compliance!,
                                style: AppTextStyles.bodySmall),
                          ),
                          const SizedBox(height: 12),
                        ],
                      ],
                      _SectionCard(
                        title:
                            '${l10n.sopAttachments} (${sop.attachments.length})',
                        trailing: canManage
                            ? TextButton.icon(
                                onPressed:
                                    _isBusy ? null : _pickAndUploadAttachment,
                                icon: const Icon(Icons.upload_file, size: 18),
                                label: Text(l10n.uploadAction),
                              )
                            : null,
                        child: sop.attachments.isEmpty
                            ? Text(
                                l10n.sopNoAttachments,
                                style: AppTextStyles.bodySmall
                                    .copyWith(color: AppColors.textMuted),
                              )
                            : Column(
                                children: sop.attachments
                                    .map(
                                      (att) => ListTile(
                                        contentPadding: EdgeInsets.zero,
                                        leading: Icon(att.isPdf
                                            ? Icons.picture_as_pdf_outlined
                                            : Icons.image_outlined),
                                        title: Text(att.title,
                                            style: AppTextStyles.bodyMedium),
                                        onTap: () => _openAttachment(att),
                                        trailing: canManage
                                            ? IconButton(
                                                icon: const Icon(
                                                    Icons.delete_outline,
                                                    color: AppColors
                                                        .badgeCriticalRoseText),
                                                onPressed: _isBusy
                                                    ? null
                                                    : () async {
                                                        await _repo
                                                            .deleteAttachment(
                                                                sop.id, att.id);
                                                        await _load();
                                                      },
                                              )
                                            : null,
                                      ),
                                    )
                                    .toList(),
                              ),
                      ),
                      if (sop.versions.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        _SectionCard(
                          title: l10n.sopVersionHistory,
                          child: Column(
                            children: sop.versions
                                .map(
                                  (ver) => ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    title: Text(
                                      'v${ver.versionNo} • ${ver.effectiveDate ?? "—"}',
                                      style: AppTextStyles.bodyMedium.copyWith(
                                          fontWeight: FontWeight.w700),
                                    ),
                                    subtitle: ver.changeSummary != null
                                        ? Text(ver.changeSummary!,
                                            style: AppTextStyles.bodySmall)
                                        : null,
                                    trailing: IconButton(
                                      icon: const Icon(
                                          Icons.picture_as_pdf_outlined),
                                      onPressed: () => _exportPdf(
                                          version: ver.versionNo),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ],
                      if (canManage && sop.status == ClinicSopStatus.active) ...[
                        const SizedBox(height: 12),
                        _SectionCard(
                          title:
                              '${l10n.sopStaffAcknowledgements} (${sop.acknowledgementsCount})',
                          child: sop.acknowledgements.isEmpty
                              ? Text(
                                  l10n.sopNoAcknowledgementsYet,
                                  style: AppTextStyles.bodySmall
                                      .copyWith(color: AppColors.textMuted),
                                )
                              : Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: sop.acknowledgements
                                      .map((ack) => _Chip('✓ ${ack.userName}'))
                                      .toList(),
                                ),
                        ),
                      ],
                    ],
                  ),
                ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String? title;
  final Widget? trailing;
  final Widget child;
  final Color? backgroundColor;

  const _SectionCard({
    this.title,
    this.trailing,
    required this.child,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor ?? AppColors.surfaceWhite,
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.surfaceContainerHigh),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null) ...[
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title!,
                      style: AppTextStyles.titleSmall.copyWith(
                        color: AppColors.primaryEmerald,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  if (trailing != null) trailing!,
                ],
              ),
              const SizedBox(height: 8),
            ],
            child,
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  const _Chip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.backgroundCream,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final String label;
  final String? value;
  const _MetaRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
            ),
          ),
          Text(
            value ?? '—',
            style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
