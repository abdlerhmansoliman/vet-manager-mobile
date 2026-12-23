import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../database/app_database.dart';
import '../../../../database/daos/medication_schedule_dao.dart';
import '../../data/medication_schedule_repository.dart';

class CreateMedicationCourseSheet extends StatefulWidget {
  final String caseId;
  final String patientId;
  final IMedicationScheduleRepository repository;
  final String? fixedVisitId;

  const CreateMedicationCourseSheet({
    super.key,
    required this.caseId,
    required this.patientId,
    required this.repository,
    this.fixedVisitId,
  });

  @override
  State<CreateMedicationCourseSheet> createState() => _CreateMedicationCourseSheetState();
}

class _CreateMedicationCourseSheetState extends State<CreateMedicationCourseSheet> {
  final _formKey = GlobalKey<FormState>();
  final _doseController = TextEditingController();
  final _daysController = TextEditingController(text: '5');
  final _instructionsController = TextEditingController();

  List<InventoryProductData> _products = const [];
  List<MedicationOrderWithDoses> _activePatientMeds = const [];
  InventoryProductData? _selectedProduct;
  String _route = 'IM';
  String _frequency = 'q24h';
  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  @override
  void dispose() {
    _doseController.dispose();
    _daysController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    try {
      final products = await widget.repository.getAvailableProducts();
      final activeMeds = await widget.repository.getActiveOrdersForPatient(widget.patientId);
      if (!mounted) return;
      setState(() {
        _products = products;
        _activePatientMeds = activeMeds;
        if (products.isNotEmpty) {
          _selectedProduct = products.first;
        }
        _isLoading = false;
      });
    } catch (_) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _submit() async {
    if (_isSaving || _selectedProduct == null) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSaving = true);
    try {
      final days = _frequency == 'once'
          ? 1
          : (int.tryParse(_daysController.text.trim()) ?? 1).clamp(1, 90);
      final localeCode = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';

      await widget.repository.createCourse(
        caseId: widget.caseId,
        patientId: widget.patientId,
        productId: _selectedProduct!.id,
        productName: _selectedProduct!.name,
        baseUnit: _selectedProduct!.baseUnit,
        doseAmountBaseUnits: _doseController.text.trim(),
        frequency: _frequency,
        durationDays: days,
        route: _route,
        visitId: widget.fixedVisitId,
        instructions: _instructionsController.text.trim().isEmpty
            ? null
            : _instructionsController.text.trim(),
        localeCode: localeCode,
      );

      if (!mounted) return;
      Navigator.of(context).pop(true);
      AppSnackbar.showSuccess(context, context.l10n.medicationCourseCreated);
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      AppSnackbar.showError(context, context.l10n.medicationActionFailedError);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 20 + bottomInset),
      child: _isLoading
          ? const SizedBox(
              height: 180,
              child: Center(child: CircularProgressIndicator()),
            )
          : SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.startMedicationCourse,
                      style: AppTextStyles.headlineSmall.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textCharcoal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.firstDoseAdministeredNowHint,
                      style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
                    ),
                    const SizedBox(height: 14),

                    if (_activePatientMeds.isNotEmpty) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFBEB),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFFDE68A)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.warning_amber_rounded,
                                  size: 16,
                                  color: Color(0xFFB45309),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    l10n.activeMedicationsOnPatient,
                                    style: AppTextStyles.labelSmall.copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: const Color(0xFF92400E),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            for (final med in _activePatientMeds)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 2),
                                child: Text(
                                  '• ${med.order.productName ?? ''} (${med.order.doseAmountBaseUnits} ${med.order.baseUnit ?? ''})'
                                  '${med.caseNumber != null ? ' • ${med.caseNumber}' : ''}',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    color: const Color(0xFF78350F),
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    DropdownButtonFormField<InventoryProductData>(
                      initialValue: _selectedProduct,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.selectMedication,
                        filled: true,
                        fillColor: AppColors.backgroundCream,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      items: _products
                          .map((p) => DropdownMenuItem(
                                value: p,
                                child: Text('${p.name} (${p.baseUnit})', overflow: TextOverflow.ellipsis),
                              ))
                          .toList(),
                      onChanged: (val) => setState(() => _selectedProduct = val),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _doseController,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            decoration: InputDecoration(
                              labelText: _selectedProduct != null
                                  ? '${l10n.doseQuantityLabel} (${_selectedProduct!.baseUnit})'
                                  : l10n.doseQuantityLabel,
                              filled: true,
                              fillColor: AppColors.backgroundCream,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            validator: (v) {
                              final parsed = double.tryParse((v ?? '').trim());
                              if (parsed == null || parsed <= 0) return l10n.doseAmountRequired;
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _route,
                            decoration: InputDecoration(
                              labelText: l10n.routeLabel,
                              filled: true,
                              fillColor: AppColors.backgroundCream,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            items: const ['IM', 'IV', 'SC', 'PO', 'Topical', 'Other']
                                .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                                .toList(),
                            onChanged: (val) => setState(() => _route = val ?? 'IM'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: DropdownButtonFormField<String>(
                            initialValue: _frequency,
                            isExpanded: true,
                            decoration: InputDecoration(
                              labelText: l10n.frequencyLabel,
                              filled: true,
                              fillColor: AppColors.backgroundCream,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            items: [
                              DropdownMenuItem(value: 'q24h', child: Text(l10n.freqQ24h)),
                              DropdownMenuItem(value: 'q12h', child: Text(l10n.freqQ12h)),
                              DropdownMenuItem(value: 'q8h', child: Text(l10n.freqQ8h)),
                              DropdownMenuItem(value: 'q6h', child: Text(l10n.freqQ6h)),
                              DropdownMenuItem(value: 'q48h', child: Text(l10n.freqQ48h)),
                              DropdownMenuItem(value: 'once', child: Text(l10n.freqOnce)),
                            ],
                            onChanged: (val) => setState(() => _frequency = val ?? 'q24h'),
                          ),
                        ),
                        if (_frequency != 'once') ...[
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: TextFormField(
                              controller: _daysController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: l10n.durationDaysLabel,
                                filled: true,
                                fillColor: AppColors.backgroundCream,
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              validator: (v) {
                                final parsed = int.tryParse((v ?? '').trim());
                                if (parsed == null || parsed < 1 || parsed > 90) {
                                  return l10n.durationDaysRangeError;
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),

                    TextFormField(
                      controller: _instructionsController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        labelText: l10n.instructionsLabel,
                        filled: true,
                        fillColor: AppColors.backgroundCream,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 16),

                    ElevatedButton(
                      onPressed: _isSaving || _selectedProduct == null ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryEmerald,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _isSaving
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : Text(l10n.startCourseAndGiveFirst),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
