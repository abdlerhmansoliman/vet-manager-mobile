import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/utils/positive_number_formatter.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../sync/sync_manager.dart';
import '../../data/billing_foundations_repository.dart';
import '../../data/purchase_invoices_repository.dart';
import '../../data/sales_invoices_repository.dart';

class _DraftSaleLine {
  String itemType;
  String? billableType;
  String? billableId;
  List<String> billableIds;
  String? productId;
  String? clinicServiceId;
  String description;
  double quantity;
  String? unitLabel;
  double unitPrice;
  String? taxId;

  _DraftSaleLine({
    required this.itemType,
    this.billableType,
    this.billableId,
    this.billableIds = const [],
    this.productId,
    this.clinicServiceId,
    required this.description,
    required this.quantity,
    this.unitLabel,
    required this.unitPrice,
    this.taxId,
  });
}

class SalesFormScreen extends StatefulWidget {
  final String? invoiceId;
  final String? initialCaseId;
  final String? initialSaleType;
  final ISalesInvoicesRepository? salesRepository;
  final IBillingFoundationsRepository? foundationsRepository;
  final IPurchaseInvoicesRepository? purchasesRepository;

  const SalesFormScreen({
    super.key,
    this.invoiceId,
    this.initialCaseId,
    this.initialSaleType,
    this.salesRepository,
    this.foundationsRepository,
    this.purchasesRepository,
  });

  @override
  State<SalesFormScreen> createState() => _SalesFormScreenState();
}

class _SalesFormScreenState extends State<SalesFormScreen> {
  bool _loading = true;
  bool _submitting = false;
  List<SalesClientOption> _clients = const [];
  List<SalesServiceOption> _services = const [];
  List<PurchaseProductOption> _products = const [];
  List<TaxItem> _taxes = const [];
  List<DiscountItem> _discounts = const [];

  String _saleType = 'clinical';
  bool _isWalkIn = false;
  String? _selectedClientId;
  String? _selectedPatientId;
  String? _selectedCaseId;
  final _customerNameCtrl = TextEditingController();
  final _customerPhoneCtrl = TextEditingController();
  DateTime _invoiceDate = DateTime.now();
  DateTime? _dueDate;
  String? _discountId;
  String? _discountType;
  final _discountValueCtrl = TextEditingController(text: '0');
  final _notesCtrl = TextEditingController();
  String _paymentMode = 'paid';
  final _initialPayCtrl = TextEditingController();
  final String _paymentMethod = 'cash';
  final List<_DraftSaleLine> _lines = [];

  bool get _isPharmacy => _saleType == 'pharmacy';

  ISalesInvoicesRepository get _salesRepo =>
      widget.salesRepository ?? context.read<ISalesInvoicesRepository>();
  IBillingFoundationsRepository get _foundationsRepo =>
      widget.foundationsRepository ?? context.read<IBillingFoundationsRepository>();
  IPurchaseInvoicesRepository get _purchasesRepo =>
      widget.purchasesRepository ?? context.read<IPurchaseInvoicesRepository>();

  @override
  void initState() {
    super.initState();
    _selectedCaseId = widget.initialCaseId;
    if (widget.initialSaleType == 'pharmacy') {
      _saleType = 'pharmacy';
      _isWalkIn = true;
    }
    unawaited(_bootstrap());
  }

  @override
  void dispose() {
    _customerNameCtrl.dispose();
    _customerPhoneCtrl.dispose();
    _discountValueCtrl.dispose();
    _notesCtrl.dispose();
    _initialPayCtrl.dispose();
    super.dispose();
  }

