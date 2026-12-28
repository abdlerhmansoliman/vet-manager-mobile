import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/clinical_error_formatter.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../data/purchase_invoices_repository.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;
  final IPurchaseInvoicesRepository? repository;

  const ProductDetailScreen({
    super.key,
    required this.productId,
    this.repository,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  PurchaseProductOption? _product;
  List<ProductMovementModel> _movements = const [];
  bool _loading = true;
  String? _error;

  IPurchaseInvoicesRepository get _repo =>
      widget.repository ?? context.read<IPurchaseInvoicesRepository>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        _repo.getProduct(widget.productId),
        _repo.listProductMovements(widget.productId, perPage: 10),
      ]);
      if (!mounted) return;
      setState(() {
        _product = results[0] as PurchaseProductOption;
        _movements = results[1] as List<ProductMovementModel>;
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

  String _movementLabel(BuildContext context, String type) {
    final l10n = context.l10n;
    return switch (type) {
      'receive' => l10n.movementStockIntake,
      'dispense' => l10n.movementDispense,
      'dose_administration' => l10n.movementDoseAdministered,
      'wastage_discard' => l10n.movementWasteDiscard,
      'audit_adjustment' => l10n.movementAuditAdjustment,
      'transfer' => l10n.movementTransfer,
      _ => type,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = _product;

    return Scaffold(
      appBar: AppBar(
        title: Text(p?.name ?? l10n.productDetailsTitle),
        actions: [
          if (p != null)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () async {
                final updated = await context.push<bool>(
                  AppRoutes.productEdit(p.id),
                );
                if (updated == true && mounted) {
                  unawaited(_load());
                }
              },
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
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
                )
              : p == null
                  ? const SizedBox.shrink()
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          p.name,
                                          style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      if (p.totalStock <= p.reorderThreshold)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.badgeCriticalRose,
                                            borderRadius:
                                                BorderRadius.circular(999),
                                          ),
                                          child: Text(
                                            l10n.lowStockLabel,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors
                                                  .badgeCriticalRoseText,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  if ((p.sku ?? '').isNotEmpty) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      'SKU: ${p.sku}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                  ],
                                  const Divider(height: 18),
                                  _SpecRow(
                                    l10n.currentBalanceLabel,
                                    '${p.totalStock.toStringAsFixed(2)} ${p.baseUnit}',
                                  ),
                                  _SpecRow(
                                    l10n.reorderPointLabel,
                                    '${p.reorderThreshold.toStringAsFixed(2)} ${p.baseUnit}',
                                  ),
                                  _SpecRow(
                                    l10n.contentPerContainerLabel,
                                    '${p.defaultBaseQuantity} ${p.baseUnit}',
                                  ),
                                  _SpecRow(
                                    l10n.defaultPurchasePriceLabel,
                                    p.defaultPurchasePrice.toStringAsFixed(2),
                                  ),
                                  _SpecRow(
                                    l10n.sellingPriceLabel,
                                    p.sellingPrice.toStringAsFixed(2),
                                  ),
                                  _SpecRow(
                                    l10n.defaultTaxLabel,
                                    p.taxName != null
                                        ? '${p.taxName} (${p.taxType == 'fixed' ? p.taxRate.toStringAsFixed(2) : '${p.taxRate.toStringAsFixed(0)}%'})'
                                        : l10n.noTaxOption,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            l10n.recentMovementsTitle,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (_movements.isEmpty)
                            Text(
                              l10n.noMovementsRecorded,
                              style: const TextStyle(color: AppColors.textMuted),
                            )
                          else
                            ..._movements.map(
                              (m) => Card(
                                margin: const EdgeInsets.only(bottom: 8),
                                child: ListTile(
                                  title: Text(
                                    _movementLabel(context, m.movementType),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${m.createdAtFormatted ?? ''} • ${m.batchNumber ?? '-'} • ${m.recordedBy ?? 'System'}',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  trailing: Text(
                                    '${m.isDeduction ? '-' : '+'}${m.quantity.abs().toStringAsFixed(2)} ${p.baseUnit}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: m.isDeduction
                                          ? AppColors.badgeCriticalRoseText
                                          : AppColors.badgeStableMintText,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  final String label;
  final String value;

  const _SpecRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textMuted)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
