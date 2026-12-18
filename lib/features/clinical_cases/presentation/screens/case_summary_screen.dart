import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../domain/entities/case_full_summary_entity.dart';
import '../../domain/repositories/case_repository.dart';

class CaseSummaryScreen extends StatefulWidget {
  final String caseId;
  final ICaseRepository? repository;
  final CaseFullSummaryEntity? initialSummary;

  const CaseSummaryScreen({
    super.key,
    required this.caseId,
    this.repository,
    this.initialSummary,
  });

  @override
  State<CaseSummaryScreen> createState() => _CaseSummaryScreenState();
}

class _CaseSummaryScreenState extends State<CaseSummaryScreen> {
  late Future<CaseFullSummaryEntity?> _summaryFuture;
  bool _isSharingPdf = false;

  ICaseRepository? _resolveRepo(BuildContext context) {
    if (widget.repository != null) return widget.repository;
    try {
      return RepositoryProvider.of<ICaseRepository>(context);
    } catch (_) {
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialSummary != null) {
      _summaryFuture = Future.value(widget.initialSummary);
    } else {
      final repo = _resolveRepo(context);
      _summaryFuture = repo != null
          ? repo.getCaseFullSummary(widget.caseId)
          : Future.value(null);
    }
  }

  Future<void> _shareOrDownloadPdf(CaseFullSummaryEntity summary) async {
    if (_isSharingPdf) return;
    final repo = _resolveRepo(context);
    if (repo == null) {
      AppSnackbar.showError(context, context.l10n.pdfExportUnavailable);
      return;
    }

    setState(() => _isSharingPdf = true);
    try {
      final bytes = await repo.getCaseSummaryPdf(summary.caseId);
      if (!mounted) return;
      final safeCaseNumber = summary.caseNumber.replaceAll(RegExp(r'[^\w\-]'), '_');
      await Printing.sharePdf(
        bytes: bytes,
        filename: 'Case_${safeCaseNumber}_Summary.pdf',
      );
    } catch (e) {
      if (!mounted) return;
      final msg = e is NetworkException
          ? context.l10n.pdfExportNoConnection
          : (e is AppException ? e.message : context.l10n.pdfExportFailedGeneric);
      AppSnackbar.showError(context, msg);
    } finally {
      if (mounted) {
        setState(() => _isSharingPdf = false);
      }
    }
  }

  String _formatDateTime(DateTime? dt) {
    if (dt == null) return '—';
    return DateFormat('yyyy-MM-dd HH:mm').format(dt.toLocal());
  }

  String _formatExamOption(BuildContext context, String? raw) {
    if (raw == null || raw.isEmpty) return '—';
    final l10n = context.l10n;
    switch (raw) {
      case 'pink_moist':
        return l10n.examPinkMoist;
      case 'pale':
        return l10n.examPale;
      case 'congested':
        return l10n.examCongested;
      case 'toxic_line':
        return l10n.examToxicLine;
      case 'icteric':
        return l10n.examIcteric;
      case 'cyanotic':
        return l10n.examCyanotic;
      case 'bar':
        return l10n.examBar;
      case 'qar':
        return l10n.examQar;
      case 'depressed':
        return l10n.examDepressed;
      case 'obtunded':
        return l10n.examObtunded;
      case 'anxious':
        return l10n.examAnxious;
      case 'normal':
        return l10n.examNormal;
      case 'reduced':
        return l10n.examReduced;
      case 'anorexic':
        return l10n.examAnorexic;
      default:
        return raw.replaceAll('_', ' ');
    }
  }

  String _formatFlowsheetValue(BuildContext context, String metricKey, String? raw) {
    if (raw == null || raw.isEmpty) return '—';
    if (metricKey == 'mucous_membrane' || metricKey == 'general_attitude' || metricKey == 'appetite') {
      return _formatExamOption(context, raw);
    }
    return raw;
  }

