import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/blurred_bottom_sheet.dart';
import '../../../clients_patients/domain/repositories/patient_repository.dart';
import '../../../clients_patients/presentation/screens/patient_detail_screen.dart';
import '../../domain/entities/notification_entity.dart';
import '../cubit/notification_cubit.dart';
import '../cubit/notification_state.dart';

/// Offline-capable Notifications Inbox with mark-as-read and entity deep-linking.
class NotificationsScreen extends StatelessWidget {
  final NotificationCubit? cubit;

  const NotificationsScreen({super.key, this.cubit});

  @override
  Widget build(BuildContext context) {
    NotificationCubit? resolvedCubit = cubit;
    if (resolvedCubit == null) {
      try {
        resolvedCubit = context.watch<NotificationCubit?>();
      } catch (_) {}
    }

    final l10n = context.l10n;

    if (resolvedCubit == null) {
      return Scaffold(
        backgroundColor: AppColors.backgroundCream,
        appBar: AppBar(
          backgroundColor: AppColors.surfaceWhite,
          elevation: 0,
          iconTheme: const IconThemeData(color: AppColors.textCharcoal),
          title: Text(
            l10n.notifications,
            style: AppTextStyles.titleMedium.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.textCharcoal,
            ),
          ),
        ),
        body: _EmptyNotificationsView(l10n: l10n),
      );
    }

