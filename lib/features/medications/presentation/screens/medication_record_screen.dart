import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../database/daos/medication_schedule_dao.dart';
import '../../../../sync/sync_manager.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../data/medication_schedule_repository.dart';

enum _MarScope { mine, all }

enum _MarStatusFilter { active, all, completed, discontinued }

enum _MarDueFilter { all, overdue, dueToday }

class MedicationRecordScreen extends StatefulWidget {
  final IMedicationScheduleRepository? repository;
  final SyncManager? syncManager;
  final String? currentUserId;
  final void Function(String caseId)? onOpenCase;

  const MedicationRecordScreen({
    super.key,
    this.repository,
    this.syncManager,
    this.currentUserId,
    this.onOpenCase,
  });

  @override
  State<MedicationRecordScreen> createState() => _MedicationRecordScreenState();
}

class _MedicationRecordScreenState extends State<MedicationRecordScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  _MarScope _scope = _MarScope.all;
  _MarStatusFilter _statusFilter = _MarStatusFilter.active;
  _MarDueFilter _dueFilter = _MarDueFilter.all;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  IMedicationScheduleRepository? _resolveRepo(BuildContext context) {
    if (widget.repository != null) return widget.repository;
    try {
      return RepositoryProvider.of<IMedicationScheduleRepository>(context);
    } catch (_) {
      return null;
    }
  }

  String? _resolveCurrentUserId(BuildContext context) {
    if (widget.currentUserId != null) return widget.currentUserId;
    try {
      final authState = context.read<AuthBloc?>()?.state;
      if (authState is AuthAuthenticated) {
        return authState.session.user.id;
      }
    } catch (_) {}
    return null;
  }

  bool _matchesScope(MedicationOrderWithDoses item, String? userId) {
    if (_scope != _MarScope.mine || userId == null || userId.isEmpty) return true;
    return item.order.prescribedByUserId == userId ||
        item.casePrimaryVetId == userId ||
        item.caseAssignedVetIds.contains(userId);
  }

  bool _matchesStatusFilter(MedicationOrderWithDoses item) {
    switch (_statusFilter) {
      case _MarStatusFilter.all:
        return true;
      case _MarStatusFilter.active:
        return item.order.status == 'active';
      case _MarStatusFilter.completed:
        return item.order.status == 'completed';
      case _MarStatusFilter.discontinued:
        return item.order.status == 'discontinued';
    }
  }

  String _frequencyLabel(BuildContext context, String freq) {
    final l10n = context.l10n;
    switch (freq) {
      case 'once':
        return l10n.medFreqOnce;
      case 'q6h':
        return l10n.medFreqQ6h;
      case 'q8h':
        return l10n.medFreqQ8h;
      case 'q12h':
        return l10n.medFreqQ12h;
      case 'q48h':
        return l10n.medFreqQ48h;
      case 'q24h':
      default:
        return l10n.medFreqQ24h;
    }
  }

  ({String label, Color bg, Color fg}) _statusBadgeStyle(
    BuildContext context,
    String status,
  ) {
    final l10n = context.l10n;
    switch (status) {
      case 'completed':
        return (
          label: l10n.medStatusCompleted,
          bg: AppColors.badgeStableMint,
          fg: AppColors.badgeStableMintText,
        );
      case 'discontinued':
        return (
          label: l10n.medStatusDiscontinued,
          bg: AppColors.surfaceContainer,
          fg: AppColors.textMuted,
        );
      case 'active':
      default:
        return (
          label: l10n.medStatusActive,
          bg: AppColors.primaryEmeraldLight,
          fg: AppColors.primaryEmeraldDark,
        );
    }
  }

  void _openCase(BuildContext context, String caseId) {
    if (widget.onOpenCase != null) {
      widget.onOpenCase!(caseId);
      return;
    }
    context.push(AppRoutes.caseMedicationsPath(caseId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = _resolveRepo(context);
    final currentUserId = _resolveCurrentUserId(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceWhite,
        elevation: 0,
        title: Text(
          l10n.medicationRecordTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.textCharcoal,
          ),
        ),
        actions: [
          if (widget.syncManager != null)
            IconButton(
              icon: const Icon(Icons.sync_rounded, color: AppColors.primaryEmerald),
              tooltip: l10n.syncNow,
              onPressed: () {
                widget.syncManager?.syncNow();
                AppSnackbar.showInfo(context, l10n.syncingData);
              },
            ),
          if (currentUserId != null && currentUserId.isNotEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.borderWarm),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ScopeToggleButton(
                      label: l10n.myPlanScope,
                      selected: _scope == _MarScope.mine,
                      onTap: () => setState(() => _scope = _MarScope.mine),
                    ),
                    _ScopeToggleButton(
                      label: l10n.allClinicScope,
                      selected: _scope == _MarScope.all,
                      onTap: () => setState(() => _scope = _MarScope.all),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      body: repo == null
          ? const SizedBox.shrink()
          : StreamBuilder<List<MedicationOrderWithDoses>>(
              stream: repo.watchAllClinicOrders(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primaryEmerald),
                  );
                }

                final allOrders = snapshot.data ?? const <MedicationOrderWithDoses>[];
                final scopedOrders =
                    allOrders.where((o) => _matchesScope(o, currentUserId)).toList();

                final activeCoursesCount =
                    scopedOrders.where((o) => o.order.status == 'active').length;
                final completedCoursesCount =
                    scopedOrders.where((o) => o.order.status == 'completed').length;
                final overdueDosesCount = scopedOrders
                    .where((o) => o.order.status == 'active')
                    .fold<int>(0, (sum, o) => sum + o.overdueCount);
                final dueTodayDosesCount = scopedOrders
                    .where((o) => o.order.status == 'active')
                    .fold<int>(0, (sum, o) => sum + o.dueTodayCount());

                final query = _searchQuery.trim().toLowerCase();
                final filtered = scopedOrders.where((item) {
                  if (!_matchesStatusFilter(item)) {
                    return false;
                  }
                  if (_dueFilter == _MarDueFilter.overdue && item.overdueCount == 0) {
                    return false;
                  }
                  if (_dueFilter == _MarDueFilter.dueToday && !item.hasDueToday()) {
                    return false;
                  }
                  if (query.isNotEmpty) {
                    final haystack = [
                      item.patientName ?? '',
                      item.caseNumber ?? '',
                      item.order.productName ?? '',
                      item.order.prescribedByName ?? '',
                    ].join(' ').toLowerCase();
                    if (!haystack.contains(query)) {
                      return false;
                    }
                  }
                  return true;
                }).toList();

                return Column(
                  children: [
                    // KPI Summary Row
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: _KpiTile(
                              label: l10n.activeCoursesLabel,
                              value: activeCoursesCount,
                              color: AppColors.primaryEmerald,
                              selected: _statusFilter == _MarStatusFilter.active &&
                                  _dueFilter == _MarDueFilter.all,
                              onTap: () => setState(() {
                                _statusFilter = _MarStatusFilter.active;
                                _dueFilter = _MarDueFilter.all;
                              }),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _KpiTile(
                              label: l10n.overdueDosesLabel,
                              value: overdueDosesCount,
                              color: overdueDosesCount > 0
                                  ? AppColors.badgeCriticalRoseText
                                  : AppColors.textMuted,
                              selected: _dueFilter == _MarDueFilter.overdue,
                              onTap: () => setState(() {
                                _statusFilter = _MarStatusFilter.active;
                                _dueFilter = _dueFilter == _MarDueFilter.overdue
                                    ? _MarDueFilter.all
                                    : _MarDueFilter.overdue;
                              }),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _KpiTile(
                              label: l10n.dueTodayLabel,
                              value: dueTodayDosesCount,
                              color: dueTodayDosesCount > 0
                                  ? AppColors.badgeObsAmberText
                                  : AppColors.textMuted,
                              selected: _dueFilter == _MarDueFilter.dueToday,
                              onTap: () => setState(() {
                                _statusFilter = _MarStatusFilter.active;
                                _dueFilter = _dueFilter == _MarDueFilter.dueToday
                                    ? _MarDueFilter.all
                                    : _MarDueFilter.dueToday;
                              }),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _KpiTile(
                              label: l10n.completedCoursesLabel,
                              value: completedCoursesCount,
                              color: AppColors.textCharcoal,
                              selected: _statusFilter == _MarStatusFilter.completed,
                              onTap: () => setState(() {
                                _statusFilter = _MarStatusFilter.completed;
                                _dueFilter = _MarDueFilter.all;
                              }),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Search Box
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (v) => setState(() => _searchQuery = v),
                        decoration: InputDecoration(
                          hintText: l10n.searchMedicationRecordHint,
                          prefixIcon: const Icon(Icons.search_rounded, size: 20),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.close_rounded, size: 18),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _searchQuery = '');
                                  },
                                )
                              : null,
                          filled: true,
                          fillColor: AppColors.surfaceWhite,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.borderWarm),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.borderWarm),
                          ),
                        ),
                      ),
                    ),

                    // Filter Chips
                    SizedBox(
                      height: 44,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        children: [
                          _StatusChip(
                            label: l10n.medStatusActive,
                            selected: _statusFilter == _MarStatusFilter.active,
                            onSelected: () => setState(
                              () => _statusFilter = _MarStatusFilter.active,
                            ),
                          ),
                          const SizedBox(width: 6),
                          _StatusChip(
                            label: l10n.allStatusesLabel,
                            selected: _statusFilter == _MarStatusFilter.all,
                            onSelected: () => setState(
                              () => _statusFilter = _MarStatusFilter.all,
                            ),
                          ),
                          const SizedBox(width: 6),
                          _StatusChip(
                            label: l10n.medStatusCompleted,
                            selected: _statusFilter == _MarStatusFilter.completed,
                            onSelected: () => setState(
                              () => _statusFilter = _MarStatusFilter.completed,
                            ),
                          ),
                          const SizedBox(width: 6),
                          _StatusChip(
                            label: l10n.medStatusDiscontinued,
                            selected: _statusFilter == _MarStatusFilter.discontinued,
                            onSelected: () => setState(
                              () => _statusFilter = _MarStatusFilter.discontinued,
                            ),
                          ),
                          const SizedBox(width: 10),
                          FilterChip(
                            label: Text(l10n.overdueOnlyLabel),
                            selected: _dueFilter == _MarDueFilter.overdue,
                            onSelected: (val) => setState(
                              () => _dueFilter =
                                  val ? _MarDueFilter.overdue : _MarDueFilter.all,
                            ),
                            selectedColor: AppColors.badgeCriticalRose,
                            checkmarkColor: AppColors.badgeCriticalRoseText,
                            labelStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: _dueFilter == _MarDueFilter.overdue
                                  ? AppColors.badgeCriticalRoseText
                                  : AppColors.textCharcoal,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 4),

                    // Records List
                    Expanded(
                      child: filtered.isEmpty
                          ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.medication_liquid_outlined,
                                      size: 44,
                                      color: AppColors.textLight,
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      l10n.noMedicationRecordMatches,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.fromLTRB(12, 6, 12, 24),
                              itemCount: filtered.length,
                              separatorBuilder: (_, __) => const SizedBox(height: 8),
                              itemBuilder: (context, index) {
                                final item = filtered[index];
                                final badgeStyle =
                                    _statusBadgeStyle(context, item.order.status);
                                return _MedicationRecordCard(
                                  item: item,
                                  frequencyText:
                                      _frequencyLabel(context, item.order.frequency),
                                  statusStyle: badgeStyle,
                                  onTap: () => _openCase(context, item.order.caseId),
                                )
                                    .animate()
                                    .fadeIn(duration: 250.ms)
                                    .slideY(
                                      begin: 0.08,
                                      end: 0,
                                      curve: Curves.easeOutQuad,
                                    );
                              },
                            ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}

class _ScopeToggleButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ScopeToggleButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? AppColors.surfaceWhite : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelSmall.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: selected ? AppColors.primaryEmerald : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}

class _KpiTile extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _KpiTile({
    required this.label,
    required this.value,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? color : AppColors.borderWarm,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.labelSmall.copyWith(
                fontSize: 10,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '$value',
              style: AppTextStyles.titleMedium.copyWith(
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _StatusChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      selectedColor: AppColors.primaryEmerald,
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: selected ? AppColors.surfaceWhite : AppColors.textCharcoal,
      ),
    );
  }
}

class _MedicationRecordCard extends StatelessWidget {
  final MedicationOrderWithDoses item;
  final String frequencyText;
  final ({String label, Color bg, Color fg}) statusStyle;
  final VoidCallback onTap;

  const _MedicationRecordCard({
    required this.item,
    required this.frequencyText,
    required this.statusStyle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final order = item.order;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final dateFmt = DateFormat.yMMMd(Localizations.localeOf(context).languageCode);
    final timeFmt = DateFormat.Md(Localizations.localeOf(context).languageCode)
        .add_jm();

    final startStr = dateFmt.format(order.startedAt.toLocal());
    final endStr = dateFmt.format(item.endsAt.toLocal());
    final rangeArrow = isRtl ? '←' : '→';
    final progress = order.totalDoses > 0
        ? (item.administeredCount / order.totalDoses).clamp(0.0, 1.0)
        : 0.0;

    return Material(
      color: AppColors.surfaceWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: item.overdueCount > 0
              ? AppColors.badgeCriticalRose
              : AppColors.borderWarm,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row 1: Patient + Case Number + Status Badge
              Row(
                children: [
                  Expanded(
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Text(
                          item.patientName ?? '—',
                          style: AppTextStyles.titleSmall.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.textCharcoal,
                          ),
                        ),
                        if (item.patientSpecies != null &&
                            item.patientSpecies!.isNotEmpty)
                          Text(
                            '(${item.patientSpecies})',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textMuted,
                            ),
                          ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.badgeStableMint,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            item.caseNumber ?? order.caseId,
                            style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.badgeStableMintText,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: statusStyle.bg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      statusStyle.label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: statusStyle.fg,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    isRtl
                        ? Icons.chevron_left_rounded
                        : Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.textMuted,
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Row 2: Medication Name + Dose + Route + Frequency
              Wrap(
                spacing: 6,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    order.productName ?? '—',
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textCharcoal,
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '${order.doseAmountBaseUnits} ${order.baseUnit ?? ''}'.trim(),
                      style: AppTextStyles.labelSmall.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textCharcoal,
                      ),
                    ),
                  ),
                  if (order.route != null && order.route!.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryEmeraldLight,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        order.route!.toUpperCase(),
                        style: AppTextStyles.labelSmall.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryEmeraldDark,
                        ),
                      ),
                    ),
                  Text(
                    '• $frequencyText',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Row 3: From -> To Date Range + Duration + Prescriber
              Row(
                children: [
                  const Icon(
                    Icons.date_range_outlined,
                    size: 14,
                    color: AppColors.textMuted,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      '$startStr $rangeArrow $endStr (${l10n.durationDaysCount(order.durationDays)})',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textCharcoal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(
                    Icons.person_outline_rounded,
                    size: 14,
                    color: AppColors.textMuted,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${l10n.prescribedByLabel}: ${order.prescribedByName ?? '—'}',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Row 4: Progress Bar + Doses Count + Overdue / Next Due
              Row(
                children: [
                  Text(
                    '${item.administeredCount} / ${order.totalDoses}',
                    style: AppTextStyles.labelSmall.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.textCharcoal,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        backgroundColor: AppColors.surfaceContainerHigh,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          item.overdueCount > 0
                              ? AppColors.badgeCriticalRoseText
                              : AppColors.primaryEmerald,
                        ),
                      ),
                    ),
                  ),
                  if (item.overdueCount > 0) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.badgeCriticalRose,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        l10n.overdueCountBadge(item.overdueCount),
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: AppColors.badgeCriticalRoseText,
                        ),
                      ),
                    ),
                  ] else if (item.nextDueAt != null && order.status == 'active') ...[
                    const SizedBox(width: 8),
                    Text(
                      '${l10n.nextDueLabel}: ${timeFmt.format(item.nextDueAt!.toLocal())}',
                      style: AppTextStyles.labelSmall.copyWith(
                        fontSize: 10,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
