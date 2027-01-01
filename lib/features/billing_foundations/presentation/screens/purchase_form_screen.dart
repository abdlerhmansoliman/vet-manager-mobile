import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/utils/positive_number_formatter.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../data/billing_foundations_repository.dart';
import '../../data/purchase_invoices_repository.dart';

class _DraftLineItem {
  final String productId;
  final String productName;
  final String baseUnit;
  final TextEditingController qtyCtrl;
  final TextEditingController contentCtrl;
  final TextEditingController priceCtrl;
  final TextEditingController batchCtrl;
  final TextEditingController expiryCtrl;
  String? taxId;

  _DraftLineItem({
    required this.productId,
    required this.productName,
    required this.baseUnit,
    required int containersCount,
    required double baseQuantityPerContainer,
    required double unitPrice,
    String? batchNumber,
    String? expirationDate,
    this.taxId,
  })  : qtyCtrl = TextEditingController(text: containersCount.toString()),
        contentCtrl = TextEditingController(
          text: baseQuantityPerContainer.toString(),
        ),
        priceCtrl = TextEditingController(text: unitPrice.toStringAsFixed(2)),
        batchCtrl = TextEditingController(text: batchNumber ?? ''),
        expiryCtrl = TextEditingController(text: expirationDate ?? '');

  void dispose() {
    qtyCtrl.dispose();
    contentCtrl.dispose();
    priceCtrl.dispose();
    batchCtrl.dispose();
    expiryCtrl.dispose();
  }
}

class PurchaseFormScreen extends StatefulWidget {
  final String? invoiceId;
  final IPurchaseInvoicesRepository? purchaseRepository;
  final IBillingFoundationsRepository? billingRepository;

  const PurchaseFormScreen({
    super.key,
    this.invoiceId,
    this.purchaseRepository,
    this.billingRepository,
  });

  @override
  State<PurchaseFormScreen> createState() => _PurchaseFormScreenState();
}