    final activeCubit = resolvedCubit;
    return BlocBuilder<NotificationCubit, NotificationState>(
      bloc: activeCubit,
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.backgroundCream,
          appBar: AppBar(
            backgroundColor: AppColors.surfaceWhite,
            elevation: 0,
            iconTheme: const IconThemeData(color: AppColors.textCharcoal),
            title: Text(
              l10n.notifications,
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.textCharcoal,
              ),
            ),
            actions: [
              if (state.unreadCount > 0)
                TextButton.icon(
                  key: const Key('mark_all_notifications_read_button'),
                  onPressed: () => activeCubit.markAllAsRead(),
                  icon: const Icon(
                    Icons.done_all_rounded,
                    size: 18,
                    color: AppColors.primaryEmerald,
                  ),
                  label: Text(
                    l10n.markAllRead,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.primaryEmerald,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          body: RefreshIndicator(
            color: AppColors.primaryEmerald,
            onRefresh: () => activeCubit.refresh(),
            child: state.notifications.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.65,
                        child: _EmptyNotificationsView(l10n: l10n),
                      ),
                    ],
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.notifications.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = state.notifications[index];
                      return _NotificationCard(
                        item: item,
                        onTap: () => _handleNotificationTap(
                          context,
                          activeCubit,
                          item,
                        ),
                      );
                    },
                  ),
          ),
        );
      },
    );
  }

  Future<void> _handleNotificationTap(
    BuildContext context,
    NotificationCubit cubit,
    NotificationEntity item,
  ) async {
    if (!item.isRead) {
      await cubit.markAsRead(item.id);
    }
    if (!context.mounted) return;

    await navigateForNotification(context, item);
  }

  /// Deep-link handler shared between inbox items and live floating banners.
  static Future<void> navigateForNotification(
    BuildContext context,
    NotificationEntity item,
  ) async {
    switch (item.entityType) {
      case 'case':
        if (item.entityId.isNotEmpty) {
          await context.push('/cases/${item.entityId}');
        }
        return;
      case 'patient':
        if (item.entityId.isNotEmpty) {
          IPatientRepository? patientRepo;
          try {
            patientRepo = RepositoryProvider.of<IPatientRepository>(context);
          } catch (_) {}
          if (patientRepo != null) {
            final patient = await patientRepo.getPatientById(item.entityId);
            if (patient != null && context.mounted) {
              await Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => PatientDetailScreen(
                    patient: patient,
                    repository: patientRepo,
                  ),
                ),
              );
              return;
            }
          }
        }
        if (context.mounted) {
          context.go(AppRoutes.patients);
        }
        return;
      case 'inventory_product':
      case 'inventory_batch':
      case 'sync_log':
      default:
        _showNotificationDetailsSheet(context, item);
    }
  }

  static void _showNotificationDetailsSheet(
    BuildContext context,
    NotificationEntity item,
  ) {
    final l10n = context.l10n;
    final localeCode = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';
    final meta = item.meta;

    String sheetHeading = l10n.inventoryAlertDetails;
    if (item.type == 'sync_mutation_rejected') {
      sheetHeading = l10n.syncRejectionDetails;
    } else if (item.type == 'batch_expiring_soon') {
      sheetHeading = l10n.batchExpiryDetails;
    }

    final detailRows = <(String, String)>[];
    if (meta['remaining_stock'] != null) {
      final unit = meta['base_unit']?.toString() ?? '';
      detailRows.add((l10n.remainingStockLabel, '${meta['remaining_stock']} $unit'.trim()));
    }
    if (meta['threshold'] != null) {
      final unit = meta['base_unit']?.toString() ?? '';
      detailRows.add((l10n.thresholdLabel, '${meta['threshold']} $unit'.trim()));
    }
    if (meta['batch_number'] != null) {
      detailRows.add((l10n.batchNumberLabel, meta['batch_number'].toString()));
    }
    if (meta['expiration_date'] != null) {
      detailRows.add((l10n.expirationDateLabel, meta['expiration_date'].toString()));
    }
    if (meta['target_entity_type'] != null) {
      detailRows.add((l10n.targetRecordLabel, '${meta['target_entity_type']} (${meta['target_entity_id'] ?? ''})'));
    }
    if (meta['reason'] != null) {
      detailRows.add((l10n.reasonLabel, meta['reason'].toString()));
    }

    showBlurredBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                sheetHeading,
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.localizedTitle(localeCode),
                style: AppTextStyles.headlineSmall.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.textCharcoal,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.localizedBody(localeCode),
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textCharcoal,
                ),
              ),
              if (detailRows.isNotEmpty) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundCream,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.borderWarm),
                  ),
                  child: Column(
                    children: detailRows
                        .map(
                          (row) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    row.$1,
                                    style: AppTextStyles.bodySmall.copyWith(
                                      color: AppColors.textMuted,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    row.$2,
                                    style: AppTextStyles.bodySmall.copyWith(
                                      color: AppColors.textCharcoal,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    textAlign: TextAlign.end,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationEntity item;
  final VoidCallback onTap;

  const _NotificationCard({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final localeCode = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';
    final (icon, accentColor) = _iconAndColorForType(item.type);
    final formattedTime = DateFormat.yMMMd(localeCode).add_jm().format(item.createdAt.toLocal());

    return Material(
      color: item.isRead
          ? AppColors.surfaceWhite
          : AppColors.primaryEmerald.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        key: Key('notification_item_${item.id}'),
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: item.isRead
                  ? AppColors.borderWarm
                  : AppColors.primaryEmerald.withValues(alpha: 0.35),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: accentColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.localizedTitle(localeCode),
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: item.isRead ? FontWeight.w600 : FontWeight.w800,
                              color: AppColors.textCharcoal,
                            ),
                          ),
                        ),
                        if (!item.isRead)
                          Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsetsDirectional.only(start: 6),
                            decoration: const BoxDecoration(
                              color: AppColors.secondaryCoral,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.localizedBody(localeCode),
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      formattedTime,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.textLight,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  (IconData, Color) _iconAndColorForType(String type) {
    return switch (type) {
      'case_assigned' || 'patient_assigned' => (
          Icons.assignment_ind_rounded,
          AppColors.primaryEmerald,
        ),
      'low_stock' => (
          Icons.inventory_2_outlined,
          AppColors.badgeObsAmberText,
        ),
      'negative_stock' || 'sync_mutation_rejected' => (
          Icons.warning_amber_rounded,
          AppColors.secondaryCoral,
        ),
      'batch_expiring_soon' => (
          Icons.event_busy_rounded,
          AppColors.badgeObsAmberText,
        ),
      _ => (
          Icons.notifications_active_outlined,
          AppColors.primaryEmerald,
        ),
    };
  }
}

class _EmptyNotificationsView extends StatelessWidget {
  final dynamic l10n;

  const _EmptyNotificationsView({required this.l10n});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.borderWarm),
              ),
              child: const Icon(
                Icons.notifications_none_rounded,
                size: 40,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.noNotificationsYet as String,
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textCharcoal,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              l10n.noNotificationsSubtitle as String,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textMuted,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
