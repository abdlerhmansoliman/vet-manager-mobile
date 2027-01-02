import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../database/app_database.dart';
import '../../../../database/daos/care_plan_dao.dart';
import '../../data/care_plan_repository.dart';
import '../widgets/create_care_task_sheet.dart';

class ClinicalPlanScreen extends StatefulWidget {
  final String? initialDate;

  const ClinicalPlanScreen({super.key, this.initialDate});

  @override
  State<ClinicalPlanScreen> createState() => _ClinicalPlanScreenState();
}

class _ClinicalPlanScreenState extends State<ClinicalPlanScreen> {
  late DateTime _selectedDate;
  late DateTime _weekStart; // Saturday
  String _scope = 'all';

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate != null && widget.initialDate!.isNotEmpty
        ? CarePlanDao.parseDateYmd(widget.initialDate!)
        : DateTime.now();
    _weekStart = _saturdayFor(_selectedDate);
  }

  /// Compute Saturday of the week containing [date].
  /// In Dart, weekday: Mon=1 .. Sat=6, Sun=7.
  DateTime _saturdayFor(DateTime date) {
    final local = DateTime(date.year, date.month, date.day);
    final daysSinceSaturday = (local.weekday + 1) % 7;
    return local.subtract(Duration(days: daysSinceSaturday));
  }

  void _selectToday() {
    final now = DateTime.now();
    setState(() {
      _selectedDate = DateTime(now.year, now.month, now.day);
      _weekStart = _saturdayFor(_selectedDate);
    });
  }

  void _shiftWeek(int deltaDays) {
    setState(() {
      _weekStart = _weekStart.add(Duration(days: deltaDays));
      _selectedDate = _selectedDate.add(Duration(days: deltaDays));
    });
  }

  String _shortWeekday(BuildContext context, DateTime dt) {
    final locale = Localizations.localeOf(context).languageCode;
    const enDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const arDays = ['إث', 'ثل', 'أر', 'خم', 'جم', 'سب', 'أح'];
    final idx = dt.weekday - 1;
    return locale == 'ar' ? arDays[idx] : enDays[idx];
  }

  Future<void> _showCompleteDialog(
    BuildContext context,
    ICarePlanRepository repo,
    ClinicalCareTaskData task,
  ) async {
    final l10n = context.l10n;
    final priceCtrl =
        TextEditingController(text: task.unitPrice.toStringAsFixed(2));
    final notesCtrl = TextEditingController();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.completeCareTask),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(task.title, style: AppTextStyles.titleMedium),
            const SizedBox(height: 12),
            TextField(
              controller: priceCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: l10n.invoicePriceLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: notesCtrl,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: l10n.completionNotesOptional,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.markCompleted),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final price = double.tryParse(priceCtrl.text.trim());
      final notes =
          notesCtrl.text.trim().isEmpty ? null : notesCtrl.text.trim();
      await repo.completeTask(
        taskId: task.id,
        unitPrice: price,
        completionNotes: notes,
      );
    }
  }

  Future<void> _showRescheduleDialog(
    BuildContext context,
    ICarePlanRepository repo,
    ClinicalCareTaskData task,
  ) async {
    final initial = CarePlanDao.parseDateYmd(task.dueDate);
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (pickedDate == null || !context.mounted) return;

    TimeOfDay? initialTime;
    if (task.dueTime != null && task.dueTime!.contains(':')) {
      final parts = task.dueTime!.split(':');
      initialTime = TimeOfDay(
        hour: int.tryParse(parts[0]) ?? 9,
        minute: int.tryParse(parts[1]) ?? 0,
      );
    }

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: initialTime ?? const TimeOfDay(hour: 9, minute: 0),
    );

    final dueTimeStr = pickedTime != null
        ? '${pickedTime.hour.toString().padLeft(2, '0')}:${pickedTime.minute.toString().padLeft(2, '0')}'
        : task.dueTime;

    await repo.rescheduleTask(
      taskId: task.id,
      dueDate: CarePlanDao.formatDateYmd(pickedDate),
      dueTime: dueTimeStr,
    );
  }

  Future<void> _showSkipDialog(
    BuildContext context,
    ICarePlanRepository repo,
    ClinicalCareTaskData task,
  ) async {
    final l10n = context.l10n;
    final reasonCtrl = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.skipCareTask),
        content: TextField(
          controller: reasonCtrl,
          maxLines: 2,
          decoration: InputDecoration(
            labelText: l10n.skipReasonLabel,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              if (reasonCtrl.text.trim().isEmpty) return;
              Navigator.of(ctx).pop(true);
            },
            child: Text(l10n.confirmSkip),
          ),
        ],
      ),
    );

    if (confirmed == true && reasonCtrl.text.trim().isNotEmpty) {
      await repo.skipTask(
        taskId: task.id,
        reason: reasonCtrl.text.trim(),
      );
    }
  }

  Future<void> _confirmCancelSeries(
    BuildContext context,
    ICarePlanRepository repo,
    ClinicalCareTaskData task,
  ) async {
    if (task.recurrenceGroupId == null) return;
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.cancelSeriesTitle),
        content: Text(l10n.cancelSeriesConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.confirmCancelSeries),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await repo.cancelSeries(task.recurrenceGroupId!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    ICarePlanRepository? optionalRepo;
    try {
      optionalRepo = context.read<ICarePlanRepository>();
    } catch (_) {
      optionalRepo = null;
    }
    if (optionalRepo == null) {
      return Scaffold(
        backgroundColor: AppColors.backgroundCream,
        appBar: AppBar(title: Text(l10n.clinicalPlanTitle)),
        body: const SizedBox.shrink(),
      );
    }
    final repo = optionalRepo;
    final selectedYmd = CarePlanDao.formatDateYmd(_selectedDate);
    final weekStartYmd = CarePlanDao.formatDateYmd(_weekStart);

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        title: Text(l10n.clinicalPlanTitle),
        actions: [
          IconButton(
            key: const Key('clinical_plan_medication_record_action'),
            icon: const Icon(Icons.medication_liquid_outlined),
            tooltip: l10n.medicationRecordTitle,
            onPressed: () => context.push(AppRoutes.medicationRecord),
          ),
          TextButton.icon(
            onPressed: _selectToday,
            icon: const Icon(Icons.today_outlined, size: 18),
            label: Text(l10n.todayLabel),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'mine', label: Text(l10n.myPlanScope)),
                ButtonSegment(value: 'all', label: Text(l10n.allClinicScope)),
              ],
              selected: {_scope},
              onSelectionChanged: (set) {
                setState(() => _scope = set.first);
              },
              showSelectedIcon: false,
              style: ButtonStyle(
                visualDensity: VisualDensity.compact,
                textStyle: WidgetStatePropertyAll(
                  AppTextStyles.labelSmall.copyWith(fontSize: 11),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => CreateCareTaskSheet.show(
          context,
          initialDate: selectedYmd,
        ),
        backgroundColor: AppColors.primaryEmerald,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_task),
        label: Text(l10n.scheduleTaskShort),
      ),
      body: Column(
        children: [
          // Weekly Strip (Sat -> Fri)
          Container(
            color: AppColors.surfaceWhite,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            child: StreamBuilder<List<WeeklyDayCount>>(
              stream: repo.watchWeeklySummary(
                weekStartDateStr: weekStartYmd,
                scope: _scope,
              ),
              builder: (context, snapshot) {
                final counts = {
                  for (final d in snapshot.data ?? <WeeklyDayCount>[]) d.date: d
                };
                return Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left),
                      onPressed: () => _shiftWeek(-7),
                      visualDensity: VisualDensity.compact,
                    ),
                    Expanded(
                      child: Row(
                        children: List.generate(7, (i) {
                          final day = _weekStart.add(Duration(days: i));
                          final ymd = CarePlanDao.formatDateYmd(day);
                          final isSelected = ymd == selectedYmd;
                          final count = counts[ymd]?.caseCount ?? 0;

                          return Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _selectedDate = day),
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 2),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 2),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primaryEmerald
                                      : AppColors.backgroundCream,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.primaryEmerald
                                        : AppColors.borderWarm,
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _shortWeekday(context, day),
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: isSelected
                                            ? Colors.white70
                                            : AppColors.textMuted,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${day.day}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: isSelected
                                            ? Colors.white
                                            : AppColors.textCharcoal,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 1),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? Colors.white.withValues(alpha: 0.22)
                                            : (count > 0
                                                ? AppColors.primaryEmerald
                                                    .withValues(alpha: 0.12)
                                                : Colors.transparent),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        count > 0 ? '$count' : '·',
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: isSelected
                                              ? Colors.white
                                              : (count > 0
                                                  ? AppColors.primaryEmerald
                                                  : AppColors.textLight),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_right),
                      onPressed: () => _shiftWeek(7),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                );
              },
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: StreamBuilder<ClinicalPlanDayBundle>(
              stream: repo.watchDayPlan(dateStr: selectedYmd, scope: _scope),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final bundle = snapshot.data ??
                    ClinicalPlanDayBundle(
                      selectedDate: selectedYmd,
                      caseGroups: const [],
                      reproductiveFollowups: const [],
                    );

                if (bundle.caseGroups.isEmpty &&
                    bundle.reproductiveFollowups.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.event_available_outlined,
                            size: 56,
                            color: AppColors.textLight,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l10n.noClinicalPlanItems,
                            style: AppTextStyles.titleMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            selectedYmd,
                            style: AppTextStyles.bodySmall
                                .copyWith(color: AppColors.textMuted),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
                  children: [
                    // Summary strip
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _SummaryChip(
                          label: l10n.casesCountLabel(bundle.totalCasesCount),
                          color: AppColors.primaryEmerald,
                        ),
                        _SummaryChip(
                          label: l10n.pendingTasksCountLabel(
                              bundle.pendingTasksCount),
                          color: Colors.amber.shade800,
                        ),
                        _SummaryChip(
                          label: l10n.completedTasksCountLabel(
                              bundle.completedTasksCount),
                          color: Colors.green.shade700,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...bundle.caseGroups.map(
                      (group) => _CaseGroupCard(
                        group: group,
                        onOpenCase: () =>
                            context.push('/cases/${group.caseId}'),
                        onOpenVisit: (visitId) => context.push(
                          AppRoutes.visitDetailPath(group.caseId, visitId),
                        ),
                        onCompleteTask: (t) =>
                            _showCompleteDialog(context, repo, t),
                        onRescheduleTask: (t) =>
                            _showRescheduleDialog(context, repo, t),
                        onSkipTask: (t) => _showSkipDialog(context, repo, t),
                        onCancelSeries: (t) =>
                            _confirmCancelSeries(context, repo, t),
                      ),
                    ),
                    if (bundle.reproductiveFollowups.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        l10n.reproductiveFollowupsTitle,
                        style: AppTextStyles.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      ...bundle.reproductiveFollowups.map(
                        (r) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: const Icon(
                              Icons.pregnant_woman_outlined,
                              color: AppColors.primaryEmerald,
                            ),
                            title: Text(
                              '${r.patientName} • ${r.caseNumber}',
                              style: AppTextStyles.titleSmall,
                            ),
                            subtitle: r.title != null ? Text(r.title!) : null,
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => context.push('/reproductive/${r.id}'),
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  final String label;
  final Color color;

  const _SummaryChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _CaseGroupCard extends StatelessWidget {
  final ClinicalPlanCaseGroup group;
  final VoidCallback onOpenCase;
  final ValueChanged<String> onOpenVisit;
  final ValueChanged<ClinicalCareTaskData> onCompleteTask;
  final ValueChanged<ClinicalCareTaskData> onRescheduleTask;
  final ValueChanged<ClinicalCareTaskData> onSkipTask;
  final ValueChanged<ClinicalCareTaskData> onCancelSeries;

  const _CaseGroupCard({
    required this.group,
    required this.onOpenCase,
    required this.onOpenVisit,
    required this.onCompleteTask,
    required this.onRescheduleTask,
    required this.onSkipTask,
    required this.onCancelSeries,
  });

  String _localizedCategory(BuildContext context, String category) {
    final l10n = context.l10n;
    switch (category) {
      case 'wound_care':
        return l10n.careCategoryWoundCare;
      case 'clinical_check':
        return l10n.careCategoryClinicalCheck;
      case 'follow_up':
        return l10n.careCategoryFollowUp;
      case 'surgery':
        return l10n.careCategorySurgery;
      case 'suture_removal':
        return l10n.careCategorySutureRemoval;
      case 'lab_sample':
        return l10n.careCategoryLabSample;
      case 'imaging':
        return l10n.careCategoryImaging;
      case 'vaccination':
        return l10n.careCategoryVaccination;
      default:
        return l10n.careCategoryOther;
    }
  }

  String _localizedStatus(BuildContext context, String status) {
    final l10n = context.l10n;
    switch (status) {
      case 'completed':
        return l10n.careTaskStatusCompleted;
      case 'skipped':
        return l10n.careTaskStatusSkipped;
      case 'cancelled':
        return l10n.careTaskStatusCancelled;
      default:
        return l10n.careTaskStatusPending;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${group.patientName} (${group.species}) • ${group.caseNumber}',
                        style: AppTextStyles.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${group.clientName} • ${group.chiefComplaint}',
                        style: AppTextStyles.bodySmall
                            .copyWith(color: AppColors.textMuted),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (group.pendingMedicationDosesCount > 0)
                  Container(
                    margin: const EdgeInsetsDirectional.only(end: 6),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      l10n.pendingMedsBadge(group.pendingMedicationDosesCount),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                TextButton(
                  onPressed: onOpenCase,
                  child: Text(l10n.openCase),
                ),
              ],
            ),
            const Divider(height: 16),
            ...group.tasks.map((task) {
              final isPending = task.status == 'pending';
              final isCompleted = task.status == 'completed';
              final priceText = task.unitPrice <= 0
                  ? l10n.freeIncluded
                  : task.unitPrice.toStringAsFixed(2);

              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? Colors.green.withValues(alpha: 0.06)
                      : AppColors.backgroundCream,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.borderWarm),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            task.title,
                            style: AppTextStyles.titleSmall.copyWith(
                              decoration: task.status == 'skipped' ||
                                      task.status == 'cancelled'
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ),
                        if (task.dueTime != null)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(end: 8),
                            child: Text(
                              task.dueTime!,
                              style: AppTextStyles.labelSmall.copyWith(
                                color: AppColors.textMuted,
                              ),
                            ),
                          ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: isCompleted
                                ? Colors.green.shade100
                                : (isPending
                                    ? Colors.amber.shade100
                                    : Colors.grey.shade200),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _localizedStatus(context, task.status),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: isCompleted
                                  ? Colors.green.shade900
                                  : (isPending
                                      ? Colors.amber.shade900
                                      : Colors.grey.shade800),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_localizedCategory(context, task.category)} • $priceText',
                      style: AppTextStyles.bodySmall
                          .copyWith(color: AppColors.textMuted),
                    ),
                    if (isPending) ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          FilledButton.tonalIcon(
                            onPressed: () => onCompleteTask(task),
                            icon: const Icon(Icons.check, size: 16),
                            label: Text(l10n.markCompleted),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => onRescheduleTask(task),
                            icon: const Icon(Icons.schedule, size: 16),
                            label: Text(l10n.rescheduleLabel),
                          ),
                          TextButton(
                            onPressed: () => onSkipTask(task),
                            child: Text(l10n.skipLabel),
                          ),
                          if (task.recurrenceGroupId != null)
                            TextButton(
                              onPressed: () => onCancelSeries(task),
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.red.shade700,
                              ),
                              child: Text(l10n.cancelSeriesLabel),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            }),
            ...group.scheduledVisits.map((visit) {
              return Container(
                margin: const EdgeInsets.only(bottom: 4),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.lightBlue.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.lightBlue.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.medical_services_outlined,
                        size: 18, color: Colors.lightBlue),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        visit.title,
                        style: AppTextStyles.titleSmall,
                      ),
                    ),
                    TextButton(
                      onPressed: () => onOpenVisit(visit.id),
                      child: Text(l10n.openVisit),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
