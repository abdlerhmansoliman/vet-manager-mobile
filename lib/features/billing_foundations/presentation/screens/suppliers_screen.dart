import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/clinical_error_formatter.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../staff_profile/domain/entities/staff_entity.dart';
import '../../data/billing_foundations_repository.dart';

class SuppliersScreen extends StatefulWidget {
  final IBillingFoundationsRepository? repository;
  final bool? canManageBilling;

  const SuppliersScreen({
    super.key,
    this.repository,
    this.canManageBilling,
  });

  @override
  State<SuppliersScreen> createState() => _SuppliersScreenState();
}

class _SuppliersScreenState extends State<SuppliersScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<SupplierItem> _suppliers = const [];
  bool _isLoading = true;
  String? _error;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadSuppliers();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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

  Future<void> _loadSuppliers() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final items = await _repo.fetchSuppliers(search: _searchQuery);
      if (!mounted) return;
      setState(() {
        _suppliers = items;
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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canManage = _canManage(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        title: Text(l10n.suppliersTitle),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textCharcoal,
        elevation: 0.5,
      ),
      floatingActionButton: canManage
          ? FloatingActionButton.extended(
              key: const Key('add_supplier_fab'),
              onPressed: () => _openFormSheet(context),
              backgroundColor: AppColors.primaryEmerald,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addSupplier),
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value.trim().toLowerCase()),
              onSubmitted: (_) => _loadSuppliers(),
              decoration: InputDecoration(
                hintText: l10n.searchSuppliersHint,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                          _loadSuppliers();
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFE7E5E4)),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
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
              ElevatedButton(onPressed: _loadSuppliers, child: Text(l10n.retry)),
            ],
          ),
        ),
      );
    }

    final filtered = _searchQuery.isEmpty
        ? _suppliers
        : _suppliers.where((s) {
            return s.name.toLowerCase().contains(_searchQuery) ||
                (s.contactPerson?.toLowerCase().contains(_searchQuery) ?? false) ||
                (s.phone?.toLowerCase().contains(_searchQuery) ?? false) ||
                (s.taxNumber?.toLowerCase().contains(_searchQuery) ?? false);
          }).toList();

    if (filtered.isEmpty) {
      return RefreshIndicator(
        onRefresh: _loadSuppliers,
        child: ListView(
          children: [
            const SizedBox(height: 100),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.noSuppliersFound,
                  style: const TextStyle(color: AppColors.textMuted),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadSuppliers,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        itemCount: filtered.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final sup = filtered[index];
          return Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: Color(0xFFE7E5E4)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          sup.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: AppColors.textCharcoal,
                          ),
                        ),
                      ),
                      if (canManage) ...[
                        IconButton(
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          color: AppColors.primaryEmerald,
                          onPressed: () => _openFormSheet(context, existing: sup),
                        ),
                        IconButton(
                          icon: const Icon(Icons.archive_outlined, size: 20),
                          color: AppColors.badgeCriticalRoseText,
                          onPressed: () => _archiveSupplier(context, sup),
                        ),
                      ],
                    ],
                  ),
                  if (sup.contactPerson != null && sup.contactPerson!.isNotEmpty)
                    Text(
                      '${l10n.contactPerson}: ${sup.contactPerson}',
                      style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                    ),
                  if (sup.phone != null && sup.phone!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        '${l10n.phoneLabel}: ${sup.phone}',
                        style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                      ),
                    ),
                  if (sup.taxNumber != null && sup.taxNumber!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        '${l10n.taxNumber}: ${sup.taxNumber}',
                        style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _archiveSupplier(BuildContext context, SupplierItem sup) async {
    final l10n = context.l10n;
    try {
      await _repo.archiveSupplier(sup.id);
      await _loadSuppliers();
      if (context.mounted) {
        AppSnackbar.showSuccess(context, l10n.supplierArchived);
      }
    } catch (e) {
      if (context.mounted) {
        AppSnackbar.showError(context, e);
      }
    }
  }

  Future<void> _openFormSheet(BuildContext context, {SupplierItem? existing}) async {
    final l10n = context.l10n;
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final contactCtrl = TextEditingController(text: existing?.contactPerson ?? '');
    final phoneCtrl = TextEditingController(text: existing?.phone ?? '');
    final emailCtrl = TextEditingController(text: existing?.email ?? '');
    final taxNumCtrl = TextEditingController(text: existing?.taxNumber ?? '');
    final addressCtrl = TextEditingController(text: existing?.address ?? '');
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(sheetCtx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    existing == null ? l10n.addSupplier : l10n.editSupplier,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: nameCtrl,
                    decoration: InputDecoration(labelText: '${l10n.supplierName} *'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? l10n.requiredFieldError : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: contactCtrl,
                    decoration: InputDecoration(labelText: l10n.contactPerson),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: phoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(labelText: l10n.phoneLabel),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(labelText: l10n.emailLabel),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: taxNumCtrl,
                    decoration: InputDecoration(labelText: l10n.taxNumber),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: addressCtrl,
                    decoration: InputDecoration(labelText: l10n.addressLabel),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: notesCtrl,
                    maxLines: 2,
                    decoration: InputDecoration(labelText: l10n.notesLabel),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () async {
                      if (!formKey.currentState!.validate()) return;
                      try {
                        if (existing == null) {
                          await _repo.createSupplier(
                            name: nameCtrl.text,
                            contactPerson: contactCtrl.text,
                            phone: phoneCtrl.text,
                            email: emailCtrl.text,
                            address: addressCtrl.text,
                            taxNumber: taxNumCtrl.text,
                            notes: notesCtrl.text,
                          );
                        } else {
                          await _repo.updateSupplier(
                            id: existing.id,
                            name: nameCtrl.text,
                            contactPerson: contactCtrl.text,
                            phone: phoneCtrl.text,
                            email: emailCtrl.text,
                            address: addressCtrl.text,
                            taxNumber: taxNumCtrl.text,
                            notes: notesCtrl.text,
                          );
                        }
                        if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                        await _loadSuppliers();
                        if (context.mounted) {
                          AppSnackbar.showSuccess(context, l10n.supplierSaved);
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
                    child: Text(l10n.saveSupplier),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
