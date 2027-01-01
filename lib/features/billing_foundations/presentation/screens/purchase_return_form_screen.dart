import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/clinical_error_formatter.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/utils/positive_number_formatter.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../data/billing_foundations_repository.dart';
import '../../data/purchase_invoices_repository.dart';
import '../../data/purchase_returns_repository.dart';

class _LinkedDraftLine {
  final ReturnableInvoiceItemModel item;
  bool selected;
  final TextEditingController qtyCtrl;

  _LinkedDraftLine({
    required this.item,
    this.selected = false,
    String initialQty = '1',
  }) : qtyCtrl = TextEditingController(text: initialQty);

  void dispose() => qtyCtrl.dispose();
}

class _StandaloneDraftLine {
  final ReturnableBatchOption batch;
  final TextEditingController qtyCtrl;
  final TextEditingController priceCtrl;
  String? taxId;

  _StandaloneDraftLine({
    required this.batch,
    String initialQty = '1',
    String? initialPrice,
    this.taxId,
  })  : qtyCtrl = TextEditingController(text: initialQty),
        priceCtrl = TextEditingController(
          text: initialPrice ?? batch.unitCostPerContainer.toStringAsFixed(2),
        );

  void dispose() {
    qtyCtrl.dispose();
    priceCtrl.dispose();
  }
}

class PurchaseReturnFormScreen extends StatefulWidget {
  final String? returnId;
  final String? initialPurchaseInvoiceId;
  final IPurchaseReturnsRepository? returnsRepository;
  final IPurchaseInvoicesRepository? purchasesRepository;
  final IBillingFoundationsRepository? foundationsRepository;

  const PurchaseReturnFormScreen({
    super.key,
    this.returnId,
    this.initialPurchaseInvoiceId,
    this.returnsRepository,
    this.purchasesRepository,
    this.foundationsRepository,
  });

  @override
  State<PurchaseReturnFormScreen> createState() => _PurchaseReturnFormScreenState();
}

class _PurchaseReturnFormScreenState extends State<PurchaseReturnFormScreen> {
  final _reasonCtrl = TextEditingController();
  String _returnMode = 'invoice_linked';
  String _returnDate = DateTime.now().toIso8601String().substring(0, 10);
  String? _selectedInvoiceId;
  String? _selectedSupplierId;

  bool _loading = true;
  bool _saving = false;
  String? _error;

  List<PurchaseInvoiceModel> _postedInvoices = const [];
  List<SupplierItem> _suppliers = const [];
  List<ReturnableBatchOption> _batches = const [];
  final List<_LinkedDraftLine> _linkedLines = [];
  final List<_StandaloneDraftLine> _standaloneLines = [];

  IPurchaseReturnsRepository get _retRepo =>
      widget.returnsRepository ?? context.read<IPurchaseReturnsRepository>();
  IPurchaseInvoicesRepository get _invRepo =>
      widget.purchasesRepository ?? context.read<IPurchaseInvoicesRepository>();
  IBillingFoundationsRepository get _foundRepo =>
      widget.foundationsRepository ?? context.read<IBillingFoundationsRepository>();

  bool get _isEdit => widget.returnId != null;

  @override
  void initState() {
    super.initState();
    _selectedInvoiceId = widget.initialPurchaseInvoiceId;
    WidgetsBinding.instance.addPostFrameCallback((_) => _initLoad());
  }

  @override
  void dispose() {
    _reasonCtrl.dispose();
    for (final l in _linkedLines) {
      l.dispose();
    }
    for (final l in _standaloneLines) {
      l.dispose();
    }
    super.dispose();
  }

  Future<void> _initLoad() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait<dynamic>([
        _invRepo.listInvoices(status: 'posted'),
        _foundRepo.fetchSuppliers(),
        _retRepo.listReturnableBatches(),
      ]);

      _postedInvoices = results[0] as List<PurchaseInvoiceModel>;
      _suppliers = results[1] as List<SupplierItem>;
      _batches = results[2] as List<ReturnableBatchOption>;

