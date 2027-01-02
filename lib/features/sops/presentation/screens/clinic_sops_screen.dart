import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../auth/presentation/extensions/auth_context_extensions.dart';
import '../../data/clinic_sops_repository.dart';

class ClinicSopsScreen extends StatefulWidget {
  final IClinicSopsRepository? repository;

  const ClinicSopsScreen({super.key, this.repository});

  @override
  State<ClinicSopsScreen> createState() => _ClinicSopsScreenState();
}

class _ClinicSopsScreenState extends State<ClinicSopsScreen> {
  final TextEditingController _searchCtrl = TextEditingController();

  bool _isLoading = true;
  String? _error;
  List<ClinicSopSummary> _items = const [];

  ClinicSopType? _selectedType;
  ClinicSopCategory? _selectedCategory;
  ClinicSopStatus? _selectedStatus;
  bool _dueForReviewOnly = false;

  IClinicSopsRepository get _repo =>
      widget.repository ?? RepositoryProvider.of<IClinicSopsRepository>(context);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final list = await _repo.fetchSops(
        type: _selectedType,
        category: _selectedCategory,
        status: _selectedStatus,
        search: _searchCtrl.text,
        dueForReview: _dueForReviewOnly,
      );
      if (!mounted) return;
      setState(() {
        _items = list;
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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canManage = context.canManageStaff(watch: true);

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceWhite,
        elevation: 0.5,
        title: Text(
          l10n.clinicSopsTitle,
          style: AppTextStyles.titleLarge.copyWith(color: AppColors.textCharcoal),
        ),
        actions: [
          IconButton(
            tooltip: l10n.sopDueForReview,
            icon: Icon(
              Icons.event_note_outlined,
              color: _dueForReviewOnly
                  ? AppColors.badgeObsAmberText
                  : AppColors.textMuted,
            ),
            onPressed: () {
              setState(() => _dueForReviewOnly = !_dueForReviewOnly);
              _load();
            },
          ),
        ],
      ),
      floatingActionButton: canManage
          ? FloatingActionButton.extended(
              key: const Key('sop_add_fab'),
              backgroundColor: AppColors.primaryEmerald,
              foregroundColor: Colors.white,
              onPressed: () async {
                final created = await context.push<bool>(AppRoutes.sopCreate);
                if (created == true) await _load();
              },
              icon: const Icon(Icons.add),
              label: Text(l10n.sopNewDocument),
            )
          : null,
      body: Column(
        children: [
          Container(
            color: AppColors.surfaceWhite,
            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
            child: Column(
              children: [
                TextField(
                  controller: _searchCtrl,
                  onSubmitted: (_) => _load(),
                  decoration: InputDecoration(
                    hintText: l10n.sopSearchHint,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchCtrl.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchCtrl.clear();
                              _load();
                            },
                          )
                        : null,
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(
                        label: l10n.allFilter,
                        selected: _selectedType == null,
                        onSelected: () {
                          setState(() => _selectedType = null);
                          _load();
                        },
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: l10n.sopTypeSops,
                        selected: _selectedType == ClinicSopType.sop,
                        onSelected: () {
                          setState(() => _selectedType = ClinicSopType.sop);
                          _load();
                        },
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: l10n.sopTypeInstructions,
                        selected:
                            _selectedType == ClinicSopType.generalInstruction,
                        onSelected: () {
                          setState(() => _selectedType =
                              ClinicSopType.generalInstruction);
                          _load();
                        },
                      ),
                      if (canManage) ...[
                        const SizedBox(width: 12),
                        DropdownButton<ClinicSopStatus?>(
                          value: _selectedStatus,
                          underline: const SizedBox.shrink(),
                          hint: Text(l10n.sopAllStatuses,
                              style: AppTextStyles.bodySmall),
                          items: [
                            DropdownMenuItem(
                              value: null,
                              child: Text(l10n.sopAllStatuses),
                            ),
                            DropdownMenuItem(
                              value: ClinicSopStatus.active,
                              child: Text(l10n.sopStatusActive),
                            ),
                            DropdownMenuItem(
                              value: ClinicSopStatus.draft,
                              child: Text(l10n.sopStatusDraft),
                            ),
                            DropdownMenuItem(
                              value: ClinicSopStatus.archived,
                              child: Text(l10n.sopStatusArchived),
                            ),
                          ],
                          onChanged: (val) {
                            setState(() => _selectedStatus = val);
                            _load();
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(_error!, textAlign: TextAlign.center),
                              const SizedBox(height: 12),
                              ElevatedButton(
                                onPressed: _load,
                                child: Text(l10n.retry),
                              ),
                            ],
                          ),
                        ),
                      )
                    : _items.isEmpty
                        ? Center(
                            child: Text(
                              l10n.sopNoDocumentsFound,
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.textMuted,
                              ),
                            ),
                          )
                        : RefreshIndicator(
                            onRefresh: _load,
                            child: ListView.separated(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  16, 12, 16, 88),
                              itemCount: _items.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, idx) {
                                final item = _items[idx];
                                return _SopListCard(
                                  item: item,
                                  onTap: () async {
                                    await context.push<void>(
                                      AppRoutes.sopDetail(item.id),
                                    );
                                    await _load();
                                  },
                                );
                              },
                            ),
                          ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _FilterChip({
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
      selectedColor: AppColors.primaryEmerald.withValues(alpha: 0.16),
    );
  }
}

class _SopListCard extends StatelessWidget {
  final ClinicSopSummary item;
  final VoidCallback onTap;

  const _SopListCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isSop = item.type == ClinicSopType.sop;

    return Card(
      color: AppColors.surfaceWhite,
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: item.isPinned
              ? AppColors.badgeObsAmberText.withValues(alpha: 0.6)
              : AppColors.surfaceContainerHigh,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (item.isPinned) ...[
                    const Icon(Icons.push_pin,
                        size: 15, color: AppColors.badgeObsAmberText),
                    const SizedBox(width: 4),
                  ],
                  if (item.code != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.backgroundCream,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        item.code!,
                        style: AppTextStyles.labelSmall.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                  ],
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: isSop
                          ? AppColors.primaryEmerald.withValues(alpha: 0.12)
                          : AppColors.primaryBlueAccent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      isSop ? 'SOP' : l10n.sopTypeInstructionBadge,
                      style: AppTextStyles.labelSmall.copyWith(
                        color:
                            isSop ? AppColors.primaryEmerald : AppColors.primaryBlueAccent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'v${item.currentVersion}',
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                item.title,
                style: AppTextStyles.titleMedium.copyWith(
                  color: AppColors.textCharcoal,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (item.tags.isNotEmpty) ...[
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: item.tags
                      .take(4)
                      .map(
                        (t) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.backgroundCream,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '#$t',
                            style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
              const SizedBox(height: 8),
              Row(
                children: [
                  if (item.isDueForReview) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.badgeObsAmber,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        l10n.sopReviewDueBadge,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.badgeObsAmberText,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  if (item.status == ClinicSopStatus.active) ...[
                    Icon(
                      item.acknowledgedByMe
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      size: 15,
                      color: item.acknowledgedByMe
                          ? AppColors.primaryEmerald
                          : AppColors.textMuted,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      item.acknowledgedByMe
                          ? l10n.sopAcknowledged
                          : l10n.sopPendingRead,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: item.acknowledgedByMe
                            ? AppColors.primaryEmerald
                            : AppColors.textMuted,
                      ),
                    ),
                  ],
                  const Spacer(),
                  if (item.attachmentsCount > 0) ...[
                    const Icon(Icons.attach_file,
                        size: 14, color: AppColors.textMuted),
                    Text(
                      '${item.attachmentsCount}',
                      style: AppTextStyles.labelSmall
                          .copyWith(color: AppColors.textMuted),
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