  String _formatVisitType(BuildContext context, String visitType) {
    final l10n = context.l10n;
    switch (visitType) {
      case 'outpatient':
        return l10n.visitTypeOutpatient;
      case 'inpatient':
        return l10n.visitTypeInpatient;
      case 'follow_up':
        return l10n.visitTypeFollowUp;
      case 'consultation':
        return l10n.visitTypeConsultation;
      case 'emergency':
        return l10n.visitTypeEmergency;
      case 'surgery':
        return l10n.visitTypeSurgery;
      case 'field_farm_visit':
        return l10n.visitTypeFieldFarm;
      case 'case_note':
        return l10n.generalCaseCheck;
      default:
        return visitType.replaceAll('_', ' ');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        title: Text(l10n.fullCaseFlowsheet),
        backgroundColor: AppColors.surfaceWhite,
        foregroundColor: AppColors.textCharcoal,
        elevation: 0,
      ),
      body: FutureBuilder<CaseFullSummaryEntity?>(
        future: _summaryFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final summary = snapshot.data;
          if (summary == null) {
            return Center(
              child: Text(
                l10n.noVisitsRecorded,
                style: AppTextStyles.bodyMedium,
              ),
            );
          }

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeaderCard(context, summary),
                      const SizedBox(height: 16),
                      _buildVitalsFlowsheetSection(context, summary),
                      const SizedBox(height: 16),
                      _buildMedicationsSection(context, summary),
                      const SizedBox(height: 16),
                      _buildMediaGallerySection(context, summary),
                      const SizedBox(height: 16),
                      Text(
                        '${l10n.chronologicalVisitsTimeline} (${summary.visits.length})',
                        style: AppTextStyles.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
              if (summary.visits.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(l10n.noVisitsRecorded, style: AppTextStyles.bodySmall),
                  ),
                )
              else
                SliverList.builder(
                  itemCount: summary.visits.length,
                  itemBuilder: (context, index) {
                    final visit = summary.visits[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      child: _buildVisitCard(context, index, visit),
                    );
                  },
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 32)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context, CaseFullSummaryEntity summary) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderWarm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${summary.caseNumber} • ${summary.patientName}',
                  style: AppTextStyles.titleLarge,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryEmeraldLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  l10n.offlineModeBadge,
                  style: AppTextStyles.labelSmall.copyWith(color: AppColors.primaryEmerald),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${summary.patientSpecies} • ${summary.clientName}',
            style: AppTextStyles.bodySmall,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              key: const Key('share_case_summary_pdf_button'),
              onPressed: _isSharingPdf ? null : () => _shareOrDownloadPdf(summary),
              icon: _isSharingPdf
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.share_outlined),
              label: Text(l10n.shareOrDownloadPdf),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryEmerald,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVitalsFlowsheetSection(BuildContext context, CaseFullSummaryEntity summary) {
    final l10n = context.l10n;
    final columns = summary.vitalColumns;
    final metrics = <(String, String)>[
      ('temperature_c', l10n.temperatureCelsiusLabel),
      ('heart_rate_bpm', l10n.heartRateBpmLabel),
      ('respiratory_rate', l10n.respiratoryRateBpmLabel),
      ('crt_seconds', l10n.crtSecondsLabel),
      ('mucous_membrane', l10n.mucousMembraneLabel),
      ('body_condition_score', l10n.bodyConditionScoreLabel),
      ('pain_score', l10n.painScoreLabel),
      ('general_attitude', l10n.generalAttitudeLabel),
      ('appetite', l10n.appetiteLabel),
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderWarm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${l10n.vitalsFlowsheet} (${columns.length})',
            style: AppTextStyles.headlineSmall,
          ),
          const SizedBox(height: 10),
          if (columns.isEmpty)
            Text(l10n.noVitalsRecorded, style: AppTextStyles.bodySmall)
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Sticky left metric column
                SizedBox(
                  width: 135,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _flowsheetCell(l10n.vitalMetricLabel, isHeader: true, isMetric: true),
                      for (final m in metrics)
                        _flowsheetCell(m.$2, isMetric: true),
                    ],
                  ),
                ),
                // Horizontally scrollable lazy-built visit columns (smooth for 100+ visits)
                Expanded(
                  child: SizedBox(
                    height: 52.0 + (40.0 * metrics.length),
                    child: ListView.builder(
                      key: const Key('vitals_flowsheet_horizontal_list'),
                      scrollDirection: Axis.horizontal,
                      itemCount: columns.length,
                      itemBuilder: (context, colIndex) {
                        final col = columns[colIndex];
                        final colTitle = col.visitTitle.isNotEmpty
                            ? col.visitTitle
                            : l10n.generalCaseCheck;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _flowsheetHeaderCell(
                              '$colTitle\n${_formatDateTime(col.recordedAt)}',
                            ),
                            for (final m in metrics)
                              _flowsheetCell(_formatFlowsheetValue(context, m.$1, col.valueForMetric(m.$1))),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _flowsheetHeaderCell(String text) {
    return Container(
      width: 125,
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primaryEmeraldLight,
        border: Border.all(color: AppColors.borderWarm, width: 0.5),
      ),
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        text,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.labelSmall.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _flowsheetCell(String text, {bool isHeader = false, bool isMetric = false}) {
    return Container(
      width: isMetric ? 135 : 125,
      height: isHeader ? 52 : 40,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: isHeader || isMetric ? AppColors.backgroundCream : AppColors.surfaceWhite,
        border: Border.all(color: AppColors.borderWarm, width: 0.5),
      ),
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        text,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: isMetric || isHeader
            ? AppTextStyles.labelSmall.copyWith(fontWeight: FontWeight.bold)
            : AppTextStyles.bodySmall,
      ),
    );
  }

  Widget _buildMedicationsSection(BuildContext context, CaseFullSummaryEntity summary) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderWarm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${l10n.medicationsAndDosesLog} (${summary.medications.length})',
            style: AppTextStyles.headlineSmall,
          ),
          const SizedBox(height: 10),
          if (summary.medications.isEmpty)
            Text(l10n.noMedicationsRecorded, style: AppTextStyles.bodySmall)
          else
            for (final dose in summary.medications)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(dose.productName, style: AppTextStyles.titleSmall),
                          Text(
                            '${dose.visitTitle.isNotEmpty ? dose.visitTitle : l10n.generalCaseCheck} • ${_formatDateTime(dose.administeredAt)}',
                            style: AppTextStyles.labelSmall,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${dose.doseAmount} ${dose.unit}',
                      style: AppTextStyles.titleSmall.copyWith(color: AppColors.primaryEmerald),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }

  Widget _buildMediaGallerySection(BuildContext context, CaseFullSummaryEntity summary) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderWarm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${l10n.visualProgressGallery} (${summary.mediaItems.length})',
            style: AppTextStyles.headlineSmall,
          ),
          const SizedBox(height: 10),
          if (summary.mediaItems.isEmpty)
            Text(l10n.noMediaRecorded, style: AppTextStyles.bodySmall)
          else
            SizedBox(
              height: 150,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: summary.mediaItems.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final media = summary.mediaItems[index];
                  final file = File(media.localFilePath);
                  final hasLocalFile = media.localFilePath.isNotEmpty && file.existsSync();
                  return Container(
                    width: 140,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.borderWarm),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: hasLocalFile
                              ? Image.file(file, width: 140, fit: BoxFit.cover)
                              : (media.remoteUrl != null
                                  ? CachedNetworkImage(
                                      imageUrl: media.remoteUrl!,
                                      cacheKey: media.id,
                                      width: 140,
                                      fit: BoxFit.cover,
                                    )
                                  : const Center(child: Icon(Icons.image_outlined))),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            (media.title != null && media.title!.isNotEmpty)
                                ? media.title!
                                : (media.visitTitle.isNotEmpty
                                    ? media.visitTitle
                                    : l10n.generalCaseCheck),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelSmall,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildVisitCard(BuildContext context, int index, CaseSummaryVisitEntry visit) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderWarm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '#${index + 1} • ${visit.title}',
                  style: AppTextStyles.titleSmall,
                ),
              ),
              if (visit.isSigned)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.primaryEmeraldLight,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    l10n.signedLabel,
                    style: AppTextStyles.labelSmall.copyWith(color: AppColors.primaryEmerald),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${_formatVisitType(context, visit.visitType)} • ${_formatDateTime(visit.visitDate)}',
            style: AppTextStyles.labelSmall,
          ),
          for (final note in visit.notes) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.backgroundCream,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (note.subjective != null && note.subjective!.isNotEmpty)
                    Text('S: ${note.subjective}', style: AppTextStyles.bodySmall),
                  if (note.objective != null && note.objective!.isNotEmpty)
                    Text('O: ${note.objective}', style: AppTextStyles.bodySmall),
                  if (note.assessment != null && note.assessment!.isNotEmpty)
                    Text('A: ${note.assessment}', style: AppTextStyles.bodySmall),
                  if (note.plan != null && note.plan!.isNotEmpty)
                    Text('P: ${note.plan}', style: AppTextStyles.bodySmall),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