      if (_isEdit) {
        final existing = await _retRepo.getReturn(widget.returnId!);
        _returnMode = existing.returnMode;
        _returnDate = existing.returnDate;
        _reasonCtrl.text = existing.reason ?? '';
        _selectedSupplierId = existing.supplierId;
        _selectedInvoiceId = existing.purchaseInvoiceId;

        if (_returnMode == 'invoice_linked' && _selectedInvoiceId != null) {
          await _loadInvoiceItems(_selectedInvoiceId!, existingItems: existing.items);
        } else {
          final batchMap = {for (final b in _batches) b.id: b};
          for (final item in existing.items) {
            final b = item.inventoryBatchId != null ? batchMap[item.inventoryBatchId!] : null;
            if (b != null) {
              _standaloneLines.add(
                _StandaloneDraftLine(
                  batch: b,
                  initialQty: item.containersCount.toString(),
                  initialPrice: item.unitPrice.toStringAsFixed(2),
                  taxId: item.taxId,
                ),
              );
            }
          }
        }
      } else if (_selectedInvoiceId != null && _selectedInvoiceId!.isNotEmpty) {
        await _loadInvoiceItems(_selectedInvoiceId!);
      }

      if (!mounted) return;
      setState(() => _loading = false);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = ClinicalErrorFormatter.format(e);
        _loading = false;
      });
    }
  }

  Future<void> _loadInvoiceItems(
    String invoiceId, {
    List<PurchaseReturnItemModel>? existingItems,
  }) async {
    final data = await _retRepo.getReturnableInvoiceItems(invoiceId);
    for (final l in _linkedLines) {
      l.dispose();
    }
    _linkedLines.clear();

    final existingByItemId = {
      for (final i in existingItems ?? const <PurchaseReturnItemModel>[])
        if (i.purchaseInvoiceItemId != null) i.purchaseInvoiceItemId!: i,
    };

    for (final item in data.items) {
      final ex = existingByItemId[item.purchaseInvoiceItemId];
      _linkedLines.add(
        _LinkedDraftLine(
          item: item,
          selected: ex != null || (existingItems == null && item.maxReturnableContainers > 0 && data.items.length == 1),
          initialQty: ex != null
              ? ex.containersCount.toString()
              : (item.maxReturnableContainers > 0 ? '1' : '0'),
        ),
      );
    }
  }

  Future<void> _save({required bool saveAndPost}) async {
    final l10n = context.l10n;
    final items = <Map<String, dynamic>>[];

    if (_returnMode == 'invoice_linked') {
      for (final l in _linkedLines) {
        if (!l.selected) continue;
        final qty = int.tryParse(l.qtyCtrl.text.trim()) ?? 0;
        if (qty <= 0) continue;
        items.add({
          'purchase_invoice_item_id': l.item.purchaseInvoiceItemId,
          'containers_count': qty,
        });
      }
    } else {
      for (final l in _standaloneLines) {
        final qty = int.tryParse(l.qtyCtrl.text.trim()) ?? 0;
        final price = double.tryParse(l.priceCtrl.text.trim()) ?? 0.0;
        if (qty <= 0) continue;
        items.add({
          'product_id': l.batch.productId,
          'inventory_batch_id': l.batch.id,
          'containers_count': qty,
          'unit_price': price,
          if (l.taxId != null) 'tax_id': l.taxId,
        });
      }
    }

    if (items.isEmpty) {
      AppSnackbar.showError(context, l10n.addBatchToReturnPrompt);
      return;
    }

    final payload = <String, dynamic>{
      'return_mode': _returnMode,
      if (_returnMode == 'invoice_linked') 'purchase_invoice_id': _selectedInvoiceId,
      if (_returnMode == 'standalone') 'supplier_id': _selectedSupplierId,
      'return_date': _returnDate,
      if (_reasonCtrl.text.trim().isNotEmpty) 'reason': _reasonCtrl.text.trim(),
      'save_and_post': saveAndPost,
      'items': items,
    };

    setState(() => _saving = true);
    try {
      if (_isEdit) {
        await _retRepo.updateReturn(widget.returnId!, payload);
      } else {
        await _retRepo.createReturn(payload);
      }
      if (!mounted) return;
      AppSnackbar.showSuccess(
        context,
        saveAndPost ? l10n.purchaseReturnPostedSuccess : l10n.purchaseReturnSavedSuccess,
      );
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
    return Scaffold(
      appBar: AppBar(title: Text(l10n.newPurchaseReturn)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    SegmentedButton<String>(
                      segments: [
                        ButtonSegment(
                          value: 'invoice_linked',
                          label: Text(l10n.invoiceLinkedReturn),
                        ),
                        ButtonSegment(
                          value: 'standalone',
                          label: Text(l10n.standaloneReturn),
                        ),
                      ],
                      selected: {_returnMode},
                      onSelectionChanged: _isEdit || widget.initialPurchaseInvoiceId != null
                          ? null
                          : (s) => setState(() => _returnMode = s.first),
                    ),
                    const SizedBox(height: 16),
                    if (_returnMode == 'invoice_linked') ...[
                      DropdownButtonFormField<String>(
                        initialValue: _selectedInvoiceId,
                        decoration: InputDecoration(
                          labelText: l10n.selectPurchaseInvoicePrompt,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        items: _postedInvoices
                            .where((inv) => inv.returnStatus != 'full' || inv.id == _selectedInvoiceId)
                            .map((inv) => DropdownMenuItem(
                                  value: inv.id,
                                  child: Text('${inv.invoiceNumber} — ${inv.supplierName}'),
                                ))
                            .toList(),
                        onChanged: _isEdit
                            ? null
                            : (val) async {
                                if (val == null) return;
                                setState(() => _selectedInvoiceId = val);
                                await _loadInvoiceItems(val);
                                if (mounted) setState(() {});
                              },
                      ),
                      const SizedBox(height: 16),
                      ..._linkedLines.map((line) => Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CheckboxListTile(
                                    contentPadding: EdgeInsets.zero,
                                    value: line.selected,
                                    onChanged: line.item.maxReturnableContainers == 0
                                        ? null
                                        : (v) => setState(() => line.selected = v ?? false),
                                    title: Text(
                                      line.item.productName,
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    subtitle: Text(
                                      '${line.item.batchNumber ?? ''} • ${l10n.maxReturnableLabel}: ${line.item.maxReturnableContainers}'
                                      '${line.item.isExpired ? ' (${l10n.expiredLabel})' : ''}',
                                    ),
                                  ),
                                  if (line.selected)
                                    TextField(
                                      controller: line.qtyCtrl,
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [PositiveIntInputFormatter()],
                                      decoration: InputDecoration(
                                        labelText: '${l10n.qtyContainersLabel} (${l10n.maxReturnableLabel}: ${line.item.maxReturnableContainers})',
                                        isDense: true,
                                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          )),
                    ] else ...[
                      DropdownButtonFormField<String>(
                        initialValue: _selectedSupplierId,
                        decoration: InputDecoration(
                          labelText: l10n.suppliersTitle,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        items: _suppliers
                            .map((s) => DropdownMenuItem(value: s.id, child: Text(s.name)))
                            .toList(),
                        onChanged: (val) => setState(() => _selectedSupplierId = val),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          labelText: l10n.addBatchToReturnPrompt,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        items: _batches
                            .where((b) => !_standaloneLines.any((l) => l.batch.id == b.id))
                            .map((b) => DropdownMenuItem(
                                  value: b.id,
                                  child: Text(
                                    '${b.productName} • ${b.batchNumber} (${b.sealedContainersCount})',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ))
                            .toList(),
                        onChanged: (batchId) {
                          if (batchId == null) return;
                          final b = _batches.firstWhere((x) => x.id == batchId);
                          setState(() {
                            _standaloneLines.add(_StandaloneDraftLine(batch: b, taxId: b.taxId));
                          });
                        },
                      ),
                      const SizedBox(height: 12),
                      ..._standaloneLines.asMap().entries.map((entry) {
                        final idx = entry.key;
                        final l = entry.value;
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${l.batch.productName} (${l.batch.batchNumber})',
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.close, color: AppColors.badgeCriticalRoseText),
                                      onPressed: () => setState(() => _standaloneLines.removeAt(idx)),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: l.qtyCtrl,
                                        keyboardType: TextInputType.number,
                                        inputFormatters: [PositiveIntInputFormatter()],
                                        decoration: InputDecoration(
                                          labelText: '${l10n.qtyContainersLabel} (${l10n.maxReturnableLabel}: ${l.batch.sealedContainersCount})',
                                          isDense: true,
                                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: TextField(
                                        controller: l.priceCtrl,
                                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                        inputFormatters: [PositiveDecimalInputFormatter()],
                                        decoration: InputDecoration(
                                          labelText: l10n.unitPriceLabel,
                                          isDense: true,
                                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                    const SizedBox(height: 12),
                    TextField(
                      controller: _reasonCtrl,
                      decoration: InputDecoration(
                        labelText: l10n.returnReasonLabel,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _saving ? null : () => _save(saveAndPost: false),
                            child: Text(l10n.saveDraftAction),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _saving ? null : () => _save(saveAndPost: true),
                            child: Text(l10n.postAndDeductAction),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
    );
  }
}
