import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/clinical_error_formatter.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/utils/positive_number_formatter.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../sync/sync_manager.dart';
import '../../../auth/presentation/extensions/auth_context_extensions.dart';
import '../../../settings/data/clinic_settings_repository.dart';
import '../../data/billing_foundations_repository.dart';
import '../../data/clinic_services_repository.dart';

String _formatTaxLabel({
  required String name,
  required String? type,
  required double rate,
  required String currency,
}) {
  if (type == 'fixed') {
    return '$name (${rate.toStringAsFixed(2)} $currency)';
  }
  return '$name (${rate.toStringAsFixed(2)}%)';
}

class ClinicServicesScreen extends StatefulWidget {
  final IClinicServicesRepository? repository;
  final IBillingFoundationsRepository? billingFoundationsRepository;
  final SyncManager? syncManager;
  final bool? canManageServices;
  final String? currency;

  const ClinicServicesScreen({
    super.key,
    this.repository,
    this.billingFoundationsRepository,
    this.syncManager,
    this.canManageServices,
    this.currency,
  });

  @override
  State<ClinicServicesScreen> createState() => _ClinicServicesScreenState();
}

class _ClinicServicesScreenState extends State<ClinicServicesScreen> {
  final _searchCtrl = TextEditingController();
  List<ClinicServiceItem> _services = const [];
  List<TaxItem> _taxes = const [];
  bool _isLoading = true;
  String? _error;
  ClinicServiceCategory? _categoryFilter;
  String _searchQuery = '';
  late String _currency;

  @override
  void initState() {
    super.initState();
    _currency = widget.currency ?? 'USD';
    _resolveCurrency();
    _loadData();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _resolveCurrency() async {
    if (widget.currency != null) return;
    try {
      final settingsRepo =
          RepositoryProvider.of<IClinicSettingsRepository>(context);
      final settings = await settingsRepo.getSettings();
      if (mounted && settings.currency.isNotEmpty) {
        setState(() => _currency = settings.currency);
      }
    } catch (_) {}
  }

  IClinicServicesRepository get _repo =>
      widget.repository ??
      RepositoryProvider.of<IClinicServicesRepository>(context);

  IBillingFoundationsRepository? _resolveBillingFoundationsRepo() {
    if (widget.billingFoundationsRepository != null) {
      return widget.billingFoundationsRepository;
    }
    try {
      return RepositoryProvider.of<IBillingFoundationsRepository>(context);
    } catch (_) {
      return null;
    }
  }

  bool _canManage(BuildContext context) {
    if (widget.canManageServices != null) {
      return widget.canManageServices!;
    }
    return context.canManageStaff();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final services = await _repo.fetchServices(activeOnly: false);
      List<TaxItem> salesTaxes = const [];
      final billingRepo = _resolveBillingFoundationsRepo();
      if (billingRepo != null) {
        try {
          final allActiveTaxes = await billingRepo.fetchTaxes(activeOnly: true);
          salesTaxes = allActiveTaxes
              .where((t) => t.scope == 'sales' || t.scope == 'both')
              .toList();
        } catch (_) {}
      }
      if (!mounted) return;
      setState(() {
        _services = services;
        _taxes = salesTaxes;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = ClinicalErrorFormatter.format(e);
        _isLoading = false;
      });
    }
  }

