import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../staff_profile/domain/entities/staff_entity.dart';
import '../../data/sales_invoices_repository.dart';

class SalesScreen extends StatefulWidget {
  final ISalesInvoicesRepository? repository;
  final bool? canManageBilling;

  const SalesScreen({
    super.key,
    this.repository,
    this.canManageBilling,
  });

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  final _searchCtrl = TextEditingController();
  List<SalesInvoiceModel> _invoices = const [];
  List<UnbilledCaseSummaryModel> _unbilledCases = const [];
  bool _loading = true;
  String? _error;
  String _statusFilter = '';
  String _saleTypeFilter = '';

  ISalesInvoicesRepository get _repo =>
      widget.repository ?? context.read<ISalesInvoicesRepository>();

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
    _tabCtrl = TabController(length: 2, vsync: this);
    unawaited(_loadData());
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        _repo.listInvoices(
          search: _searchCtrl.text,
          saleType: _saleTypeFilter.isEmpty ? null : _saleTypeFilter,
          status: _statusFilter.isEmpty ? null : _statusFilter,
        ),
        _repo.listUnbilledCases(),
      ]);
      if (!mounted) return;
      setState(() {
        _invoices = results[0] as List<SalesInvoiceModel>;
        _unbilledCases = results[1] as List<UnbilledCaseSummaryModel>;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        title: Text(l10n.salesInvoicesTitle),
        backgroundColor: AppColors.backgroundCream,
        actions: [
          if (_canManage)
            IconButton(
              tooltip: l10n.pharmacySaleAction,
              icon: const Icon(Icons.local_pharmacy_outlined),
              onPressed: () async {
                final created = await context.push<bool>('${AppRoutes.saleCreate}?type=pharmacy');
                if (created == true && mounted) unawaited(_loadData());
              },
            ),
        ],
        bottom: TabBar(
          controller: _tabCtrl,
          labelColor: AppColors.primaryEmerald,
          indicatorColor: AppColors.primaryEmerald,
          tabs: [
            Tab(text: l10n.salesInvoicesTitle),
            Tab(text: '${l10n.casesPendingBilling} (${_unbilledCases.length})'),
          ],
        ),
      ),
      floatingActionButton: _canManage
          ? FloatingActionButton.extended(
              onPressed: () async {
                final router = GoRouter.of(context);
                final chosenType = await showModalBottomSheet<String>(
                  context: context,
                  builder: (ctx) => SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: const Icon(Icons.local_pharmacy_outlined),
                          title: Text(l10n.pharmacySaleAction),
                          onTap: () => Navigator.pop(ctx, 'pharmacy'),
                        ),
                        ListTile(
                          leading: const Icon(Icons.receipt_long_outlined),
                          title: Text(l10n.clinicalInvoiceLabel),
                          onTap: () => Navigator.pop(ctx, 'clinical'),
                        ),
                      ],
                    ),
                  ),
                );
                if (chosenType == null || !mounted) return;
                final route = chosenType == 'pharmacy'
                    ? '${AppRoutes.saleCreate}?type=pharmacy'
                    : AppRoutes.saleCreate;
                final created = await router.push<bool>(route);
                if (created == true && mounted) unawaited(_loadData());
              },
              backgroundColor: AppColors.primaryEmerald,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.newSalesInvoice),
            )
          : null,
      body: Column(
        children: [
          if (_error != null)
            MaterialBanner(
              backgroundColor: Colors.red.shade50,
              content: Text(_error!, style: TextStyle(color: Colors.red.shade900)),
              actions: [
                TextButton(
                  onPressed: _loadData,
                  child: Text(l10n.retryAction),
                ),
              ],
            ),
          Expanded(
            child: TabBarView(
              controller: _tabCtrl,
              children: [
                _buildInvoicesTab(l10n),
                _buildUnbilledCasesTab(l10n),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoicesTab(AppLocalizations l10n) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  decoration: InputDecoration(
                    hintText: l10n.searchSalesHint,
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onSubmitted: (_) => _loadData(),
                ),
              ),
              const SizedBox(width: 8),
              DropdownButton<String>(
                value: _saleTypeFilter,
                items: [
                  DropdownMenuItem(value: '', child: Text(l10n.allTypesFilter)),
                  DropdownMenuItem(value: 'clinical', child: Text(l10n.clinicalTypeLabel)),
                  DropdownMenuItem(value: 'pharmacy', child: Text(l10n.pharmacyTypeLabel)),
                ],
                onChanged: (v) {
                  _saleTypeFilter = v ?? '';
                  unawaited(_loadData());
                },
              ),
              const SizedBox(width: 6),
              DropdownButton<String>(
                value: _statusFilter,
                items: [
                  DropdownMenuItem(value: '', child: Text(l10n.allFilter)),
                  DropdownMenuItem(value: 'draft', child: Text(l10n.invoiceStatusDraft)),
                  DropdownMenuItem(value: 'posted', child: Text(l10n.invoiceStatusPosted)),
                ],
                onChanged: (v) {
                  _statusFilter = v ?? '';
                  unawaited(_loadData());
                },
              ),
            ],
          ),
        ),
        Expanded(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: _loadData,
                  child: _invoices.isEmpty
                      ? ListView(
                          children: [
                            const SizedBox(height: 80),
                            Center(child: Text(l10n.noSalesInvoicesYet)),
                          ],
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                          itemCount: _invoices.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 10),
                          itemBuilder: (context, idx) {
                            final inv = _invoices[idx];
                            return Card(
                              color: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                                side: const BorderSide(color: AppColors.borderWarm),
                              ),
                              child: ListTile(
                                onTap: () async {
                                  await context.push(AppRoutes.saleDetail(inv.id));
                                  if (mounted) unawaited(_loadData());
                                },
                                title: Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        inv.invoiceNumber,
                                        style: const TextStyle(fontWeight: FontWeight.w700),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    _StatusChip(
                                      label: inv.isPharmacy ? l10n.pharmacyTypeLabel : l10n.clinicalTypeLabel,
                                      color: inv.isPharmacy ? AppColors.primaryEmerald : Colors.blueGrey.shade700,
                                    ),
                                    const SizedBox(width: 6),
                                    _StatusChip(
                                      label: inv.isPosted ? l10n.invoiceStatusPosted : l10n.invoiceStatusDraft,
                                      color: inv.isPosted ? AppColors.primaryEmerald : Colors.amber.shade800,
                                    ),
                                  ],
                                ),
                                subtitle: Text(
                                  '${inv.effectiveCustomerName.isNotEmpty ? inv.effectiveCustomerName : l10n.walkInCustomerLabel}${inv.caseNumber != null ? ' • ${inv.caseNumber}' : ''}\n${inv.invoiceDate}',
                                ),
                                trailing: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      inv.totalAmount.toStringAsFixed(2),
                                      style: const TextStyle(fontWeight: FontWeight.w800),
                                    ),
                                    Text(
                                      inv.paymentStatus,
                                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
        ),
      ],
    );
  }

  Widget _buildUnbilledCasesTab(AppLocalizations l10n) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_unbilledCases.isEmpty) {
      return Center(child: Text(l10n.noCasesPendingBilling));
    }
    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
        itemCount: _unbilledCases.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, idx) {
          final c = _unbilledCases[idx];
          return Card(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: Colors.amber.shade200),
            ),
            child: ListTile(
              title: Text(
                '${c.caseNumber} • ${c.patientName ?? ''}',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                '${c.clientName ?? ''}\n${c.unbilledItemsCount} ${l10n.unbilledItemsLabel}',
              ),
              trailing: _canManage
                  ? FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: AppColors.primaryEmerald),
                      onPressed: () async {
                        final created = await context.push<bool>('${AppRoutes.saleCreate}?case_id=${c.id}');
                        if (created == true && mounted) unawaited(_loadData());
                      },
                      child: Text(l10n.billCaseAction),
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color),
      ),
    );
  }
}