  Future<void> _bootstrap() async {
    setState(() => _loading = true);
    try {
      // Flush pending offline clinical mutations before fetching unbilled doses
      if (widget.initialCaseId != null && widget.initialCaseId!.isNotEmpty) {
        try {
          await context.read<SyncManager>().syncNow();
        } catch (_) {}
      }

      final results = await Future.wait<dynamic>([
        _salesRepo.listClients(),
        _salesRepo.listServices(),
        _purchasesRepo.listProducts(),
        _foundationsRepo.fetchTaxes(activeOnly: true),
        _foundationsRepo.fetchDiscounts(activeOnly: true),
      ]);

      _clients = results[0] as List<SalesClientOption>;
      _services = results[1] as List<SalesServiceOption>;
      _products = results[2] as List<PurchaseProductOption>;
      _taxes = (results[3] as List<TaxItem>)
          .where((t) => t.isActive && (t.scope == 'sales' || t.scope == 'both'))
          .toList();
      _discounts = (results[4] as List<DiscountItem>)
          .where((d) => d.isActive && (d.scope == 'sales' || d.scope == 'both'))
          .toList();

      if (widget.invoiceId != null) {
        final inv = await _salesRepo.getInvoice(widget.invoiceId!);
        _saleType = inv.saleType;
        _selectedClientId = (inv.clientId != null && inv.clientId!.isNotEmpty) ? inv.clientId : null;
        _isWalkIn = _isPharmacy && _selectedClientId == null;
        _customerNameCtrl.text = inv.customerName ?? '';
        _customerPhoneCtrl.text = inv.customerPhone ?? '';
        _selectedPatientId = inv.patientId;
        _selectedCaseId = inv.caseId;
        _invoiceDate = DateTime.tryParse(inv.invoiceDate) ?? DateTime.now();
        _dueDate = inv.dueDate != null ? DateTime.tryParse(inv.dueDate!) : null;
        _discountId = inv.discountId;
        _discountType = inv.discountType;
        _discountValueCtrl.text = inv.discountValue.toStringAsFixed(2);
        _notesCtrl.text = inv.notes ?? '';
        for (final it in inv.items) {
          _lines.add(_DraftSaleLine(
            itemType: it.itemType,
            billableType: it.billableType,
            billableId: it.billableId,
            billableIds: it.billableIds,
            productId: it.productId,
            clinicServiceId: it.clinicServiceId,
            description: it.description,
            quantity: it.quantity,
            unitLabel: it.unitLabel,
            unitPrice: it.unitPrice,
            taxId: it.taxId,
          ));
        }
      } else if (_selectedCaseId != null && _selectedCaseId!.isNotEmpty) {
        final unbilled = await _salesRepo.getUnbilledCaseItems(_selectedCaseId!);
        _selectedClientId = unbilled.clientId;
        _selectedPatientId = unbilled.patientId;
        for (final it in unbilled.items) {
          _lines.add(_DraftSaleLine(
            itemType: it.itemType,
            billableType: it.billableType,
            billableId: it.billableId,
            billableIds: it.billableIds,
            productId: it.productId,
            clinicServiceId: it.clinicServiceId,
            description: it.description,
            quantity: it.quantity,
            unitLabel: it.unitLabel,
            unitPrice: it.unitPrice,
            taxId: it.taxId,
          ));
        }
      }
    } catch (e) {
      if (mounted) AppSnackbar.showError(context, e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  double get _subtotal =>
      _lines.fold(0.0, (sum, l) => sum + (l.quantity * l.unitPrice));

  double get _discountAmount {
    final val = double.tryParse(_discountValueCtrl.text) ?? 0.0;
    double d = 0.0;
    if (_discountType == 'percentage') {
      d = (_subtotal * val) / 100.0;
    } else if (_discountType == 'fixed') {
      d = val;
    }
    return d > _subtotal ? _subtotal : d;
  }

  double get _taxAmount {
    final sub = _subtotal;
    final disc = _discountAmount;
    double totalTax = 0.0;
    for (final l in _lines) {
      final lineSub = l.quantity * l.unitPrice;
      final share = sub > 0 ? disc * (lineSub / sub) : 0.0;
      final net = (lineSub - share).clamp(0.0, double.infinity);
      final tax = _taxes.where((t) => t.id == l.taxId).firstOrNull;
      if (tax != null) {
        totalTax += tax.type == 'fixed' ? tax.rate * l.quantity : (net * tax.rate) / 100.0;
      }
    }
    return totalTax;
  }

  double get _grandTotal => (_subtotal - _discountAmount + _taxAmount).clamp(0.0, double.infinity);

  Future<void> _submit({required bool saveAndPost}) async {
    final l10n = context.l10n;
    final hasClient = _selectedClientId != null && _selectedClientId!.isNotEmpty;
    if ((!_isPharmacy && !hasClient) || (_isPharmacy && !_isWalkIn && !hasClient) || _lines.isEmpty) {
      AppSnackbar.showError(context, l10n.salesFormValidationError);
      return;
    }

    setState(() => _submitting = true);
    try {
      final payload = <String, dynamic>{
        'sale_type': _saleType,
        'client_id': _isWalkIn ? null : _selectedClientId,
        if (_isWalkIn && _customerNameCtrl.text.trim().isNotEmpty)
          'customer_name': _customerNameCtrl.text.trim(),
        if (_isWalkIn && _customerPhoneCtrl.text.trim().isNotEmpty)
          'customer_phone': _customerPhoneCtrl.text.trim(),
        if (!_isPharmacy && _selectedPatientId != null) 'patient_id': _selectedPatientId,
        if (!_isPharmacy && _selectedCaseId != null) 'case_id': _selectedCaseId,
        'invoice_date': _invoiceDate.toIso8601String().substring(0, 10),
        if (_dueDate != null) 'due_date': _dueDate!.toIso8601String().substring(0, 10),
        if (_discountId != null) 'discount_id': _discountId,
        if (_discountType != null) 'discount_type': _discountType,
        'discount_value': double.tryParse(_discountValueCtrl.text) ?? 0.0,
        'notes': _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
        'save_and_post': saveAndPost,
        'payment_mode': _isWalkIn ? 'paid' : _paymentMode,
        if (!_isWalkIn && _paymentMode == 'partial')
          'initial_payment_amount': double.tryParse(_initialPayCtrl.text) ?? 0.0,
        if ((_isWalkIn || _paymentMode != 'unpaid')) 'initial_payment_method': _paymentMethod,
        'items': _lines
            .map((l) => {
                  'item_type': l.itemType,
                  if (l.billableType != null) 'billable_type': l.billableType,
                  if (l.billableId != null) 'billable_id': l.billableId,
                  if (l.billableIds.isNotEmpty) 'billable_ids': l.billableIds,
                  if (l.productId != null) 'product_id': l.productId,
                  if (l.clinicServiceId != null) 'clinic_service_id': l.clinicServiceId,
                  'description': l.description,
                  'quantity': l.quantity,
                  if (l.unitLabel != null) 'unit_label': l.unitLabel,
                  'unit_price': l.unitPrice,
                  if (l.taxId != null && l.taxId!.isNotEmpty) 'tax_id': l.taxId,
                })
            .toList(),
      };

      if (widget.invoiceId != null) {
        await _salesRepo.updateInvoice(widget.invoiceId!, payload);
      } else {
        await _salesRepo.createInvoice(payload);
      }
      if (!mounted) return;
      AppSnackbar.showSuccess(
        context,
        saveAndPost ? l10n.salesInvoicePostedSuccess : l10n.salesInvoiceSavedSuccess,
      );
      context.pop(true);
    } catch (e) {
      if (mounted) AppSnackbar.showError(context, e.toString());
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        title: Text(
          widget.invoiceId != null
              ? l10n.editSalesInvoice
              : (_isPharmacy ? l10n.pharmacySaleAction : l10n.newSalesInvoice),
        ),
        backgroundColor: AppColors.backgroundCream,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_isPharmacy) ...[
                  SegmentedButton<bool>(
                    segments: [
                      ButtonSegment(value: true, label: Text(l10n.walkInCustomerLabel)),
                      ButtonSegment(value: false, label: Text(l10n.registeredClientLabel)),
                    ],
                    selected: {_isWalkIn},
                    onSelectionChanged: (sel) {
                      setState(() {
                        _isWalkIn = sel.first;
                        if (_isWalkIn) {
                          _selectedClientId = null;
                          _paymentMode = 'paid';
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                ],
                if (_isWalkIn) ...[
                  TextFormField(
                    controller: _customerNameCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.customerNameOptionalLabel,
                      hintText: l10n.walkInCustomerLabel,
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _customerPhoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: l10n.customerPhoneOptionalLabel,
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ] else
                  DropdownButtonFormField<String>(
                    initialValue: _selectedClientId,
                    decoration: InputDecoration(
                      labelText: '${l10n.clientLabel} *',
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    items: _clients
                        .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedClientId = v),
                  ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (!_isPharmacy) ...[
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _pickService,
                          icon: const Icon(Icons.medical_services_outlined),
                          label: Text(l10n.addServiceAction),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _pickProduct,
                        icon: const Icon(Icons.medication_outlined),
                        label: Text(l10n.addPharmacyBoxAction),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ..._lines.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final line = entry.value;
                  return Card(
                    color: Colors.white,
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
                                  line.description,
                                  style: const TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.red),
                                onPressed: () => setState(() => _lines.removeAt(idx)),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  initialValue: line.quantity.toString(),
                                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                  inputFormatters: [
                                    line.itemType == 'pharmacy_product'
                                        ? PositiveIntInputFormatter()
                                        : PositiveDecimalInputFormatter(),
                                  ],
                                  decoration: InputDecoration(labelText: l10n.quantityLabel),
                                  onChanged: (v) => setState(() => line.quantity = double.tryParse(v) ?? 1),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextFormField(
                                  initialValue: line.unitPrice.toStringAsFixed(2),
                                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                  inputFormatters: [PositiveDecimalInputFormatter()],
                                  decoration: InputDecoration(labelText: l10n.unitPriceLabel),
                                  onChanged: (v) => setState(() => line.unitPrice = double.tryParse(v) ?? 0),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String?>(
                            initialValue: line.taxId,
                            decoration: InputDecoration(labelText: l10n.taxLabel),
                            items: [
                              DropdownMenuItem<String?>(value: null, child: Text(l10n.noTaxLabel)),
                              ..._taxes.map(
                                (t) => DropdownMenuItem<String?>(
                                  value: t.id,
                                  child: Text('${t.name} (${t.rate}%)'),
                                ),
                              ),
                            ],
                            onChanged: (v) => setState(() => line.taxId = v),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 12),
                DropdownButtonFormField<String?>(
                  initialValue: _discountId,
                  decoration: InputDecoration(
                    labelText: l10n.discountLabel,
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  items: [
                    DropdownMenuItem<String?>(value: null, child: Text(l10n.noneLabel)),
                    ..._discounts.map(
                      (d) => DropdownMenuItem<String?>(value: d.id, child: Text(d.name)),
                    ),
                  ],
                  onChanged: (v) {
                    setState(() {
                      _discountId = v;
                      final d = _discounts.where((x) => x.id == v).firstOrNull;
                      _discountType = d?.type;
                      _discountValueCtrl.text = (d?.value ?? 0).toStringAsFixed(2);
                    });
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _isWalkIn ? 'paid' : _paymentMode,
                  decoration: InputDecoration(
                    labelText: l10n.paymentStatusLabel,
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  items: [
                    DropdownMenuItem(value: 'paid', child: Text(l10n.paidInFullLabel)),
                    if (!_isWalkIn) ...[
                      DropdownMenuItem(value: 'partial', child: Text(l10n.partialPaymentLabel)),
                      DropdownMenuItem(value: 'unpaid', child: Text(l10n.deferredUnpaidLabel)),
                    ],
                  ],
                  onChanged: _isWalkIn ? null : (v) => setState(() => _paymentMode = v ?? 'paid'),
                ),
                if (_paymentMode == 'partial') ...[
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _initialPayCtrl,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [PositiveDecimalInputFormatter()],
                    decoration: InputDecoration(
                      labelText: l10n.initialPaymentLabel,
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Card(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        _SummaryRow(label: l10n.subtotalLabel, value: _subtotal.toStringAsFixed(2)),
                        _SummaryRow(label: l10n.discountLabel, value: '-${_discountAmount.toStringAsFixed(2)}'),
                        _SummaryRow(label: l10n.taxLabel, value: '+${_taxAmount.toStringAsFixed(2)}'),
                        const Divider(),
                        _SummaryRow(
                          label: l10n.grandTotalLabel,
                          value: _grandTotal.toStringAsFixed(2),
                          bold: true,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _submitting ? null : () => _submit(saveAndPost: false),
                        child: Text(l10n.saveDraftAction),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(backgroundColor: AppColors.primaryEmerald),
                        onPressed: _submitting ? null : () => _submit(saveAndPost: true),
                        child: Text(l10n.saveAndPostAction),
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }

  Future<void> _pickService() async {
    final chosen = await showModalBottomSheet<SalesServiceOption>(
      context: context,
      builder: (ctx) => ListView(
        children: _services
            .map(
              (s) => ListTile(
                title: Text(s.name),
                trailing: Text(s.defaultPrice.toStringAsFixed(2)),
                onTap: () => Navigator.pop(ctx, s),
              ),
            )
            .toList(),
      ),
    );
    if (chosen == null) return;
    setState(() {
      _lines.add(_DraftSaleLine(
        itemType: 'service',
        clinicServiceId: chosen.id,
        description: chosen.name,
        quantity: 1,
        unitLabel: 'service',
        unitPrice: chosen.defaultPrice,
        taxId: chosen.taxId,
      ));
    });
  }

  Future<void> _pickProduct() async {
    final chosen = await showModalBottomSheet<PurchaseProductOption>(
      context: context,
      builder: (ctx) => ListView(
        children: _products
            .map(
              (p) => ListTile(
                title: Text(p.name),
                subtitle: Text(p.sku ?? ''),
                trailing: Text(p.sellingPrice.toStringAsFixed(2)),
                onTap: () => Navigator.pop(ctx, p),
              ),
            )
            .toList(),
      ),
    );
    if (chosen == null) return;
    setState(() {
      final existing = _lines.where((l) => l.itemType == 'pharmacy_product' && l.productId == chosen.id).firstOrNull;
      if (existing != null) {
        existing.quantity += 1;
      } else {
        _lines.add(_DraftSaleLine(
          itemType: 'pharmacy_product',
          productId: chosen.id,
          description: chosen.name,
          quantity: 1,
          unitLabel: 'box',
          unitPrice: chosen.sellingPrice,
          taxId: chosen.taxId,
        ));
      }
    });
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;

  const _SummaryRow({required this.label, required this.value, this.bold = false});

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(fontWeight: bold ? FontWeight.w800 : FontWeight.w500);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }
}
