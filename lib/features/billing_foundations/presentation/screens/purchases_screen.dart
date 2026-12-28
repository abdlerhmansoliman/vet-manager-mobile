import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/clinical_error_formatter.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../staff_profile/domain/entities/staff_entity.dart';
import '../../data/purchase_invoices_repository.dart';

class PurchasesScreen extends StatefulWidget {
  final IPurchaseInvoicesRepository? repository;
  final bool? canManageBilling;

  const PurchasesScreen({
    super.key,
    this.repository,
    this.canManageBilling,
  });

  @override
  State<PurchasesScreen> createState() => _PurchasesScreenState();
}

class _PurchasesScreenState extends State<PurchasesScreen> {
  final _searchCtrl = TextEditingController();
  List<PurchaseInvoiceModel> _invoices = const [];
  bool _loading = true;
  String? _error;
  String _statusFilter = '';
  String _paymentFilter = '';

  IPurchaseInvoicesRepository get _repo =>
      widget.repository ?? context.read<IPurchaseInvoicesRepository>();

  bool get _canManage {
    if (widget.canManageBilling != null) return widget.canManageBilling!;
    try {
      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        return StaffEntity.fromAuthUser(authState.session.user)
            .capabilities
            .canManageBilling;
      }
    } catch (_) {}
    return false;
  }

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
      _loading = true;
      _error = null;
    });
    try {
      final items = await _repo.listInvoices(
        search: _searchCtrl.text,
        status: _statusFilter.isEmpty ? null : _statusFilter,
        paymentStatus: _paymentFilter.isEmpty ? null : _paymentFilter,
      );
      if (!mounted) return;
      setState(() {
        _invoices = items;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = ClinicalErrorFormatter.format(e);
        _loading = false;
      });
    }
  }

  Color _statusColor(String status) {
    return switch (status) {
      'posted' => AppColors.badgeStableMintText,
      'cancelled' => AppColors.badgeCriticalRoseText,
      _ => AppColors.badgeObsAmberText,
    };
  }

  Color _paymentColor(String status) {
    return switch (status) {
      'paid' => AppColors.badgeStableMintText,
      'partial' => AppColors.badgeObsAmberText,
      _ => AppColors.badgeCriticalRoseText,
    };
  }

  String _statusLabel(BuildContext context, String status) {
    final l10n = context.l10n;
    return switch (status) {
      'posted' => l10n.purchaseStatusPosted,
      'cancelled' => l10n.purchaseStatusCancelled,
      _ => l10n.purchaseStatusDraft,
    };
  }

  String _paymentLabel(BuildContext context, String status) {
    final l10n = context.l10n;
    return switch (status) {
      'paid' => l10n.paymentStatusPaid,
      'partial' => l10n.paymentStatusPartial,
      _ => l10n.paymentStatusUnpaid,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canManage = _canManage;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.purchasesTitle)),
      floatingActionButton: canManage
          ? FloatingActionButton(
              onPressed: () async {
                final created = await context.push<bool>(AppRoutes.purchaseCreate);
                if (created == true && mounted) {
                  unawaited(_load());
                }
              },
              child: const Icon(Icons.add),
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: l10n.searchPurchasesHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchCtrl.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchCtrl.clear();
                          _load();
                        },
                      ),
              ),
              onSubmitted: (_) => _load(),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                FilterChip(
                  label: Text(l10n.allFilter),
                  selected: _statusFilter.isEmpty,
                  onSelected: (_) {
                    setState(() => _statusFilter = '');
                    _load();
                  },
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: Text(l10n.purchaseStatusDraft),
                  selected: _statusFilter == 'draft',
                  onSelected: (_) {
                    setState(() => _statusFilter = 'draft');
                    _load();
                  },
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: Text(l10n.purchaseStatusPosted),
                  selected: _statusFilter == 'posted',
                  onSelected: (_) {
                    setState(() => _statusFilter = 'posted');
                    _load();
                  },
                ),
                const SizedBox(width: 12),
                FilterChip(
                  label: Text(l10n.paymentStatusUnpaid),
                  selected: _paymentFilter == 'unpaid',
                  onSelected: (selected) {
                    setState(() => _paymentFilter = selected ? 'unpaid' : '');
                    _load();
                  },
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: Text(l10n.paymentStatusPartial),
                  selected: _paymentFilter == 'partial',
                  onSelected: (selected) {
                    setState(() => _paymentFilter = selected ? 'partial' : '');
                    _load();
                  },
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: Text(l10n.paymentStatusPaid),
                  selected: _paymentFilter == 'paid',
                  onSelected: (selected) {
                    setState(() => _paymentFilter = selected ? 'paid' : '');
                    _load();
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _loading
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
                                child: Text(l10n.retryAction),
                              ),
                            ],
                          ),
                        ),
                      )
                    : _invoices.isEmpty
                        ? Center(child: Text(l10n.noPurchasesFound))
                        : RefreshIndicator(
                            onRefresh: _load,
                            child: ListView.separated(
                              padding: const EdgeInsets.all(16),
                              itemCount: _invoices.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                final inv = _invoices[index];
                                final sColor = _statusColor(inv.status);
                                final pColor = _paymentColor(inv.paymentStatus);
                                return Material(
                                  color: AppColors.surfaceWhite,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    side: const BorderSide(
                                      color: AppColors.surfaceContainerHigh,
                                    ),
                                  ),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(14),
                                    onTap: () async {
                                      try {
                                        final changed = await context.push<bool>(
                                          AppRoutes.purchaseDetail(inv.id),
                                        );
                                        if (changed == true && mounted) {
                                          unawaited(_load());
                                        }
                                      } catch (e) {
                                        if (context.mounted) {
                                          AppSnackbar.showError(context, e);
                                        }
                                      }
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(14),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  inv.invoiceNumber,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 15,
                                                  ),
                                                ),
                                              ),
                                              _StatusBadge(
                                                label: _statusLabel(
                                                  context,
                                                  inv.status,
                                                ),
                                                color: sColor,
                                              ),
                                              const SizedBox(width: 6),
                                              _StatusBadge(
                                                label: _paymentLabel(
                                                  context,
                                                  inv.paymentStatus,
                                                ),
                                                color: pColor,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            inv.supplierName,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.textCharcoal,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                '${inv.invoiceDate} • ${inv.itemsCount} ${l10n.itemsCountLabel}',
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: AppColors.textMuted,
                                                ),
                                              ),
                                              Text(
                                                inv.totalAmount
                                                    .toStringAsFixed(2),
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 15,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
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

class _StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
