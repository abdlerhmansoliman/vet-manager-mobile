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
import '../../data/purchase_invoices_repository.dart';

class PurchaseDetailScreen extends StatefulWidget {
  final String invoiceId;
  final IPurchaseInvoicesRepository? repository;
  final bool? canManageBilling;

  const PurchaseDetailScreen({
    super.key,
    required this.invoiceId,
    this.repository,
    this.canManageBilling,
  });

  @override
  State<PurchaseDetailScreen> createState() => _PurchaseDetailScreenState();
}

class _PurchaseDetailScreenState extends State<PurchaseDetailScreen> {
  PurchaseInvoiceModel? _invoice;
  bool _loading = true;
  bool _busy = false;
  String? _error;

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

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final inv = await _repo.getInvoice(widget.invoiceId);
      if (!mounted) return;
      setState(() {
        _invoice = inv;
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

  Future<void> _postInvoice() async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    try {
      final updated = await _repo.postInvoice(widget.invoiceId);
      if (!mounted) return;
      setState(() {
        _invoice = updated;
        _busy = false;
      });
      AppSnackbar.showSuccess(context, l10n.purchasePostedSuccess);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      AppSnackbar.showError(context, e);
    }
  }

  Future<void> _deleteDraft() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteDraftTitle),
        content: Text(l10n.deleteDraftConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancelAction),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.badgeCriticalRoseText,
              minimumSize: const Size(0, 42),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            child: Text(l10n.deleteAction),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _busy = true);
    try {
      await _repo.deleteInvoice(widget.invoiceId);
      if (!mounted) return;
      AppSnackbar.showSuccess(context, l10n.purchaseDeletedSuccess);
      context.pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      AppSnackbar.showError(context, e);
    }
  }

  Future<void> _openPaymentSheet(PurchaseInvoiceModel inv) async {
    final l10n = context.l10n;
    final formKey = GlobalKey<FormState>();
    final amountCtrl = TextEditingController(
      text: inv.remainingAmount.toStringAsFixed(2),
    );
    final refCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    var method = 'cash';
    final today = DateTime.now().toIso8601String().split('T').first;

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.recordPaymentAction,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: amountCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      PositiveDecimalInputFormatter(decimalRange: 2),
                    ],
                    decoration:
                        InputDecoration(labelText: '${l10n.paymentAmount} *'),
                    validator: (v) {
                      final parsed = double.tryParse((v ?? '').trim());
                      if (parsed == null || parsed <= 0) {
                        return l10n.invalidNumberError;
                      }
                      if (parsed > inv.remainingAmount + 0.001) {
                        return l10n.paymentExceedsRemainingError;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: method,
                    decoration: InputDecoration(labelText: l10n.paymentMethod),
                    items: [
                      DropdownMenuItem(
                        value: 'cash',
                        child: Text(l10n.paymentMethodCash),
                      ),
                      DropdownMenuItem(
                        value: 'bank_transfer',
                        child: Text(l10n.paymentMethodBankTransfer),
                      ),
                      DropdownMenuItem(
                        value: 'card',
                        child: Text(l10n.paymentMethodCard),
                      ),
                      DropdownMenuItem(
                        value: 'check',
                        child: Text(l10n.paymentMethodCheck),
                      ),
                    ],
                    onChanged: (v) => setSheetState(() => method = v ?? 'cash'),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: refCtrl,
                    decoration: InputDecoration(labelText: l10n.referenceNumber),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: notesCtrl,
                    decoration: InputDecoration(labelText: l10n.notesLabel),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () async {
                      if (!formKey.currentState!.validate()) return;
                      try {
                        await _repo.recordPayment(inv.id, {
                          'amount': double.parse(amountCtrl.text.trim()),
                          'payment_date': today,
                          'payment_method': method,
                          'reference_number': refCtrl.text.trim().isEmpty
                              ? null
                              : refCtrl.text.trim(),
                          'notes': notesCtrl.text.trim().isEmpty
                              ? null
                              : notesCtrl.text.trim(),
                        });
                        if (ctx.mounted) Navigator.pop(ctx, true);
                      } catch (e) {
                        if (ctx.mounted) AppSnackbar.showError(ctx, e);
                      }
                    },
                    child: Text(l10n.saveAction),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (saved == true && mounted) {
      AppSnackbar.showSuccess(context, l10n.paymentRecordedSuccess);
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canManage = _canManage;
    final inv = _invoice;

    return Scaffold(
      appBar: AppBar(
        title: Text(inv?.invoiceNumber ?? l10n.purchaseDetailTitle),
        actions: [
          if (inv != null && inv.isDraft && canManage) ...[
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: _busy
                  ? null
                  : () async {
                      final updated = await context.push<bool>(
                        AppRoutes.purchaseEdit(inv.id),
                      );
                      if (updated == true && mounted) unawaited(_load());
                    },
            ),
            IconButton(
              icon: const Icon(
                Icons.delete_outline,
                color: AppColors.badgeCriticalRoseText,
              ),
              onPressed: _busy ? null : _deleteDraft,
            ),
          ],
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_error!),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _load,
                        child: Text(l10n.retryAction),
                      ),
                    ],
                  ),
                )
              : inv == null
                  ? const SizedBox.shrink()
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          _SummaryCard(invoice: inv),
                          const SizedBox(height: 12),
                          if (canManage && inv.isDraft)
                            ElevatedButton.icon(
                              onPressed: _busy ? null : _postInvoice,
                              icon: const Icon(Icons.check_circle_outline),
                              label: Text(l10n.postAndReceiveAction),
                            ),
                          if (canManage &&
                              inv.isPosted &&
                              inv.remainingAmount > 0)
                            ElevatedButton.icon(
                              onPressed:
                                  _busy ? null : () => _openPaymentSheet(inv),
                              icon: const Icon(Icons.payments_outlined),
                              label: Text(l10n.recordPaymentAction),
                            ),
                          if (canManage &&
                              inv.isPosted &&
                              inv.returnStatus != 'full') ...[
                            const SizedBox(height: 8),
                            OutlinedButton.icon(
                              onPressed: _busy
                                  ? null
                                  : () async {
                                      final ok = await context.push(
                                        '${AppRoutes.purchaseReturnCreate}?purchase_invoice_id=${inv.id}',
                                      );
                                      if (ok == true && mounted) unawaited(_load());
                                    },
                              icon: const Icon(Icons.assignment_return_outlined),
                              label: Text(l10n.createReturnAction),
                            ),
                          ],
                          const SizedBox(height: 16),
                          Text(
                            l10n.invoiceItemsTitle,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ...inv.items.map(
                            (item) => Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            item.productName,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          item.lineTotal.toStringAsFixed(2),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${item.containersCount} x ${item.unitPrice.toStringAsFixed(2)} • ${l10n.taxLabel}: ${item.taxType == 'fixed' ? item.taxRate.toStringAsFixed(2) : '${item.taxRate.toStringAsFixed(0)}%'}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                    if ((item.batchNumber ?? '').isNotEmpty ||
                                        (item.expirationDate ?? '').isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 4),
                                        child: Text(
                                          '${l10n.batchNumberLabel}: ${item.batchNumber ?? '-'} • ${l10n.expiryDateLabel}: ${item.expirationDate ?? '-'}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: AppColors.textMuted,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            l10n.paymentsHistoryTitle,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (inv.payments.isEmpty)
                            Text(
                              l10n.noPaymentsRecorded,
                              style: const TextStyle(
                                color: AppColors.textMuted,
                              ),
                            )
                          else
                            ...inv.payments.map(
                              (p) => Card(
                                margin: const EdgeInsets.only(bottom: 8),
                                child: ListTile(
                                  title: Text(
                                    p.amount.toStringAsFixed(2),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${p.paymentDate} • ${p.paymentMethod}${p.referenceNumber != null ? ' • ${p.referenceNumber}' : ''}',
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

class _SummaryCard extends StatelessWidget {
  final PurchaseInvoiceModel invoice;

  const _SummaryCard({required this.invoice});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              invoice.supplierName,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${l10n.invoiceDateLabel}: ${invoice.invoiceDate}',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textMuted,
              ),
            ),
            const Divider(height: 18),
            _RowLine(l10n.subtotalLabel, invoice.subtotal.toStringAsFixed(2)),
            _RowLine(
              l10n.discountLabel,
              '-${invoice.discountAmount.toStringAsFixed(2)}',
            ),
            _RowLine(l10n.taxLabel, invoice.taxAmount.toStringAsFixed(2)),
            const Divider(height: 14),
            _RowLine(
              l10n.totalAmountLabel,
              invoice.totalAmount.toStringAsFixed(2),
              bold: true,
            ),
            if (invoice.returnedAmount > 0) ...[
              _RowLine(
                l10n.returnedAmountLabel,
                '-${invoice.returnedAmount.toStringAsFixed(2)}',
              ),
              _RowLine(
                l10n.netTotalLabel,
                invoice.netTotalAmount.toStringAsFixed(2),
                bold: true,
              ),
            ],
            _RowLine(l10n.paidAmountLabel, invoice.paidAmount.toStringAsFixed(2)),
            _RowLine(
              l10n.remainingBalanceLabel,
              invoice.remainingAmount.toStringAsFixed(2),
              bold: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _RowLine extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;

  const _RowLine(this.label, this.value, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
      fontSize: bold ? 15 : 13,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }
}
