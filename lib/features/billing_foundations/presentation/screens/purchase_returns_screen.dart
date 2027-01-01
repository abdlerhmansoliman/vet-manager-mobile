import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/clinical_error_formatter.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../staff_profile/domain/entities/staff_entity.dart';
import '../../data/purchase_returns_repository.dart';

class PurchaseReturnsScreen extends StatefulWidget {
  final IPurchaseReturnsRepository? repository;
  final bool? canManageBilling;

  const PurchaseReturnsScreen({
    super.key,
    this.repository,
    this.canManageBilling,
  });

  @override
  State<PurchaseReturnsScreen> createState() => _PurchaseReturnsScreenState();
}

class _PurchaseReturnsScreenState extends State<PurchaseReturnsScreen> {
  final _searchCtrl = TextEditingController();
  List<PurchaseReturnModel> _returns = const [];
  bool _loading = true;
  String? _error;
  String _statusFilter = '';
  String _modeFilter = '';

  IPurchaseReturnsRepository get _repo =>
      widget.repository ?? context.read<IPurchaseReturnsRepository>();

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
      final items = await _repo.listReturns(
        search: _searchCtrl.text,
        status: _statusFilter.isEmpty ? null : _statusFilter,
        returnMode: _modeFilter.isEmpty ? null : _modeFilter,
      );
      if (!mounted) return;
      setState(() {
        _returns = items;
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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.purchaseReturnsTitle)),
      floatingActionButton: _canManage
          ? FloatingActionButton.extended(
              onPressed: () async {
                final created = await context.push(AppRoutes.purchaseReturnCreate);
                if (created == true && mounted) unawaited(_load());
              },
              icon: const Icon(Icons.assignment_return_outlined),
              label: Text(l10n.newPurchaseReturn),
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              children: [
                TextField(
                  controller: _searchCtrl,
                  decoration: InputDecoration(
                    hintText: l10n.searchPurchasesHint,
                    prefixIcon: const Icon(Icons.search),
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onSubmitted: (_) => _load(),
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: Text(l10n.allFilter),
                        selected: _statusFilter.isEmpty && _modeFilter.isEmpty,
                        onSelected: (_) {
                          setState(() {
                            _statusFilter = '';
                            _modeFilter = '';
                          });
                          _load();
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: Text(l10n.purchaseStatusDraft),
                        selected: _statusFilter == 'draft',
                        onSelected: (v) {
                          setState(() => _statusFilter = v ? 'draft' : '');
                          _load();
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: Text(l10n.purchaseStatusPosted),
                        selected: _statusFilter == 'posted',
                        onSelected: (v) {
                          setState(() => _statusFilter = v ? 'posted' : '');
                          _load();
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: Text(l10n.invoiceLinkedReturn),
                        selected: _modeFilter == 'invoice_linked',
                        onSelected: (v) {
                          setState(() => _modeFilter = v ? 'invoice_linked' : '');
                          _load();
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: Text(l10n.standaloneReturn),
                        selected: _modeFilter == 'standalone',
                        onSelected: (v) {
                          setState(() => _modeFilter = v ? 'standalone' : '');
                          _load();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(_error!, textAlign: TextAlign.center),
                            const SizedBox(height: 8),
                            ElevatedButton(onPressed: _load, child: Text(l10n.retryAction)),
                          ],
                        ),
                      )
                    : _returns.isEmpty
                        ? Center(child: Text(l10n.noPurchaseReturns))
                        : RefreshIndicator(
                            onRefresh: _load,
                            child: ListView.separated(
                              padding: const EdgeInsets.all(16),
                              itemCount: _returns.length,
                              separatorBuilder: (_, __) => const SizedBox(height: 10),
                              itemBuilder: (context, idx) {
                                final r = _returns[idx];
                                return Card(
                                  child: ListTile(
                                    onTap: () async {
                                      final changed = await context.push(
                                        AppRoutes.purchaseReturnDetail(r.id),
                                      );
                                      if (changed == true && mounted) unawaited(_load());
                                    },
                                    title: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          r.returnNumber,
                                          style: const TextStyle(fontWeight: FontWeight.bold),
                                        ),
                                        Text(
                                          r.totalAmount.toStringAsFixed(2),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.primaryEmerald,
                                          ),
                                        ),
                                      ],
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const SizedBox(height: 4),
                                        Text(
                                          '${r.supplierName} • ${r.returnDate}'
                                          '${r.purchaseInvoiceNumber != null ? ' • ${r.purchaseInvoiceNumber}' : ''}',
                                        ),
                                        const SizedBox(height: 6),
                                        Wrap(
                                          spacing: 6,
                                          children: [
                                            _badge(
                                              r.isPosted ? l10n.purchaseStatusPosted : l10n.purchaseStatusDraft,
                                              r.isPosted ? AppColors.primaryEmerald : Colors.amber.shade800,
                                            ),
                                            _badge(
                                              r.isInvoiceLinked
                                                  ? l10n.invoiceLinkedReturn
                                                  : l10n.standaloneReturn,
                                              Colors.blueGrey,
                                            ),
                                          ],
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
      ),
    );
  }

  Widget _badge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: color),
      ),
    );
  }
}
