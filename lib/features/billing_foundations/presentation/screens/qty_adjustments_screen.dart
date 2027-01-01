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
import '../../data/qty_adjustments_repository.dart';

class QtyAdjustmentsScreen extends StatefulWidget {
  final IQtyAdjustmentsRepository? repository;
  final bool? canAdjustStock;

  const QtyAdjustmentsScreen({
    super.key,
    this.repository,
    this.canAdjustStock,
  });

  @override
  State<QtyAdjustmentsScreen> createState() => _QtyAdjustmentsScreenState();
}

class _QtyAdjustmentsScreenState extends State<QtyAdjustmentsScreen> {
  final _searchCtrl = TextEditingController();
  List<QtyAdjustmentModel> _adjustments = const [];
  bool _loading = true;
  String? _error;
  String _typeFilter = '';

  IQtyAdjustmentsRepository get _repo =>
      widget.repository ?? context.read<IQtyAdjustmentsRepository>();

  bool get _canAdjust {
    if (widget.canAdjustStock != null) return widget.canAdjustStock!;
    try {
      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        final caps = StaffEntity.fromAuthUser(authState.session.user).capabilities;
        return caps.canManageBilling;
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
      final items = await _repo.listAdjustments(
        search: _searchCtrl.text,
        adjustmentType: _typeFilter.isEmpty ? null : _typeFilter,
      );
      if (!mounted) return;
      setState(() {
        _adjustments = items;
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

  String _typeLabel(BuildContext context, String type) {
    final l10n = context.l10n;
    return switch (type) {
      'opening_stock' => l10n.openingStockType,
      'increase' => l10n.increaseType,
      _ => l10n.decreaseType,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.stockAdjustmentsTitle)),
      floatingActionButton: _canAdjust
          ? FloatingActionButton.extended(
              onPressed: () async {
                final ok = await context.push(AppRoutes.qtyAdjustmentCreate);
                if (ok == true && mounted) unawaited(_load());
              },
              icon: const Icon(Icons.tune_outlined),
              label: Text(l10n.newStockAdjustment),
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
                        selected: _typeFilter.isEmpty,
                        onSelected: (_) {
                          setState(() => _typeFilter = '');
                          _load();
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: Text(l10n.openingStockType),
                        selected: _typeFilter == 'opening_stock',
                        onSelected: (v) {
                          setState(() => _typeFilter = v ? 'opening_stock' : '');
                          _load();
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: Text(l10n.increaseType),
                        selected: _typeFilter == 'increase',
                        onSelected: (v) {
                          setState(() => _typeFilter = v ? 'increase' : '');
                          _load();
                        },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: Text(l10n.decreaseType),
                        selected: _typeFilter == 'decrease',
                        onSelected: (v) {
                          setState(() => _typeFilter = v ? 'decrease' : '');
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
                    : _adjustments.isEmpty
                        ? Center(child: Text(l10n.noStockAdjustments))
                        : RefreshIndicator(
                            onRefresh: _load,
                            child: ListView.separated(
                              padding: const EdgeInsets.all(16),
                              itemCount: _adjustments.length,
                              separatorBuilder: (_, __) => const SizedBox(height: 10),
                              itemBuilder: (context, idx) {
                                final a = _adjustments[idx];
                                final sign = a.isDecrease ? '-' : '+';
                                final color = a.isDecrease
                                    ? AppColors.badgeCriticalRoseText
                                    : AppColors.primaryEmerald;
                                return Card(
                                  child: ListTile(
                                    title: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            a.productName,
                                            style: const TextStyle(fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        Text(
                                          '$sign${a.containersCount}',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: color,
                                          ),
                                        ),
                                      ],
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const SizedBox(height: 4),
                                        Text(
                                          '${_typeLabel(context, a.adjustmentType)} • ${a.batchNumber} • ${a.createdAtFormatted ?? ''}',
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          a.reason,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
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
}
