import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/clinical_error_formatter.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/utils/positive_number_formatter.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../staff_profile/domain/entities/staff_entity.dart';
import '../../data/purchase_returns_repository.dart';

class PurchaseReturnDetailScreen extends StatefulWidget {
  final String returnId;
  final IPurchaseReturnsRepository? repository;
  final bool? canManageBilling;

  const PurchaseReturnDetailScreen({
    super.key,
    required this.returnId,
    this.repository,
    this.canManageBilling,
  });

  @override
  State<PurchaseReturnDetailScreen> createState() => _PurchaseReturnDetailScreenState();
}

class _PurchaseReturnDetailScreenState extends State<PurchaseReturnDetailScreen> {
  PurchaseReturnModel? _return;
  bool _loading = true;
  bool _busy = false;
  String? _error;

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

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final ret = await _repo.getReturn(widget.returnId);
      if (!mounted) return;
      setState(() {
        _return = ret;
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

  Future<void> _postReturn() async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    try {
      final updated = await _repo.postReturn(widget.returnId);
      if (!mounted) return;
      setState(() {
        _return = updated;
        _busy = false;
      });
      AppSnackbar.showSuccess(context, l10n.purchaseReturnPostedSuccess);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      AppSnackbar.showError(context, e);
    }
  }

  Future<void> _deleteDraft() async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    try {
      await _repo.deleteReturn(widget.returnId);
      if (!mounted) return;
      AppSnackbar.showSuccess(context, l10n.purchaseReturnDeletedSuccess);
      context.pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      AppSnackbar.showError(context, e);
    }
  }

  Future<void> _openRefundSheet(PurchaseReturnModel ret) async {
    final l10n = context.l10n;
    final amountCtrl = TextEditingController(
      text: ret.remainingAmount.toStringAsFixed(2),
    );
    String method = 'cash';

    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: StatefulBuilder(
          builder: (ctx, setModalState) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.recordRefundAction,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [PositiveDecimalInputFormatter()],
                decoration: InputDecoration(
                  labelText: l10n.paymentAmount,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: method,
                decoration: InputDecoration(
                  labelText: l10n.paymentMethod,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                items: [
                  DropdownMenuItem(value: 'cash', child: Text(l10n.paymentMethodCash)),
                  DropdownMenuItem(value: 'bank_transfer', child: Text(l10n.paymentMethodBankTransfer)),
                  DropdownMenuItem(value: 'card', child: Text(l10n.paymentMethodCard)),
                  DropdownMenuItem(value: 'check', child: Text(l10n.paymentMethodCheck)),
                ],
                onChanged: (v) => setModalState(() => method = v ?? 'cash'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.saveAction),
              ),
            ],
          ),
        ),
      ),
    );

    if (ok != true) return;
    final amount = double.tryParse(amountCtrl.text.trim()) ?? 0;
    if (amount <= 0) return;

    setState(() => _busy = true);
    try {
      final updated = await _repo.recordRefund(ret.id, {
        'amount': amount,
        'payment_date': DateTime.now().toIso8601String().substring(0, 10),
        'payment_method': method,
      });
      if (!mounted) return;
      setState(() {
        _return = updated;
        _busy = false;
      });
      AppSnackbar.showSuccess(context, l10n.refundRecordedSuccess);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      AppSnackbar.showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(_return?.returnNumber ?? l10n.purchaseReturnsTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : _return == null
                  ? const SizedBox.shrink()
                  : ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _return!.returnNumber,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Chip(
                                      label: Text(
                                        _return!.isPosted ? l10n.purchaseStatusPosted : l10n.purchaseStatusDraft,
                                      ),
                                    ),
                                  ],
                                ),
                                Text('${l10n.suppliersTitle}: ${_return!.supplierName}'),
                                Text('${l10n.returnDateLabel}: ${_return!.returnDate}'),
                                if (_return!.purchaseInvoiceNumber != null)
                                  Text('${l10n.purchaseDetailTitle}: ${_return!.purchaseInvoiceNumber}'),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        ..._return!.items.map((item) => Card(
                              child: ListTile(
                                title: Text(
                                  item.productName,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text(
                                  '${item.batchNumber ?? ''} • ${l10n.qtyContainersLabel}: ${item.containersCount} × ${item.unitPrice.toStringAsFixed(2)}',
                                ),
                                trailing: Text(
                                  item.lineTotal.toStringAsFixed(2),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryEmerald,
                                  ),
                                ),
                              ),
                            )),
                        const SizedBox(height: 12),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              children: [
                                _row(l10n.subtotalLabel, _return!.subtotal.toStringAsFixed(2)),
                                _row(l10n.discountLabel, '- ${_return!.discountAmount.toStringAsFixed(2)}'),
                                _row(l10n.taxLabel, '+ ${_return!.taxAmount.toStringAsFixed(2)}'),
                                const Divider(),
                                _row(l10n.totalAmountLabel, _return!.totalAmount.toStringAsFixed(2), bold: true),
                                _row(l10n.creditAppliedLabel, _return!.creditAppliedAmount.toStringAsFixed(2)),
                                _row(l10n.refundableAmountLabel, _return!.refundableAmount.toStringAsFixed(2)),
                                _row(l10n.refundedAmountLabel, _return!.paidAmount.toStringAsFixed(2)),
                                _row(l10n.remainingRefundLabel, _return!.remainingAmount.toStringAsFixed(2), bold: true),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (_canManage && _return!.isDraft) ...[
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: _busy
                                      ? null
                                      : () async {
                                          final ok = await context.push(
                                            AppRoutes.purchaseReturnEdit(_return!.id),
                                          );
                                          if (ok == true && mounted) unawaited(_load());
                                        },
                                  child: Text(l10n.edit),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: _busy ? null : _postReturn,
                                  child: Text(l10n.postAndDeductAction),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: _busy ? null : _deleteDraft,
                            child: Text(
                              l10n.deleteAction,
                              style: const TextStyle(color: AppColors.badgeCriticalRoseText),
                            ),
                          ),
                        ],
                        if (_canManage && _return!.isPosted && _return!.remainingAmount > 0)
                          ElevatedButton.icon(
                            onPressed: _busy ? null : () => _openRefundSheet(_return!),
                            icon: const Icon(Icons.payments_outlined),
                            label: Text(l10n.recordRefundAction),
                          ),
                      ],
                    ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.w600)),
        ],
      ),
    );
  }
}
