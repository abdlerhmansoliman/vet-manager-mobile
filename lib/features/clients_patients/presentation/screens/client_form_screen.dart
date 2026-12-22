import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../domain/entities/patient_entity.dart';
import '../../domain/repositories/patient_repository.dart';

/// Form screen allowing clinicians to register a new client or edit an existing one.
class ClientFormScreen extends StatefulWidget {
  final IPatientRepository repository;
  final ClientSummaryEntity? initialClient;
  final VoidCallback? onSync;

  const ClientFormScreen({
    super.key,
    required this.repository,
    this.initialClient,
    this.onSync,
  });

  @override
  State<ClientFormScreen> createState() => _ClientFormScreenState();
}

class _ClientFormScreenState extends State<ClientFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _contactPersonController = TextEditingController();
  final _phonePrimaryController = TextEditingController();
  final _phoneSecondaryController = TextEditingController();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedClientType = 'individual';
  bool _isSubmitting = false;

  static const _clientTypeOptions = [
    'individual',
    'farm_manager',
    'livestock_enterprise',
  ];

  @override
  void initState() {
    super.initState();
    final initial = widget.initialClient;
    if (initial != null) {
      _selectedClientType = _clientTypeOptions.contains(initial.clientType)
          ? initial.clientType
          : 'individual';
      _nameController.text = initial.name;
      _contactPersonController.text = initial.contactPerson ?? '';
      _phonePrimaryController.text = initial.phonePrimary;
      _phoneSecondaryController.text = initial.phoneSecondary ?? '';
      _addressController.text = initial.physicalAddress ?? '';
      _notesController.text = initial.notes ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactPersonController.dispose();
    _phonePrimaryController.dispose();
    _phoneSecondaryController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      AppSnackbar.showWarning(
        context,
        context.l10n.reviewHighlightedFields,
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final ClientSummaryEntity saved;
      if (widget.initialClient != null) {
        saved = await widget.repository.updateClient(
          clientId: widget.initialClient!.id,
          clientType: _selectedClientType,
          name: _nameController.text.trim(),
          contactPerson: _contactPersonController.text.trim().isNotEmpty
              ? _contactPersonController.text.trim()
              : null,
          phonePrimary: _phonePrimaryController.text.trim(),
          phoneSecondary: _phoneSecondaryController.text.trim().isNotEmpty
              ? _phoneSecondaryController.text.trim()
              : null,
          physicalAddress: _addressController.text.trim().isNotEmpty
              ? _addressController.text.trim()
              : null,
          notes: _notesController.text.trim().isNotEmpty
              ? _notesController.text.trim()
              : null,
        );
      } else {
        saved = await widget.repository.createClient(
          clientType: _selectedClientType,
          name: _nameController.text.trim(),
          contactPerson: _contactPersonController.text.trim().isNotEmpty
              ? _contactPersonController.text.trim()
              : null,
          phonePrimary: _phonePrimaryController.text.trim(),
          phoneSecondary: _phoneSecondaryController.text.trim().isNotEmpty
              ? _phoneSecondaryController.text.trim()
              : null,
          physicalAddress: _addressController.text.trim().isNotEmpty
              ? _addressController.text.trim()
              : null,
          notes: _notesController.text.trim().isNotEmpty
              ? _notesController.text.trim()
              : null,
        );
      }

      widget.onSync?.call();
      if (!mounted) return;

      AppSnackbar.showSuccess(
        context,
        widget.initialClient != null
            ? context.l10n.clientUpdatedSuccess
            : context.l10n.clientSavedSuccess,
      );
      Navigator.of(context).pop(saved);
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      AppSnackbar.showError(
        context,
        e,
        fallbackMessage: 'Unable to save client record. Please check the details and try again.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialClient != null;
    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundCream,
        elevation: 0,
        centerTitle: true,
        title: Text(
          isEditing ? context.l10n.editClient : context.l10n.addNewClient,
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.textCharcoal,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          children: [
            _buildSectionHeader(
              context.l10n.clientType,
              Icons.badge_outlined,
            ),
            const SizedBox(height: 12),
            _buildCard([
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _clientTypeOptions.map((type) {
                  final isSelected = _selectedClientType == type;
                  return ChoiceChip(
                    label: Text(context.formatClientType(type)),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) setState(() => _selectedClientType = type);
                    },
                    selectedColor: AppColors.primaryEmeraldLight,
                    backgroundColor: AppColors.backgroundCream,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? AppColors.primaryEmeraldDark
                          : AppColors.textCharcoal,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      fontSize: 12,
                    ),
                    side: BorderSide(
                      color: isSelected
                          ? AppColors.primaryEmerald
                          : AppColors.borderWarm,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: context.l10n.clientFullName,
                  hintText: context.l10n.clientNameHint,
                ),
                validator: (val) {
                  final trimmed = val?.trim() ?? '';
                  if (trimmed.isEmpty) {
                    return context.l10n.pleaseEnterClientName;
                  }
                  if (trimmed.length > 191) {
                    return context.l10n.clientNameTooLong;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _contactPersonController,
                decoration: InputDecoration(
                  labelText: context.l10n.contactPerson,
                  hintText: context.l10n.contactPersonHint,
                ),
                validator: (val) {
                  final trimmed = val?.trim() ?? '';
                  if (trimmed.length > 191) {
                    return context.l10n.clientNameTooLong;
                  }
                  return null;
                },
              ),
            ]),
            const SizedBox(height: 20),
            _buildSectionHeader(
              context.l10n.clientContact,
              Icons.phone_outlined,
            ),
            const SizedBox(height: 12),
            _buildCard([
              TextFormField(
                controller: _phonePrimaryController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: '${context.l10n.primaryPhone} *',
                  hintText: context.l10n.primaryPhoneHint,
                ),
                validator: (val) {
                  final trimmed = val?.trim() ?? '';
                  if (trimmed.isEmpty) {
                    return context.l10n.pleaseEnterPhone;
                  }
                  if (trimmed.length < 3) {
                    return context.l10n.phoneMinLengthError;
                  }
                  if (trimmed.length > 32) {
                    return context.l10n.phoneMaxLengthError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _phoneSecondaryController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: context.l10n.secondaryPhone,
                  hintText: context.l10n.secondaryPhoneHint,
                ),
                validator: (val) {
                  final trimmed = val?.trim() ?? '';
                  if (trimmed.length > 32) {
                    return context.l10n.phoneMaxLengthError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _addressController,
                decoration: InputDecoration(
                  labelText: context.l10n.clientAddress,
                  hintText: context.l10n.clientAddressHint,
                ),
                validator: (val) {
                  final trimmed = val?.trim() ?? '';
                  if (trimmed.length > 255) {
                    return context.l10n.addressMaxLengthError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: context.l10n.clientNotes,
                  hintText: context.l10n.clientNotesHint,
                ),
              ),
            ]),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: _isSubmitting ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryEmerald,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
              child: _isSubmitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Text(
                      context.l10n.saveChanges,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primaryEmerald),
        const SizedBox(width: 8),
        Text(
          title,
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.textCharcoal,
          ),
        ),
      ],
    );
  }

  Widget _buildCard(List<Widget> children) {
    return Material(
      color: AppColors.surfaceWhite,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderWarm),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    );
  }
}