  String _categoryLabel(
    BuildContext context,
    ClinicServiceCategory category,
  ) {
    final l10n = context.l10n;
    switch (category) {
      case ClinicServiceCategory.woundCare:
        return l10n.careCategoryWoundCare;
      case ClinicServiceCategory.clinicalCheck:
        return l10n.careCategoryClinicalCheck;
      case ClinicServiceCategory.followUp:
        return l10n.careCategoryFollowUp;
      case ClinicServiceCategory.surgery:
        return l10n.careCategorySurgery;
      case ClinicServiceCategory.sutureRemoval:
        return l10n.careCategorySutureRemoval;
      case ClinicServiceCategory.labSample:
        return l10n.careCategoryLabSample;
      case ClinicServiceCategory.imaging:
        return l10n.careCategoryImaging;
      case ClinicServiceCategory.vaccination:
        return l10n.careCategoryVaccination;
      case ClinicServiceCategory.other:
        return l10n.careCategoryOther;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canManage = _canManage(context);

    final filters = <MapEntry<ClinicServiceCategory?, String>>[
      MapEntry(null, l10n.allCategoriesFilter),
      ...ClinicServiceCategory.values
          .map((cat) => MapEntry(cat, _categoryLabel(context, cat))),
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        title: Text(l10n.clinicServicesTitle),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textCharcoal,
        elevation: 0.5,
      ),
      floatingActionButton: canManage
          ? FloatingActionButton.extended(
              key: const Key('add_clinic_service_fab'),
              onPressed: () => _openFormSheet(context),
              backgroundColor: AppColors.primaryEmerald,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addClinicService),
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              key: const Key('clinic_services_search_field'),
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: l10n.searchServicesHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => _searchQuery = '');
                        },
                      ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.borderWarm),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.borderWarm),
                ),
              ),
              onChanged: (value) => setState(() => _searchQuery = value.trim()),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: filters.map((entry) {
                final selected = _categoryFilter == entry.key;
                return Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ChoiceChip(
                    label: Text(entry.value),
                    selected: selected,
                    onSelected: (_) =>
                        setState(() => _categoryFilter = entry.key),
                    selectedColor:
                        AppColors.primaryEmerald.withValues(alpha: 0.16),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: _buildBody(context, canManage),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, bool canManage) {
    final l10n = context.l10n;
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.badgeCriticalRoseText),
              ),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: _loadData, child: Text(l10n.retry)),
            ],
          ),
        ),
      );
    }

    final query = _searchQuery.toLowerCase();
    final filtered = _services.where((s) {
      if (_categoryFilter != null && s.category != _categoryFilter) {
        return false;
      }
      if (query.isNotEmpty) {
        final matchesName = s.name.toLowerCase().contains(query);
        final matchesCode = (s.code ?? '').toLowerCase().contains(query);
        if (!matchesName && !matchesCode) return false;
      }
      return true;
    }).toList();

    if (filtered.isEmpty) {
      return RefreshIndicator(
        onRefresh: _loadData,
        child: ListView(
          children: [
            const SizedBox(height: 100),
            Center(
              child: Text(
                l10n.noClinicServicesFound,
                style: const TextStyle(color: AppColors.textMuted),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        itemCount: filtered.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final service = filtered[index];
          return Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: Color(0xFFE7E5E4)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                service.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            if (service.code != null) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.backgroundCream,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: AppColors.borderWarm,
                                  ),
                                ),
                                child: Text(
                                  service.code!,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              _categoryLabel(context, service.category),
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textMuted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: service.defaultPrice > 0
                                    ? AppColors.badgeStableMint
                                    : const Color(0xFFF5F5F4),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                service.defaultPrice > 0
                                    ? '${service.defaultPrice.toStringAsFixed(2)} $_currency'
                                    : '${l10n.freeIncludedLabel} (0.00)',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: service.defaultPrice > 0
                                      ? AppColors.primaryEmerald
                                      : AppColors.textMuted,
                                ),
                              ),
                            ),
                            if (service.taxName != null)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.badgeObsAmber,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  _formatTaxLabel(
                                    name: service.taxName!,
                                    type: service.taxType,
                                    rate: service.taxRate ?? 0.0,
                                    currency: _currency,
                                  ),
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.badgeObsAmberText,
                                  ),
                                ),
                              ),
                            Text(
                              '• ${service.isActive ? l10n.activeLabel : l10n.inactiveLabel}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: service.isActive
                                    ? AppColors.primaryEmerald
                                    : AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                        if (service.description != null &&
                            service.description!.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            service.description!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (canManage)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          color: AppColors.primaryEmerald,
                          onPressed: () =>
                              _openFormSheet(context, existing: service),
                        ),
                        IconButton(
                          icon: const Icon(Icons.archive_outlined, size: 20),
                          color: AppColors.badgeCriticalRoseText,
                          onPressed: () => _confirmArchive(context, service),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmArchive(
    BuildContext context,
    ClinicServiceItem service,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.archiveClinicServiceConfirmTitle),
        content: Text(l10n.archiveClinicServiceConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.badgeCriticalRoseText,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.archiveAction),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    try {
      await _repo.archiveService(service.id);
      unawaited(widget.syncManager?.syncNow() ?? Future<void>.value());
      await _loadData();
      if (context.mounted) {
        AppSnackbar.showSuccess(context, l10n.clinicServiceArchived);
      }
    } catch (e) {
      if (context.mounted) {
        AppSnackbar.showError(context, e);
      }
    }
  }

  Future<void> _openFormSheet(
    BuildContext context, {
    ClinicServiceItem? existing,
  }) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _ClinicServiceFormSheet(
        repository: _repo,
        taxes: _taxes,
        currency: _currency,
        existing: existing,
        categoryLabelBuilder: (ctx, cat) => _categoryLabel(ctx, cat),
      ),
    );

    if (saved == true) {
      unawaited(widget.syncManager?.syncNow() ?? Future<void>.value());
      await _loadData();
      if (context.mounted) {
        AppSnackbar.showSuccess(context, context.l10n.clinicServiceSaved);
      }
    }
  }
}

class _ClinicServiceFormSheet extends StatefulWidget {
  final IClinicServicesRepository repository;
  final List<TaxItem> taxes;
  final String currency;
  final ClinicServiceItem? existing;
  final String Function(BuildContext, ClinicServiceCategory)
      categoryLabelBuilder;

  const _ClinicServiceFormSheet({
    required this.repository,
    required this.taxes,
    required this.currency,
    required this.existing,
    required this.categoryLabelBuilder,
  });

