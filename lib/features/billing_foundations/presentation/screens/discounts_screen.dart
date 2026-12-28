import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/clinical_error_formatter.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/utils/positive_number_formatter.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../settings/data/clinic_settings_repository.dart';
import '../../../staff_profile/domain/entities/staff_entity.dart';
import '../../data/billing_foundations_repository.dart';

class DiscountsScreen extends StatefulWidget {
  final IBillingFoundationsRepository? repository;
  final bool? canManageBilling;
  final String? currency;

  const DiscountsScreen({
    super.key,
    this.repository,
    this.canManageBilling,
    this.currency,
  });

  @override
  State<DiscountsScreen> createState() => _DiscountsScreenState();
}

class _DiscountsScreenState extends State<DiscountsScreen> {
  List<DiscountItem> _discounts = const [];
  bool _isLoading = true;
  String? _error;
  String _scopeFilter = 'all';
  late String _currency;

  @override
  void initState() {
    super.initState();
    _currency = widget.currency ?? 'USD';
    _resolveCurrency();
    _loadDiscounts();
  }

  Future<void> _resolveCurrency() async {
    if (widget.currency != null) return;
    try {
      final settingsRepo = RepositoryProvider.of<IClinicSettingsRepository>(context);
      final settings = await settingsRepo.getSettings();
      if (mounted && settings.currency.isNotEmpty) {
        setState(() => _currency = settings.currency);
      }
    } catch (_) {}
  }

  IBillingFoundationsRepository get _repo =>
      widget.repository ??
      RepositoryProvider.of<IBillingFoundationsRepository>(context);

