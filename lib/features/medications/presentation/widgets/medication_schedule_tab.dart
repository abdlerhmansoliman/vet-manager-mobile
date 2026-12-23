import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/blurred_bottom_sheet.dart';
import '../../../../database/app_database.dart';
import '../../../../database/daos/medication_schedule_dao.dart';
import '../../data/medication_schedule_repository.dart';
import 'create_medication_course_sheet.dart';

class MedicationScheduleTab extends StatelessWidget {
  final String caseId;
  final String patientId;
  final IMedicationScheduleRepository repository;
  final bool canPrescribe;

  const MedicationScheduleTab({
    super.key,
    required this.caseId,
    required this.patientId,
    required this.repository,
    this.canPrescribe = true,
  });

  Future<void> _openCreateSheet(BuildContext context) async {
    await showBlurredBottomSheet<bool>(
      context: context,
      builder: (_) => CreateMedicationCourseSheet(
        caseId: caseId,
        patientId: patientId,
        repository: repository,
      ),
    );
  }

  String _localizeError(BuildContext context, Object error) {
    final l10n = context.l10n;
    if (error is MedicationScheduleException) {
      switch (error.code) {
        case MedicationScheduleErrorCode.doseNotPending:
          return l10n.doseNotPendingError;
        case MedicationScheduleErrorCode.orderNotActive:
          return l10n.medicationOrderNotActiveError;
      }
    }
    return l10n.medicationActionFailedError;
  }

