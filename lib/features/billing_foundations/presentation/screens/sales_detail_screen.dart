import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/utils/positive_number_formatter.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../staff_profile/domain/entities/staff_entity.dart';
import '../../data/sales_invoices_repository.dart';

class SalesDetailScreen extends StatefulWidget {
  final String invoiceId;
  final ISalesInvoicesRepository? repository;
  final bool? canManageBilling;

  const SalesDetailScreen({
    super.key,
    required this.invoiceId,
    this.repository,
    this.canManageBilling,
  });

  @override
  State<SalesDetailScreen> createState() => _SalesDetailScreenState();
}

class _SalesDetailScreenState extends State<SalesDetailScreen> {
  SalesInvoiceModel? _invoice;
  bool _loading = true;
  String? _error;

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
    unawaited(_load());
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
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _postDraft() async {
    try {
      final posted = await _repo.postInvoice(widget.invoiceId, payload: {'payment_mode': 'paid'});
      if (!mounted) return;
      setState(() => _invoice = posted);
      AppSnackbar.showSuccess(context, context.l10n.salesInvoicePostedSuccess);
    } catch (e) {
      if (mounted) AppSnackbar.showError(context, e.toString());
    }
  }

  Future<void> _deleteDraft() async {
    try {
      await _repo.deleteInvoice(widget.invoiceId);
      if (!mounted) return;
      context.pop(true);
    } catch (e) {
      if (mounted) AppSnackbar.showError(context, e.toString());
    }
  }

  Future<void> _recordPayment() async {
    final inv = _invoice;
    if (inv == null) return;
    final l10n = context.l10n;
    final amountCtrl = TextEditingController(text: inv.remainingAmount.toStringAsFixed(2));
    String method = 'cash';

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.recordPaymentAction),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [PositiveDecimalInputFormatter()],
              decoration: InputDecoration(labelText: l10n.amountLabel),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: method,
              decoration: InputDecoration(labelText: l10n.paymentMethodLabel),
              items: const [
                DropdownMenuItem(value: 'cash', child: Text('Cash')),
                DropdownMenuItem(value: 'card', child: Text('Card')),
                DropdownMenuItem(value: 'bank_transfer', child: Text('Bank Transfer')),
              ],
              onChanged: (v) => method = v ?? 'cash',
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.saveAction)),
        ],
      ),
    );

    if (ok != true) return;
    try {
      final updated = await _repo.recordPayment(widget.invoiceId, {
        'amount': double.tryParse(amountCtrl.text) ?? 0.0,
        'payment_date': DateTime.now().toIso8601String().substring(0, 10),
        'payment_method': method,
      });
      if (!mounted) return;
      setState(() => _invoice = updated);
    } catch (e) {
      if (mounted) AppSnackbar.showError(context, e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final inv = _invoice;
    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        title: Text(inv?.invoiceNumber ?? l10n.salesInvoicesTitle),
        backgroundColor: AppColors.backgroundCream,
        actions: [
          if (_canManage && inv != null && inv.isDraft) ...[
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () async {
                final updated = await context.push<bool>(AppRoutes.saleEdit(inv.id));
                if (updated == true && mounted) unawaited(_load());
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: _deleteDraft,
            ),
          ],
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null || inv == null
              ? Center(child: Text(_error ?? 'Error'))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Card(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              inv.isPharmacy ? l10n.pharmacySaleAction : l10n.clinicalInvoiceLabel,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: inv.isPharmacy ? AppColors.primaryEmeraldDark : AppColors.primaryEmerald,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${l10n.customerLabel}: ${inv.effectiveCustomerName.isNotEmpty ? inv.effectiveCustomerName : l10n.walkInCustomerLabel}',
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            if (inv.customerPhone != null && inv.customerPhone!.isNotEmpty)
                              Text(inv.customerPhone!),
                            if (inv.patientName != null) Text('${l10n.patientLabel}: ${inv.patientName}'),
                            if (inv.caseNumber != null) Text('${l10n.caseLabel}: ${inv.caseNumber}'),
                            Text('${l10n.dateLabel}: ${inv.invoiceDate}'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...inv.items.map(
                      (it) => Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(it.description, style: const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text('${it.quantity} ${it.unitLabel ?? ''} × ${it.unitPrice.toStringAsFixed(2)}'),
                          trailing: Text(
                            it.lineTotal.toStringAsFixed(2),
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            _Row(l10n.subtotalLabel, inv.subtotal.toStringAsFixed(2)),
                            _Row(l10n.discountLabel, '-${inv.discountAmount.toStringAsFixed(2)}'),
                            _Row(l10n.taxLabel, '+${inv.taxAmount.toStringAsFixed(2)}'),
                            const Divider(),
                            _Row(l10n.grandTotalLabel, inv.totalAmount.toStringAsFixed(2), bold: true),
                            _Row(l10n.paidAmountLabel, inv.paidAmount.toStringAsFixed(2)),
                            _Row(l10n.remainingBalanceLabel, inv.remainingAmount.toStringAsFixed(2)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (_canManage && inv.isDraft)
                      FilledButton(
                        style: FilledButton.styleFrom(backgroundColor: AppColors.primaryEmerald),
                        onPressed: _postDraft,
                        child: Text(l10n.postInvoiceAction),
                      ),
                    if (_canManage && inv.isPosted && inv.remainingAmount > 0)
                      FilledButton(
                        style: FilledButton.styleFrom(backgroundColor: AppColors.primaryEmerald),
                        onPressed: _recordPayment,
                        child: Text(l10n.recordPaymentAction),
                      ),
                  ],
                ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;

  const _Row(this.label, this.value, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    final s = TextStyle(fontWeight: bold ? FontWeight.w800 : FontWeight.w500);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: s), Text(value, style: s)],
      ),
    );
  }
}
