import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/errors/clinical_error_formatter.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/utils/positive_number_formatter.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../data/purchase_invoices_repository.dart';
import '../../data/purchase_returns_repository.dart';
import '../../data/qty_adjustments_repository.dart';

class QtyAdjustmentFormScreen extends StatefulWidget {
  final IQtyAdjustmentsRepository? adjustmentsRepository;
  final IPurchaseInvoicesRepository? purchasesRepository;
  final IPurchaseReturnsRepository? returnsRepository;

  const QtyAdjustmentFormScreen({
    super.key,
    this.adjustmentsRepository,
    this.purchasesRepository,
    this.returnsRepository,
  });

  @override
  State<QtyAdjustmentFormScreen> createState() => _QtyAdjustmentFormScreenState();
}

class _QtyAdjustmentFormScreenState extends State<QtyAdjustmentFormScreen> {
  final _batchCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController(text: '1');
  final _costCtrl = TextEditingController();
  final _reasonCtrl = TextEditingController();

  String _adjustmentType = 'opening_stock';
  String? _selectedProductId;
  String? _selectedBatchId;

  bool _loading = true;
  bool _saving = false;
  String? _error;

  List<PurchaseProductOption> _products = const [];
  List<ReturnableBatchOption> _batches = const [];

  IQtyAdjustmentsRepository get _adjRepo =>
      widget.adjustmentsRepository ?? context.read<IQtyAdjustmentsRepository>();
  IPurchaseInvoicesRepository get _invRepo =>
      widget.purchasesRepository ?? context.read<IPurchaseInvoicesRepository>();
  IPurchaseReturnsRepository get _retRepo =>
      widget.returnsRepository ?? context.read<IPurchaseReturnsRepository>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _batchCtrl.dispose();
    _expiryCtrl.dispose();
    _qtyCtrl.dispose();
    _costCtrl.dispose();
    _reasonCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait<dynamic>([
        _invRepo.listProducts(),
        _retRepo.listReturnableBatches(),
      ]);
      if (!mounted) return;
      setState(() {
        _products = results[0] as List<PurchaseProductOption>;
        _batches = results[1] as List<ReturnableBatchOption>;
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

  Future<void> _submit() async {
    final l10n = context.l10n;
    final qty = int.tryParse(_qtyCtrl.text.trim()) ?? 0;
    if (_selectedProductId == null || qty <= 0 || _reasonCtrl.text.trim().isEmpty) {
      AppSnackbar.showError(context, l10n.invalidNumberError);
      return;
    }

    final payload = <String, dynamic>{
      'adjustment_type': _adjustmentType,
      'product_id': _selectedProductId,
      'containers_count': qty,
      'reason': _reasonCtrl.text.trim(),
    };

    if (_adjustmentType == 'decrease') {
      payload['inventory_batch_id'] = _selectedBatchId;
    } else {
      payload['batch_number'] = _batchCtrl.text.trim();
      payload['expiration_date'] = _expiryCtrl.text.trim();
      final cost = double.tryParse(_costCtrl.text.trim());
      if (cost != null) payload['unit_cost'] = cost;
    }

    setState(() => _saving = true);
    try {
      await _adjRepo.createAdjustment(payload);
      if (!mounted) return;
      AppSnackbar.showSuccess(context, l10n.stockAdjustmentSavedSuccess);
      context.pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      AppSnackbar.showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final productBatches = _batches.where((b) => b.productId == _selectedProductId).toList();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.newStockAdjustment)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    SegmentedButton<String>(
                      segments: [
                        ButtonSegment(value: 'opening_stock', label: Text(l10n.openingStockType)),
                        ButtonSegment(value: 'increase', label: Text(l10n.increaseType)),
                        ButtonSegment(value: 'decrease', label: Text(l10n.decreaseType)),
                      ],
                      selected: {_adjustmentType},
                      onSelectionChanged: (s) => setState(() => _adjustmentType = s.first),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedProductId,
                      decoration: InputDecoration(
                        labelText: l10n.inventoryProductsTitle,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      items: _products
                          .map((p) => DropdownMenuItem(value: p.id, child: Text(p.name)))
                          .toList(),
                      onChanged: (v) {
                        setState(() {
                          _selectedProductId = v;
                          _selectedBatchId = null;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    if (_adjustmentType == 'decrease')
                      DropdownButtonFormField<String>(
                        initialValue: _selectedBatchId,
                        decoration: InputDecoration(
                          labelText: l10n.batchNumberLabel,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        items: productBatches
                            .map((b) => DropdownMenuItem(
                                  value: b.id,
                                  child: Text('${b.batchNumber} (${b.sealedContainersCount})'),
                                ))
                            .toList(),
                        onChanged: (v) => setState(() => _selectedBatchId = v),
                      )
                    else ...[
                      TextField(
                        controller: _batchCtrl,
                        decoration: InputDecoration(
                          labelText: l10n.batchNumberLabel,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _expiryCtrl,
                        decoration: InputDecoration(
                          labelText: '${l10n.expiryDateLabel} (YYYY-MM-DD)',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _costCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: [PositiveDecimalInputFormatter()],
                        decoration: InputDecoration(
                          labelText: l10n.unitPriceLabel,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    TextField(
                      controller: _qtyCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [PositiveIntInputFormatter()],
                      decoration: InputDecoration(
                        labelText: l10n.qtyContainersLabel,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _reasonCtrl,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: l10n.adjustmentReasonRequiredLabel,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _saving ? null : _submit,
                      child: Text(l10n.saveAction),
                    ),
                  ],
                ),
    );
  }
}