  Future<void> _confirmAdminister(BuildContext context, ScheduledDoseData dose) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${l10n.confirmAdministerDose} (#${dose.sequenceNumber})'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryEmerald,
              foregroundColor: Colors.white,
            ),
            child: Text(l10n.administerNow),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    try {
      await repository.administerDose(doseId: dose.id);
      if (context.mounted) {
        AppSnackbar.showSuccess(context, l10n.scheduledDoseAdministered);
      }
    } catch (e) {
      if (context.mounted) {
        AppSnackbar.showError(context, _localizeError(context, e));
      }
    }
  }

  Future<void> _promptSkip(BuildContext context, ScheduledDoseData dose) async {
    final l10n = context.l10n;
    final controller = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${l10n.skipDose} (#${dose.sequenceNumber})'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(labelText: l10n.skipReasonLabel),
          maxLines: 2,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isEmpty) {
                AppSnackbar.showError(ctx, l10n.reasonRequired);
                return;
              }
              Navigator.of(ctx).pop(text);
            },
            child: Text(l10n.skipDose),
          ),
        ],
      ),
    );
    controller.dispose();

    if (reason == null || reason.isEmpty) return;
    try {
      await repository.skipDose(doseId: dose.id, reason: reason);
      if (context.mounted) {
        AppSnackbar.showSuccess(context, l10n.scheduledDoseSkipped);
      }
    } catch (e) {
      if (context.mounted) {
        AppSnackbar.showError(context, _localizeError(context, e));
      }
    }
  }

  Future<void> _promptStopCourse(BuildContext context, MedicationOrderData order) async {
    final l10n = context.l10n;
    final controller = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.stopCourse),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(labelText: l10n.stopCourseReasonLabel),
          maxLines: 2,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isEmpty) {
                AppSnackbar.showError(ctx, l10n.reasonRequired);
                return;
              }
              Navigator.of(ctx).pop(text);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.secondaryCoral,
              foregroundColor: Colors.white,
            ),
            child: Text(l10n.stopCourse),
          ),
        ],
      ),
    );
    controller.dispose();

    if (reason == null || reason.isEmpty) return;
    try {
      await repository.discontinueOrder(orderId: order.id, reason: reason);
      if (context.mounted) {
        AppSnackbar.showSuccess(context, l10n.medicationCourseStopped);
      }
    } catch (e) {
      if (context.mounted) {
        AppSnackbar.showError(context, _localizeError(context, e));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';

    return StreamBuilder<List<MedicationOrderWithDoses>>(
      stream: repository.watchOrdersForCase(caseId),
      builder: (context, snapshot) {
        final orders = snapshot.data ?? const [];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (canPrescribe) ...[
              ElevatedButton.icon(
                onPressed: () => _openCreateSheet(context),
                icon: const Icon(Icons.add_circle_outline_rounded, size: 18),
                label: Text(l10n.addMedicationCourse),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryEmerald,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 14),
            ],

            if (orders.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borderWarm),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.medication_outlined, size: 32, color: AppColors.textMuted),
                    const SizedBox(height: 10),
                    Text(
                      l10n.noMedicationCoursesYet,
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            else
              for (final bundle in orders) ...[
                _buildOrderCard(context, bundle, locale),
                const SizedBox(height: 12),
              ],
          ],
        );
      },
    );
  }

  Widget _buildOrderCard(
    BuildContext context,
    MedicationOrderWithDoses bundle,
    String locale,
  ) {
    final l10n = context.l10n;
    final order = bundle.order;
    final isActive = order.status == 'active';
    final dateFmt = DateFormat.MMMd(locale).add_Hm();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderWarm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.productName ?? l10n.medicationLabel,
                        style: AppTextStyles.titleMedium.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.textCharcoal,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${order.doseAmountBaseUnits} ${order.baseUnit ?? ''}'
                        '${order.route != null ? ' • ${order.route}' : ''}'
                        ' • ${_frequencyLabel(context, order.frequency)}'
                        ' • ${bundle.administeredCount}/${order.totalDoses}',
                        style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
                      ),
                    ],
                  ),
                ),
                if (canPrescribe && isActive)
                  TextButton(
                    onPressed: () => _promptStopCourse(context, order),
                    style: TextButton.styleFrom(foregroundColor: AppColors.secondaryCoral),
                    child: Text(l10n.stopCourse),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundCream,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _orderStatusLabel(context, order.status),
                      style: AppTextStyles.labelSmall.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          for (final dose in bundle.doses)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.borderWarm, width: 0.5)),
              ),
              child: Row(
                children: [
                  Text(
                    '#${dose.sequenceNumber}',
                    style: AppTextStyles.labelMedium.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dateFmt.format(dose.scheduledAt.toLocal()),
                          style: AppTextStyles.bodySmall.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textCharcoal,
                          ),
                        ),
                        if (dose.skipReason != null && dose.skipReason!.isNotEmpty)
                          Text(
                            dose.skipReason!,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textMuted,
                              fontSize: 11,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (canPrescribe && isActive && dose.status == 'pending') ...[
                    TextButton(
                      onPressed: () => _promptSkip(context, dose),
                      child: Text(l10n.skipDose),
                    ),
                    const SizedBox(width: 4),
                    ElevatedButton(
                      onPressed: () => _confirmAdminister(context, dose),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryEmerald,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        minimumSize: Size.zero,
                      ),
                      child: Text(l10n.administerNow),
                    ),
                  ] else
                    _buildDoseBadge(context, dose),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDoseBadge(BuildContext context, ScheduledDoseData dose) {
    final l10n = context.l10n;
    final isOverdue = dose.status == 'pending' &&
        dose.scheduledAt.toUtc().isBefore(DateTime.now().toUtc());

    late final String label;
    late final Color bg;
    late final Color fg;

    if (dose.status == 'administered') {
      label = l10n.doseStatusAdministered;
      bg = AppColors.badgeStableMint;
      fg = AppColors.badgeStableMintText;
    } else if (dose.status == 'skipped') {
      label = l10n.doseStatusSkipped;
      bg = AppColors.backgroundCream;
      fg = AppColors.textMuted;
    } else if (dose.status == 'cancelled') {
      label = l10n.doseStatusCancelled;
      bg = AppColors.backgroundCream;
      fg = AppColors.textMuted;
    } else if (isOverdue) {
      label = l10n.doseStatusOverdue;
      bg = const Color(0xFFFEE2E2);
      fg = const Color(0xFF991B1B);
    } else {
      label = l10n.doseStatusPending;
      bg = const Color(0xFFFEF3C7);
      fg = const Color(0xFF92400E);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(color: fg, fontWeight: FontWeight.w700),
      ),
    );
  }

  String _frequencyLabel(BuildContext context, String freq) {
    final l10n = context.l10n;
    switch (freq) {
      case 'once':
        return l10n.freqOnce;
      case 'q6h':
        return l10n.freqQ6h;
      case 'q8h':
        return l10n.freqQ8h;
      case 'q12h':
        return l10n.freqQ12h;
      case 'q48h':
        return l10n.freqQ48h;
      case 'q24h':
      default:
        return l10n.freqQ24h;
    }
  }

  String _orderStatusLabel(BuildContext context, String status) {
    final l10n = context.l10n;
    switch (status) {
      case 'active':
        return l10n.courseStatusActive;
      case 'discontinued':
        return l10n.courseStatusDiscontinued;
      default:
        return l10n.courseStatusCompleted;
    }
  }
}
