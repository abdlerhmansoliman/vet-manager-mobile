import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../database/daos/reproductive_dao.dart';
import '../../domain/repositories/reproductive_repository.dart';
import '../reproductive_options.dart';
import 'create_reproductive_case_screen.dart';
import 'reproductive_case_detail_screen.dart';

class ReproductiveBoardScreen extends StatefulWidget {
  final IReproductiveRepository? repository;
  final VoidCallback? onSync;

  const ReproductiveBoardScreen({
    super.key,
    this.repository,
    this.onSync,
  });

  @override
  State<ReproductiveBoardScreen> createState() => _ReproductiveBoardScreenState();
}

class _ReproductiveBoardScreenState extends State<ReproductiveBoardScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _dueFilter;
  String? _statusFilter;
  ReproductiveKpisData _kpis = const ReproductiveKpisData(
    dueToday: 0,
    overdue: 0,
    activeMonitoring: 0,
    confirmedPregnant: 0,
  );

  @override
  void initState() {
    super.initState();
    unawaited(_loadKpis());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadKpis() async {
    if (widget.repository == null) return;
    final kpis = await widget.repository!.getKpis();
    if (mounted) {
      setState(() => _kpis = kpis);
    }
  }

  Future<void> _openCreateCase() async {
    if (widget.repository == null) return;
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => CreateReproductiveCaseScreen(repository: widget.repository!),
      ),
    );
    if (created == true) {
      unawaited(_loadKpis());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = widget.repository;

    if (repo == null) {
      return Scaffold(
        backgroundColor: AppColors.backgroundCream,
        body: Center(child: Text(l10n.reproNoCasesYet)),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceWhite,
        elevation: 0,
        title: Text(
          l10n.reproductiveCases,
          style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w800),
        ),
        actions: [
          if (widget.onSync != null)
            IconButton(
              icon: const Icon(Icons.sync_rounded, color: AppColors.primaryEmerald),
              onPressed: () {
                widget.onSync?.call();
                _loadKpis();
              },
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primaryEmerald,
        foregroundColor: Colors.white,
        onPressed: _openCreateCase,
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.newReproductiveCase),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _KpiCard(
                        label: l10n.reproDueToday,
                        count: _kpis.dueToday,
                        color: AppColors.primaryEmerald,
                        selected: _dueFilter == 'today',
                        onTap: () => setState(() {
                          _dueFilter = _dueFilter == 'today' ? null : 'today';
                          _statusFilter = null;
                        }),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _KpiCard(
                        label: l10n.reproOverdueRechecks,
                        count: _kpis.overdue,
                        color: AppColors.badgeCriticalRoseText,
                        selected: _dueFilter == 'overdue',
                        onTap: () => setState(() {
                          _dueFilter = _dueFilter == 'overdue' ? null : 'overdue';
                          _statusFilter = null;
                        }),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _KpiCard(
                        label: l10n.reproActiveMonitoring,
                        count: _kpis.activeMonitoring,
                        color: AppColors.primaryEmerald,
                        selected: _statusFilter == 'monitoring',
                        onTap: () => setState(() {
                          _statusFilter = _statusFilter == 'monitoring' ? null : 'monitoring';
                          _dueFilter = null;
                        }),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _KpiCard(
                        label: l10n.reproConfirmedPregnant,
                        count: _kpis.confirmedPregnant,
                        color: AppColors.textCharcoal,
                        selected: _statusFilter == 'pregnant',
                        onTap: () => setState(() {
                          _statusFilter = _statusFilter == 'pregnant' ? null : 'pregnant';
                          _dueFilter = null;
                        }),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: InputDecoration(
                    hintText: l10n.search,
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    filled: true,
                    fillColor: AppColors.surfaceWhite,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.borderWarm),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.borderWarm),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<List<ReproductiveCaseBundle>>(
              stream: repo.watchCases(
                due: _dueFilter,
                status: _statusFilter,
                search: _searchQuery,
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final items = snapshot.data ?? [];
                if (items.isEmpty) {
                  return Center(
                    child: Text(
                      l10n.reproNoCasesYet,
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final bundle = items[index];
                    final rc = bundle.reproductiveCase;
                    final nextStr = rc.nextVisitDate?.toIso8601String().substring(0, 10);

                    return InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () async {
                        await Navigator.of(context).push<void>(
                          MaterialPageRoute<void>(
                            builder: (_) => ReproductiveCaseDetailScreen(
                              caseId: rc.id,
                              repository: repo,
                            ),
                          ),
                        );
                        unawaited(_loadKpis());
                      },
                      child: Container(
                        padding: const EdgeInsets.all(14),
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
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryEmerald.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    rc.caseNumber,
                                    style: AppTextStyles.bodySmall.copyWith(
                                      color: AppColors.primaryEmerald,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    '${bundle.patient.nameOrTag} (${bundle.patient.species})',
                                    style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w700),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Text(
                                  ReproductiveOptions.labelFor(l10n, ReproductiveOptions.caseStatuses, rc.status),
                                  style: AppTextStyles.bodySmall.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textCharcoal,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${bundle.client.name} • ${ReproductiveOptions.labelFor(l10n, ReproductiveOptions.cycleTypes, rc.cycleType)}',
                              style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 12,
                              runSpacing: 4,
                              children: [
                                if (rc.latestPregnancyStatus != null)
                                  Text(
                                    ReproductiveOptions.labelFor(
                                      l10n,
                                      ReproductiveOptions.pregnancyChecks,
                                      rc.latestPregnancyStatus,
                                    ),
                                    style: AppTextStyles.bodySmall.copyWith(
                                      color: rc.latestPregnancyStatus == 'pregnant'
                                          ? AppColors.primaryEmerald
                                          : AppColors.textMuted,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                if (nextStr != null)
                                  Text(
                                    '${l10n.reproNextVisit}: $nextStr',
                                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.textCharcoal),
                                  ),
                                Text(
                                  '${bundle.visitsCount} ${l10n.reproductiveVisit}',
                                  style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _KpiCard({
    required this.label,
    required this.count,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? color : AppColors.borderWarm,
            width: selected ? 1.8 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted, fontWeight: FontWeight.w600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              '$count',
              style: AppTextStyles.titleLarge.copyWith(color: color, fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}
