import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/utils/positive_number_formatter.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../data/billing_foundations_repository.dart';
import '../../data/purchase_invoices_repository.dart';

class ProductEditScreen extends StatefulWidget {
  final String productId;
  final IPurchaseInvoicesRepository? purchaseRepository;
  final IBillingFoundationsRepository? billingRepository;

  const ProductEditScreen({
    super.key,
    required this.productId,
    this.purchaseRepository,
    this.billingRepository,
  });

  @override
  State<ProductEditScreen> createState() => _ProductEditScreenState();
}

class _ProductEditScreenState extends State<ProductEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _skuCtrl = TextEditingController();
  final _pkgFactorCtrl = TextEditingController();
  final _pkgDescCtrl = TextEditingController();
  final _reorderCtrl = TextEditingController();
  final _buyPriceCtrl = TextEditingController();
  final _sellPriceCtrl = TextEditingController();

  String _baseUnit = 'ml';
  String? _taxId;
  List<TaxItem> _taxes = const [];
  bool _loading = true;
  bool _saving = false;

  IPurchaseInvoicesRepository get _purchaseRepo =>
      widget.purchaseRepository ?? context.read<IPurchaseInvoicesRepository>();

  IBillingFoundationsRepository get _billingRepo =>
      widget.billingRepository ?? context.read<IBillingFoundationsRepository>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _skuCtrl.dispose();
    _pkgFactorCtrl.dispose();
    _pkgDescCtrl.dispose();
    _reorderCtrl.dispose();
    _buyPriceCtrl.dispose();
    _sellPriceCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final results = await Future.wait([
        _purchaseRepo.getProduct(widget.productId),
        _billingRepo.fetchTaxes(activeOnly: true),
      ]);
      final p = results[0] as PurchaseProductOption;
      final taxes = results[1] as List<TaxItem>;
      if (!mounted) return;
      _nameCtrl.text = p.name;
      _skuCtrl.text = p.sku ?? '';
      _baseUnit = p.baseUnit;
      _pkgFactorCtrl.text = p.defaultBaseQuantity.toString();
      _pkgDescCtrl.text = p.packageDescription ?? '';
      _reorderCtrl.text = p.reorderThreshold.toString();
      _buyPriceCtrl.text = p.defaultPurchasePrice.toStringAsFixed(2);
      _sellPriceCtrl.text = p.sellingPrice.toStringAsFixed(2);
      _taxId = taxes.any((t) => t.id == p.taxId) ? p.taxId : null;
      setState(() {
        _taxes = taxes;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      AppSnackbar.showError(context, e);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = context.l10n;
    setState(() => _saving = true);
    try {
      await _purchaseRepo.updateProduct(widget.productId, {
        'name': _nameCtrl.text.trim(),
        'sku': _skuCtrl.text.trim(),
        'base_unit': _baseUnit,
        'packaging_factor':
            double.tryParse(_pkgFactorCtrl.text.trim()) ?? 1.0,
        'package_description': _pkgDescCtrl.text.trim().isEmpty
            ? null
            : _pkgDescCtrl.text.trim(),
        'reorder_threshold':
            double.tryParse(_reorderCtrl.text.trim()) ?? 0.0,
        'tax_id': _taxId,
        'default_purchase_price': _buyPriceCtrl.text.trim().isEmpty
            ? null
            : double.tryParse(_buyPriceCtrl.text.trim()),
        'selling_price': _sellPriceCtrl.text.trim().isEmpty
            ? null
            : double.tryParse(_sellPriceCtrl.text.trim()),
      });
      if (!mounted) return;
      AppSnackbar.showSuccess(context, l10n.productUpdatedSuccess);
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
      appBar: AppBar(title: Text(l10n.editProductTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextFormField(
                    controller: _nameCtrl,
                    decoration:
                        InputDecoration(labelText: '${l10n.productNameLabel} *'),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? l10n.requiredFieldError
                        : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _skuCtrl,
                    decoration: InputDecoration(labelText: '${l10n.skuLabel} *'),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? l10n.requiredFieldError
                        : null,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: _baseUnit,
                          decoration:
                              InputDecoration(labelText: l10n.baseUnitLabel),
                          items: const [
                            DropdownMenuItem(value: 'ml', child: Text('ml')),
                            DropdownMenuItem(value: 'mg', child: Text('mg')),
                            DropdownMenuItem(
                              value: 'tablet',
                              child: Text('tablet'),
                            ),
                            DropdownMenuItem(value: 'drop', child: Text('drop')),
                            DropdownMenuItem(
                              value: 'piece',
                              child: Text('piece'),
                            ),
                            DropdownMenuItem(value: 'gram', child: Text('gram')),
                          ],
                          onChanged: (v) =>
                              setState(() => _baseUnit = v ?? 'ml'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: _pkgFactorCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            PositiveDecimalInputFormatter(decimalRange: 4),
                          ],
                          decoration: InputDecoration(
                            labelText: l10n.contentPerContainerLabel,
                          ),
                          validator: (v) {
                            final p = double.tryParse(v ?? '');
                            return (p == null || p <= 0)
                                ? l10n.invalidNumberError
                                : null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _pkgDescCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.packageDescriptionLabel,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _reorderCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      PositiveDecimalInputFormatter(decimalRange: 4),
                    ],
                    decoration:
                        InputDecoration(labelText: l10n.reorderPointLabel),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String?>(
                    initialValue: _taxId,
                    decoration:
                        InputDecoration(labelText: l10n.defaultTaxLabel),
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
                    onChanged: (v) => setState(() => _taxId = v),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _buyPriceCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            PositiveDecimalInputFormatter(decimalRange: 2),
                          ],
                          decoration: InputDecoration(
                            labelText: l10n.defaultPurchasePriceLabel,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: _sellPriceCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            PositiveDecimalInputFormatter(decimalRange: 2),
                          ],
                          decoration: InputDecoration(
                            labelText: l10n.sellingPriceLabel,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: _saving ? null : _submit,
                    child: Text(l10n.saveAction),
                  ),
                ],
              ),
            ),
    );
  }
}