  @override
  State<_ClinicServiceFormSheet> createState() =>
      _ClinicServiceFormSheetState();
}

class _ClinicServiceFormSheetState extends State<_ClinicServiceFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _codeCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _descCtrl;
  late ClinicServiceCategory _category;
  String? _selectedTaxId;
  late bool _isActive;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _nameCtrl = TextEditingController(text: existing?.name ?? '');
    _codeCtrl = TextEditingController(text: existing?.code ?? '');
    _priceCtrl = TextEditingController(
      text: existing != null ? existing.defaultPrice.toStringAsFixed(2) : '0.00',
    );
    _descCtrl = TextEditingController(text: existing?.description ?? '');
    _category = existing?.category ?? ClinicServiceCategory.woundCare;
    _selectedTaxId = existing?.taxId;
    _isActive = existing?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _codeCtrl.dispose();
    _priceCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final existing = widget.existing;

    final taxDropdownItems = <DropdownMenuItem<String?>>[
      DropdownMenuItem<String?>(
        value: null,
        child: Text(l10n.noTaxOption),
      ),
      ...widget.taxes.map(
        (t) => DropdownMenuItem<String?>(
          value: t.id,
          child: Text(
            _formatTaxLabel(
              name: t.name,
              type: t.type,
              rate: t.rate,
              currency: widget.currency,
            ),
          ),
        ),
      ),
    ];

    if (_selectedTaxId != null &&
        !widget.taxes.any((t) => t.id == _selectedTaxId)) {
      taxDropdownItems.add(
        DropdownMenuItem<String?>(
          value: _selectedTaxId,
          child: Text(existing?.taxName ?? _selectedTaxId!),
        ),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              existing == null ? l10n.addClinicService : l10n.editClinicService,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('clinic_service_name_input'),
              controller: _nameCtrl,
              decoration: InputDecoration(
                labelText: '${l10n.serviceNameLabel} *',
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? l10n.requiredFieldError
                  : null,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    key: const Key('clinic_service_code_input'),
                    controller: _codeCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.serviceCodeLabel,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    key: const Key('clinic_service_price_input'),
                    controller: _priceCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      PositiveDecimalInputFormatter(decimalRange: 2),
                    ],
                    decoration: InputDecoration(
                      labelText: '${l10n.defaultPriceLabel} *',
                    ),
                    validator: (v) {
                      final parsed = double.tryParse((v ?? '').trim());
                      if (parsed == null) {
                        return l10n.invalidNumberError;
                      }
                      if (parsed < 0) {
                        return l10n.nonNegativeNumberError;
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<ClinicServiceCategory>(
              key: const Key('clinic_service_category_dropdown'),
              initialValue: _category,
              decoration: InputDecoration(
                labelText: l10n.serviceCategoryLabel,
              ),
              items: ClinicServiceCategory.values
                  .map(
                    (cat) => DropdownMenuItem<ClinicServiceCategory>(
                      value: cat,
                      child: Text(widget.categoryLabelBuilder(context, cat)),
                    ),
                  )
                  .toList(),
              onChanged: (v) =>
                  setState(() => _category = v ?? ClinicServiceCategory.other),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String?>(
              key: const Key('clinic_service_tax_dropdown'),
              initialValue: _selectedTaxId,
              decoration: InputDecoration(
                labelText: l10n.defaultTaxLabel,
              ),
              items: taxDropdownItems,
              onChanged: (v) => setState(() => _selectedTaxId = v),
            ),
            const SizedBox(height: 10),
            TextFormField(
              key: const Key('clinic_service_desc_input'),
              controller: _descCtrl,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: l10n.serviceDescriptionLabel,
              ),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.activeLabel),
              value: _isActive,
              onChanged: (v) => setState(() => _isActive = v),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              key: const Key('save_clinic_service_button'),
              onPressed: _isSaving
                  ? null
                  : () async {
                      if (!_formKey.currentState!.validate()) return;
                      final parsedPrice = double.parse(_priceCtrl.text.trim());
                      setState(() => _isSaving = true);
                      try {
                        final input = ClinicServiceInput(
                          name: _nameCtrl.text,
                          code: _codeCtrl.text,
                          category: _category,
                          defaultPrice: parsedPrice,
                          taxId: _selectedTaxId,
                          isActive: _isActive,
                          description: _descCtrl.text,
                        );
                        if (existing == null) {
                          await widget.repository.createService(input);
                        } else {
                          await widget.repository
                              .updateService(existing.id, input);
                        }
                        if (context.mounted) {
                          Navigator.of(context).pop(true);
                        }
                      } catch (e) {
                        if (mounted) {
                          setState(() => _isSaving = false);
                        }
                        if (context.mounted) {
                          AppSnackbar.showError(context, e);
                        }
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryEmerald,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isSaving
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(l10n.saveClinicService),
            ),
          ],
        ),
      ),
    );
  }
}