  bool _canManage(BuildContext context) {
    if (widget.canManageBilling != null) {
      return widget.canManageBilling!;
    }
    try {
      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        return StaffEntity.fromAuthUser(authState.session.user).capabilities.canManageBilling;
      }
    } catch (_) {}
    return false;
  }

  Future<void> _loadDiscounts() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final items = await _repo.fetchDiscounts();
      if (!mounted) return;
      setState(() {
        _discounts = items;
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

  String _scopeLabel(BuildContext context, String scope) {
    final l10n = context.l10n;
    switch (scope) {
      case 'sales':
        return l10n.billingScopeSales;
      case 'purchases':
        return l10n.billingScopePurchases;
      default:
        return l10n.billingScopeBoth;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canManage = _canManage(context);

    final filters = <MapEntry<String, String>>[
      MapEntry('all', l10n.billingScopeAll),
      MapEntry('both', l10n.billingScopeBoth),
      MapEntry('sales', l10n.billingScopeSales),
      MapEntry('purchases', l10n.billingScopePurchases),
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        title: Text(l10n.discountsTitle),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textCharcoal,
        elevation: 0.5,
      ),
      floatingActionButton: canManage
          ? FloatingActionButton.extended(
              key: const Key('add_discount_fab'),
              onPressed: () => _openFormSheet(context),
              backgroundColor: AppColors.primaryEmerald,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addDiscount),
            )
          : null,
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: filters.map((entry) {
                final selected = _scopeFilter == entry.key;
                return Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ChoiceChip(
                    label: Text(entry.value),
                    selected: selected,
                    onSelected: (_) => setState(() => _scopeFilter = entry.key),
                    selectedColor: AppColors.primaryEmerald.withValues(alpha: 0.16),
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
              Text(_error!, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.badgeCriticalRoseText)),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: _loadDiscounts, child: Text(l10n.retry)),
            ],
          ),
        ),
      );
    }

    final filtered = _scopeFilter == 'all'
        ? _discounts
        : _discounts.where((d) => d.scope == _scopeFilter).toList();

    if (filtered.isEmpty) {
      return RefreshIndicator(
        onRefresh: _loadDiscounts,
        child: ListView(
          children: [
            const SizedBox(height: 100),
            Center(
              child: Text(
                l10n.noDiscountsFound,
                style: const TextStyle(color: AppColors.textMuted),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadDiscounts,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        itemCount: filtered.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final disc = filtered[index];
          final formattedVal = disc.type == 'percentage'
              ? '${disc.value.toStringAsFixed(2)}%'
              : '${disc.value.toStringAsFixed(2)} $_currency';
          return Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: Color(0xFFE7E5E4)),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              title: Text(
                disc.name,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  Text(
                    formattedVal,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryEmerald,
                    ),
                  ),
                  Text('• ${_scopeLabel(context, disc.scope)}'),
                  Text(
                    '• ${disc.isActive ? l10n.activeLabel : l10n.inactiveLabel}',
                    style: TextStyle(
                      color: disc.isActive ? AppColors.primaryEmerald : AppColors.textMuted,
                    ),
                  ),
                ],
              ),
              trailing: canManage
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          color: AppColors.primaryEmerald,
                          onPressed: () => _openFormSheet(context, existing: disc),
                        ),
                        IconButton(
                          icon: const Icon(Icons.archive_outlined, size: 20),
                          color: AppColors.badgeCriticalRoseText,
                          onPressed: () async {
                            try {
                              await _repo.archiveDiscount(disc.id);
                              await _loadDiscounts();
                              if (context.mounted) {
                                AppSnackbar.showSuccess(context, l10n.discountArchived);
                              }
                            } catch (e) {
                              if (context.mounted) {
                                AppSnackbar.showError(context, e);
                              }
                            }
                          },
                        ),
                      ],
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }

  Future<void> _openFormSheet(BuildContext context, {DiscountItem? existing}) async {
    final l10n = context.l10n;
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final valueCtrl = TextEditingController(
      text: existing != null ? existing.value.toStringAsFixed(2) : '10.00',
    );
    var type = existing?.type ?? 'percentage';
    var scope = existing?.scope ?? 'both';
    var isActive = existing?.isActive ?? true;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (sheetCtx, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.of(sheetCtx).viewInsets.bottom + 20,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      existing == null ? l10n.addDiscount : l10n.editDiscount,
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: nameCtrl,
                      decoration: InputDecoration(labelText: '${l10n.discountName} *'),
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? l10n.requiredFieldError : null,
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      initialValue: type,
                      decoration: InputDecoration(labelText: l10n.discountType),
                      items: [
                        DropdownMenuItem(value: 'percentage', child: Text(l10n.discountPercentage)),
                        DropdownMenuItem(value: 'fixed', child: Text(l10n.discountFixedAmount)),
                      ],
                      onChanged: (v) => setSheetState(() => type = v ?? 'percentage'),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: valueCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [PositiveDecimalInputFormatter(decimalRange: 2)],
                      decoration: InputDecoration(labelText: '${l10n.discountValue} *'),
                      validator: (v) {
                        final parsed = double.tryParse((v ?? '').trim());
                        if (parsed == null) return l10n.invalidNumberError;
                        if (parsed < 0) return l10n.nonNegativeNumberError;
                        if (type == 'percentage' && parsed > 100) {
                          return l10n.percentageRangeError;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      initialValue: scope,
                      decoration: InputDecoration(labelText: l10n.billingScopeLabel),
                      items: [
                        DropdownMenuItem(value: 'both', child: Text(l10n.billingScopeBoth)),
                        DropdownMenuItem(value: 'sales', child: Text(l10n.billingScopeSales)),
                        DropdownMenuItem(value: 'purchases', child: Text(l10n.billingScopePurchases)),
                      ],
                      onChanged: (v) => setSheetState(() => scope = v ?? 'both'),
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.activeLabel),
                      value: isActive,
                      onChanged: (v) => setSheetState(() => isActive = v),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () async {
                        if (!formKey.currentState!.validate()) return;
                        final parsedVal = double.parse(valueCtrl.text.trim());
                        try {
                          if (existing == null) {
                            await _repo.createDiscount(
                              name: nameCtrl.text,
                              type: type,
                              value: parsedVal,
                              scope: scope,
                              isActive: isActive,
                            );
                          } else {
                            await _repo.updateDiscount(
                              id: existing.id,
                              name: nameCtrl.text,
                              type: type,
                              value: parsedVal,
                              scope: scope,
                              isActive: isActive,
                            );
                          }
                          if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                          await _loadDiscounts();
                          if (context.mounted) {
                            AppSnackbar.showSuccess(context, l10n.discountSaved);
                          }
                        } catch (e) {
                          if (context.mounted) {
                            AppSnackbar.showError(context, e);
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryEmerald,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(l10n.saveDiscount),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