class _PurchaseFormScreenState extends State<PurchaseFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _invoiceDateCtrl = TextEditingController(
    text: DateTime.now().toIso8601String().split('T').first,
  );
  final _dueDateCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _discountValueCtrl = TextEditingController(text: '0');
  final _initialPaymentCtrl = TextEditingController(text: '0');
  final _initialPayRefCtrl = TextEditingController();

  List<SupplierItem> _suppliers = const [];
  List<TaxItem> _taxes = const [];
  List<DiscountItem> _discounts = const [];
  List<PurchaseProductOption> _products = const [];
  final List<_DraftLineItem> _items = [];

  String? _supplierId;
  String? _discountId;
  String? _discountType;
  String _paymentMode = 'unpaid';
  String _initialPayMethod = 'cash';
  bool _loading = true;
  bool _saving = false;

  IPurchaseInvoicesRepository get _purchaseRepo =>
      widget.purchaseRepository ?? context.read<IPurchaseInvoicesRepository>();

  IBillingFoundationsRepository get _billingRepo =>
      widget.billingRepository ?? context.read<IBillingFoundationsRepository>();

  bool get _isEdit => widget.invoiceId != null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  @override
  void dispose() {
    _invoiceDateCtrl.dispose();
    _dueDateCtrl.dispose();
    _notesCtrl.dispose();
    _discountValueCtrl.dispose();
    _initialPaymentCtrl.dispose();
    _initialPayRefCtrl.dispose();
    for (final item in _items) {
      item.dispose();
    }
    super.dispose();
  }

  Future<void> _bootstrap() async {
    setState(() => _loading = true);
    try {
      final results = await Future.wait([
        _billingRepo.fetchSuppliers(),
        _billingRepo.fetchTaxes(activeOnly: true),
        _billingRepo.fetchDiscounts(activeOnly: true),
        _purchaseRepo.listProducts(),
      ]);
      final suppliers = results[0] as List<SupplierItem>;
      final taxes =
          (results[1] as List<TaxItem>).where((t) => t.isActive).toList();
      final discounts = (results[2] as List<DiscountItem>)
          .where(
            (d) =>
                d.isActive && (d.scope == 'purchases' || d.scope == 'both'),
          )
          .toList();
      final products = results[3] as List<PurchaseProductOption>;

      if (_isEdit) {
        final existing = await _purchaseRepo.getInvoice(widget.invoiceId!);
        _supplierId = existing.supplierId;
        _invoiceDateCtrl.text = existing.invoiceDate;
        _dueDateCtrl.text = existing.dueDate ?? '';
        _notesCtrl.text = existing.notes ?? '';
        _discountId = existing.discountId;
        _discountType = existing.discountType;
        _discountValueCtrl.text = existing.discountValue.toStringAsFixed(2);
        for (final it in existing.items) {
          _items.add(
            _DraftLineItem(
              productId: it.productId,
              productName: it.productName,
              baseUnit: it.baseUnit ?? 'ml',
              containersCount: it.containersCount,
              baseQuantityPerContainer: it.baseQuantityPerContainer,
              unitPrice: it.unitPrice,
              batchNumber: it.batchNumber,
              expirationDate: it.expirationDate,
              taxId: it.taxId,
            ),
          );
        }
      }

      if (!mounted) return;
      setState(() {
        _suppliers = suppliers;
        _taxes = taxes;
        _discounts = discounts;
        _products = products;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      AppSnackbar.showError(context, e);
    }
  }

  TaxItem? _taxFor(String? taxId) {
    if (taxId == null) return null;
    for (final t in _taxes) {
      if (t.id == taxId) return t;
    }
    return null;
  }

  double get _subtotal {
    var sum = 0.0;
    for (final item in _items) {
      final qty = int.tryParse(item.qtyCtrl.text.trim()) ?? 0;
      final price = double.tryParse(item.priceCtrl.text.trim()) ?? 0;
      sum += qty * price;
    }
    return sum;
  }

  double get _discountAmount {
    final val = double.tryParse(_discountValueCtrl.text.trim()) ?? 0;
    if (_discountType == 'percentage') {
      return (_subtotal * (val.clamp(0, 100) / 100));
    }
    if (_discountType == 'fixed') {
      return val.clamp(0, _subtotal);
    }
    return 0;
  }

  double get _taxTotal {
    final sub = _subtotal;
    if (sub <= 0) return 0;
    final disc = _discountAmount;
    var totalTax = 0.0;
    for (final item in _items) {
      final qty = int.tryParse(item.qtyCtrl.text.trim()) ?? 0;
      final price = double.tryParse(item.priceCtrl.text.trim()) ?? 0;
      final lineSub = qty * price;
      final lineDisc = disc * (lineSub / sub);
      final lineNet = (lineSub - lineDisc).clamp(0.0, lineSub);
      final taxRule = _taxFor(item.taxId);
      if (taxRule != null) {
        totalTax += taxRule.type == 'fixed'
            ? taxRule.rate * qty
            : lineNet * (taxRule.rate / 100.0);
      }
    }
    return totalTax;
  }

  double get _grandTotal =>
      (_subtotal - _discountAmount).clamp(0.0, double.infinity) + _taxTotal;

  void _addOrIncrementProduct(PurchaseProductOption product) {
    final existingIdx = _items.indexWhere((i) => i.productId == product.id);
    if (existingIdx >= 0) {
      final existing = _items[existingIdx];
      final currentQty = int.tryParse(existing.qtyCtrl.text.trim()) ?? 1;
      setState(() {
        existing.qtyCtrl.text = (currentQty + 1).toString();
      });
      return;
    }
    setState(() {
      _items.add(
        _DraftLineItem(
          productId: product.id,
          productName: product.name,
          baseUnit: product.baseUnit,
          containersCount: 1,
          baseQuantityPerContainer: product.defaultBaseQuantity,
          unitPrice: product.defaultPurchasePrice,
          taxId: product.taxId,
        ),
      );
    });
  }

  void _splitBatch(_DraftLineItem source) {
    setState(() {
      _items.add(
        _DraftLineItem(
          productId: source.productId,
          productName: source.productName,
          baseUnit: source.baseUnit,
          containersCount: 1,
          baseQuantityPerContainer:
              double.tryParse(source.contentCtrl.text.trim()) ?? 1,
          unitPrice: double.tryParse(source.priceCtrl.text.trim()) ?? 0,
          taxId: source.taxId,
        ),
      );
    });
  }

  Future<void> _pickSupplier() async {
    final l10n = context.l10n;
    final queryCtrl = TextEditingController();
    final selected = await showModalBottomSheet<SupplierItem>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final q = queryCtrl.text.trim().toLowerCase();
          final filtered = _suppliers.where((s) {
            if (q.isEmpty) return true;
            return s.name.toLowerCase().contains(q) ||
                (s.phone ?? '').toLowerCase().contains(q);
          }).toList();
          return SizedBox(
            height: MediaQuery.of(ctx).size.height * 0.7,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: queryCtrl,
                    decoration: InputDecoration(
                      hintText: l10n.searchSuppliersHint,
                      prefixIcon: const Icon(Icons.search),
                    ),
                    onChanged: (_) => setSheetState(() {}),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (_, idx) {
                      final s = filtered[idx];
                      return ListTile(
                        title: Text(s.name),
                        subtitle: s.phone != null ? Text(s.phone!) : null,
                        onTap: () => Navigator.pop(ctx, s),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
    if (selected != null && mounted) {
      setState(() => _supplierId = selected.id);
    }
  }

  Future<void> _pickProduct() async {
    final l10n = context.l10n;
    final queryCtrl = TextEditingController();
    final selected = await showModalBottomSheet<PurchaseProductOption>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final q = queryCtrl.text.trim().toLowerCase();
          final filtered = _products.where((p) {
            if (q.isEmpty) return true;
            return p.name.toLowerCase().contains(q) ||
                (p.sku ?? '').toLowerCase().contains(q);
          }).toList();
          return SizedBox(
            height: MediaQuery.of(ctx).size.height * 0.72,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: queryCtrl,
                    decoration: InputDecoration(
                      hintText: l10n.searchMedicationHint,
                      prefixIcon: const Icon(Icons.search),
                    ),
                    onChanged: (_) => setSheetState(() {}),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (_, idx) {
                      final p = filtered[idx];
                      return ListTile(
                        title: Text(p.name),
                        subtitle: Text(
                          '${p.defaultBaseQuantity} ${p.baseUnit} • ${p.defaultPurchasePrice.toStringAsFixed(2)}',
                        ),
                        onTap: () => Navigator.pop(ctx, p),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
    if (selected != null && mounted) {
      _addOrIncrementProduct(selected);
    }
  }

  Future<void> _pickDate(TextEditingController ctrl, {bool futureOnly = false}) async {
    final now = DateTime.now();
    final initial = DateTime.tryParse(ctrl.text) ??
        (futureOnly ? now.add(const Duration(days: 30)) : now);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: futureOnly ? now.add(const Duration(days: 1)) : DateTime(2020),
      lastDate: DateTime(2040),
    );
    if (picked != null && mounted) {
      setState(() {
        ctrl.text = picked.toIso8601String().split('T').first;
      });
    }
  }

  Future<void> _submit({required bool saveAndPost}) async {
    final l10n = context.l10n;
    if (!_formKey.currentState!.validate()) return;
    if (_supplierId == null) {
      AppSnackbar.showError(context, l10n.supplierRequiredError);
      return;
    }
    if (_items.isEmpty) {
      AppSnackbar.showError(context, l10n.invoiceItemsRequiredError);
      return;
    }
    if (saveAndPost) {
      for (final item in _items) {
        if (item.batchCtrl.text.trim().isEmpty ||
            item.expiryCtrl.text.trim().isEmpty) {
          AppSnackbar.showError(context, l10n.batchAndExpiryRequiredError);
          return;
        }
      }
    }

    final payload = <String, dynamic>{
      'supplier_id': _supplierId,
      'invoice_date': _invoiceDateCtrl.text.trim(),
      'due_date': _paymentMode == 'paid'
          ? null
          : (_dueDateCtrl.text.trim().isEmpty ? null : _dueDateCtrl.text.trim()),
      'discount_id': _discountId,
      'discount_type': _discountType,
      'discount_value':
          double.tryParse(_discountValueCtrl.text.trim()) ?? 0,
      'notes': _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
      'save_and_post': saveAndPost,
      'initial_payment_amount': !saveAndPost
          ? 0
          : (_paymentMode == 'paid'
              ? _grandTotal
              : (_paymentMode == 'partial'
                  ? (double.tryParse(_initialPaymentCtrl.text.trim()) ?? 0)
                  : 0)),
      'initial_payment_method': _initialPayMethod,
      'initial_payment_reference': _initialPayRefCtrl.text.trim().isEmpty
          ? null
          : _initialPayRefCtrl.text.trim(),
      'items': _items
          .map(
            (item) => {
              'product_id': item.productId,
              'containers_count': int.parse(item.qtyCtrl.text.trim()),
              'base_quantity_per_container':
                  double.parse(item.contentCtrl.text.trim()),
              'unit_price': double.parse(item.priceCtrl.text.trim()),
              'tax_id': item.taxId,
              'batch_number': item.batchCtrl.text.trim().isEmpty
                  ? null
                  : item.batchCtrl.text.trim(),
              'expiration_date': item.expiryCtrl.text.trim().isEmpty
                  ? null
                  : item.expiryCtrl.text.trim(),
            },
          )
          .toList(),
    };

    setState(() => _saving = true);
    try {
      if (_isEdit) {
        await _purchaseRepo.updateInvoice(widget.invoiceId!, payload);
      } else {
        await _purchaseRepo.createInvoice(payload);
      }
      if (!mounted) return;
      AppSnackbar.showSuccess(
        context,
        saveAndPost ? l10n.purchasePostedSuccess : l10n.purchaseSavedSuccess,
      );
      context.pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      AppSnackbar.showError(context, e);
    }
  }

  String _selectedSupplierName(BuildContext context) {
    for (final s in _suppliers) {
      if (s.id == _supplierId) return s.name;
    }
    return context.l10n.selectSupplierHint;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit ? l10n.editPurchaseTitle : l10n.newPurchaseTitle,
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  OutlinedButton.icon(
                    onPressed: _pickSupplier,
                    icon: const Icon(Icons.store_outlined),
                    label: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(_selectedSupplierName(context)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _invoiceDateCtrl,
                    readOnly: true,
                    onTap: () => _pickDate(_invoiceDateCtrl),
                    decoration: InputDecoration(
                      labelText: '${l10n.invoiceDateLabel} *',
                    ),
                    validator: (v) => (v == null || v.isEmpty)
                        ? l10n.requiredFieldError
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.invoiceItemsTitle,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton.icon(
                        onPressed: _pickProduct,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(0, 42),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        icon: const Icon(Icons.add_shopping_cart, size: 18),
                        label: Text(l10n.addMedicationAction),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (_items.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          l10n.noItemsAddedYet,
                          style: const TextStyle(color: AppColors.textMuted),
                        ),
                      ),
                    )
                  else
                    ..._items.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final item = entry.value;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.productName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () => _splitBatch(item),
                                    child: Text(l10n.splitBatchAction),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: AppColors.badgeCriticalRoseText,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        final removed = _items.removeAt(idx);
                                        removed.dispose();
                                      });
                                    },
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: item.qtyCtrl,
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [
                                        PositiveIntInputFormatter(),
                                      ],
                                      decoration: InputDecoration(
                                        labelText: l10n.qtyContainersLabel,
                                      ),
                                      onChanged: (_) => setState(() {}),
                                      validator: (v) {
                                        final p = int.tryParse(v ?? '');
                                        return (p == null || p < 1)
                                            ? l10n.invalidNumberError
                                            : null;
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextFormField(
                                      controller: item.contentCtrl,
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                      inputFormatters: [
                                        PositiveDecimalInputFormatter(
                                          decimalRange: 4,
                                        ),
                                      ],
                                      decoration: InputDecoration(
                                        labelText:
                                            '${l10n.contentPerContainerLabel} (${item.baseUnit})',
                                      ),
                                      validator: (v) {
                                        final p = double.tryParse(v ?? '');
                                        return (p == null || p <= 0)
                                            ? l10n.invalidNumberError
                                            : null;
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextFormField(
                                      controller: item.priceCtrl,
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                      inputFormatters: [
                                        PositiveDecimalInputFormatter(
                                          decimalRange: 2,
                                        ),
                                      ],
                                      decoration: InputDecoration(
                                        labelText: l10n.unitPriceLabel,
                                      ),
                                      onChanged: (_) => setState(() {}),
                                      validator: (v) {
                                        final p = double.tryParse(v ?? '');
                                        return (p == null || p < 0)
                                            ? l10n.invalidNumberError
                                            : null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: item.batchCtrl,
                                      decoration: InputDecoration(
                                        labelText: l10n.batchNumberLabel,
                                        suffixIcon: TextButton(
                                          onPressed: () {
                                            final now = DateTime.now();
                                            setState(() {
                                              item.batchCtrl.text =
                                                  'B-${now.year}${now.month.toString().padLeft(2, '0')}-${idx + 1}';
                                            });
                                          },
                                          child: Text(l10n.autoBatchAction),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextFormField(
                                      controller: item.expiryCtrl,
                                      readOnly: true,
                                      onTap: () => _pickDate(
                                        item.expiryCtrl,
                                        futureOnly: true,
                                      ),
                                      decoration: InputDecoration(
                                        labelText: l10n.expiryDateLabel,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              DropdownButtonFormField<String?>(
                                initialValue: item.taxId,
                                decoration:
                                    InputDecoration(labelText: l10n.taxLabel),
                                items: [
                                  DropdownMenuItem<String?>(
                                    value: null,
                                    child: Text(l10n.noTaxOption),
                                  ),
                                  ..._taxes.map(
                                    (t) => DropdownMenuItem<String?>(
                                      value: t.id,
                                      child: Text(
                                        t.type == 'fixed'
                                            ? '${t.name} (${t.rate.toStringAsFixed(2)})'
                                            : '${t.name} (${t.rate.toStringAsFixed(0)}%)',
                                      ),
                                    ),
                                  ),
                                ],
                                onChanged: (v) =>
                                    setState(() => item.taxId = v),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String?>(
                    initialValue: _discountId,
                    decoration:
                        InputDecoration(labelText: l10n.savedDiscountRuleLabel),
                    items: [
                      DropdownMenuItem<String?>(
                        value: null,
                        child: Text(l10n.manualDiscountOption),
                      ),
                      ..._discounts.map(
                        (d) => DropdownMenuItem<String?>(
                          value: d.id,
                          child: Text(d.name),
                        ),
                      ),
                    ],
                    onChanged: (v) {
                      setState(() {
                        _discountId = v;
                        if (v != null) {
                          final found =
                              _discounts.firstWhere((d) => d.id == v);
                          _discountType = found.type;
                          _discountValueCtrl.text =
                              found.value.toStringAsFixed(2);
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String?>(
                          initialValue: _discountType,
                          decoration: InputDecoration(
                            labelText: l10n.discountTypeLabel,
                          ),
                          items: [
                            DropdownMenuItem<String?>(
                              value: null,
                              child: Text(l10n.noDiscountOption),
                            ),
                            DropdownMenuItem<String?>(
                              value: 'percentage',
                              child: Text(l10n.discountPercentage),
                            ),
                            DropdownMenuItem<String?>(
                              value: 'fixed',
                              child: Text(l10n.discountFixed),
                            ),
                          ],
                          onChanged: (v) => setState(() {
                            _discountId = null;
                            _discountType = v;
                          }),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: _discountValueCtrl,
                          enabled: _discountType != null,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            PositiveDecimalInputFormatter(decimalRange: 2),
                          ],
                          decoration: InputDecoration(
                            labelText: l10n.discountValue,
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: _paymentMode,
                    decoration: InputDecoration(labelText: l10n.paymentStatusLabel),
                    items: [
                      DropdownMenuItem(
                        value: 'unpaid',
                        child: Text(l10n.deferredUnpaidLabel),
                      ),
                      DropdownMenuItem(
                        value: 'partial',
                        child: Text(l10n.paymentStatusPartial),
                      ),
                      DropdownMenuItem(
                        value: 'paid',
                        child: Text(l10n.paymentStatusPaid),
                      ),
                    ],
                    onChanged: (v) =>
                        setState(() => _paymentMode = v ?? 'unpaid'),
                  ),
                  if (_paymentMode == 'partial') ...[
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _initialPaymentCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        PositiveDecimalInputFormatter(decimalRange: 2),
                      ],
                      decoration: InputDecoration(
                        labelText: l10n.initialPaymentLabel,
                      ),
                    ),
                  ],
                  if (_paymentMode == 'partial' || _paymentMode == 'paid') ...[
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      initialValue: _initialPayMethod,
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
                      onChanged: (v) =>
                          setState(() => _initialPayMethod = v ?? 'cash'),
                    ),
                  ],
                  if (_paymentMode == 'unpaid' || _paymentMode == 'partial') ...[
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _dueDateCtrl,
                      readOnly: true,
                      onTap: () => _pickDate(_dueDateCtrl),
                      decoration: InputDecoration(
                        labelText: l10n.paymentDueDateLabel,
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        children: [
                          _TotalRow(
                            l10n.subtotalLabel,
                            _subtotal.toStringAsFixed(2),
                          ),
                          _TotalRow(
                            l10n.discountLabel,
                            '-${_discountAmount.toStringAsFixed(2)}',
                          ),
                          _TotalRow(
                            l10n.taxLabel,
                            _taxTotal.toStringAsFixed(2),
                          ),
                          const Divider(),
                          _TotalRow(
                            l10n.totalAmountLabel,
                            _grandTotal.toStringAsFixed(2),
                            bold: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed:
                              _saving ? null : () => _submit(saveAndPost: false),
                          child: Text(l10n.saveAsDraftAction),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed:
                              _saving ? null : () => _submit(saveAndPost: true),
                          child: Text(l10n.saveAndPostAction),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;

  const _TotalRow(this.label, this.value, {this.bold = false});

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
