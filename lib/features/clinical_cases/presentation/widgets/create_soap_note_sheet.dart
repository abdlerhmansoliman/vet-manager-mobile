import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/animated_pressable.dart';
import '../../../../core/widgets/blurred_bottom_sheet.dart';
import '../../domain/entities/inventory_product_option.dart';
import '../../domain/entities/prescription_item.dart';
import '../../domain/entities/veterinary_formulary.dart';

/// Modal bottom sheet for recording a full veterinary SOAP progress note with vitals,
/// structured medication selection, and unit dosing.
class CreateSoapNoteSheet extends StatefulWidget {
  final String defaultVetName;
  final Future<List<InventoryProductOption>> Function()? loadInventoryProducts;
  final List<InventoryProductOption> initialProducts;
  final void Function({
    String? subjective,
    String? objective,
    String? assessment,
    String? plan,
    double? temperatureCelsius,
    int? heartRateBpm,
    int? respiratoryRateBpm,
    int? bodyConditionScore,
    int? painScore,
    String? mucousMembrane,
    double? crtSeconds,
    String? generalAttitude,
    String? appetite,
    Map<String, dynamic>? examFindings,
    String? vetName,
    List<PrescriptionItem>? prescriptions,
  }) onConfirm;

  const CreateSoapNoteSheet({
    super.key,
    this.defaultVetName = 'Dr. Attending Clinician, DVM',
    this.loadInventoryProducts,
    this.initialProducts = const [],
    required this.onConfirm,
  });

  static Future<void> show({
    required BuildContext context,
    String defaultVetName = 'Dr. Attending Clinician, DVM',
    Future<List<InventoryProductOption>> Function()? loadInventoryProducts,
    List<InventoryProductOption> initialProducts = const [],
    required void Function({
      String? subjective,
      String? objective,
      String? assessment,
      String? plan,
      double? temperatureCelsius,
      int? heartRateBpm,
      int? respiratoryRateBpm,
      int? bodyConditionScore,
      int? painScore,
      String? mucousMembrane,
      double? crtSeconds,
      String? generalAttitude,
      String? appetite,
      Map<String, dynamic>? examFindings,
      String? vetName,
      List<PrescriptionItem>? prescriptions,
    }) onConfirm,
  }) {
    return showBlurredBottomSheet(
      context: context,
      builder: (ctx) => CreateSoapNoteSheet(
        defaultVetName: defaultVetName,
        loadInventoryProducts: loadInventoryProducts,
        initialProducts: initialProducts,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  State<CreateSoapNoteSheet> createState() => _CreateSoapNoteSheetState();
}

class _CreateSoapNoteSheetState extends State<CreateSoapNoteSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _vetNameController;
  late final TextEditingController _subjectiveController;
  late final TextEditingController _objectiveController;
  late final TextEditingController _assessmentController;
  late final TextEditingController _planController;

  late final TextEditingController _tempController;
  late final TextEditingController _hrController;
  late final TextEditingController _rrController;
  late final TextEditingController _crtController;
  late final TextEditingController _gutCommentController;
  late final TextEditingController _lamenessCommentController;

  int? _bcs = 5;
  int? _painScore = 0;
  String? _mucousMembrane;
  String? _generalAttitude;
  String? _appetite;
  String? _respiratoryCheck;
  String? _gutSounds;
  String? _digestiveDisorder;
  String? _movement;
  String? _lamenessDegree;
  final Set<String> _lameOn = {};
  final Map<String, bool> _digitalPulse = {
    'RF': false,
    'LF': false,
    'RH': false,
    'LH': false,
  };

  // Structured Prescriptions & Medication Selection
  final List<PrescriptionItem> _prescriptions = [];
  final TextEditingController _medicineSearchController = TextEditingController();
  final TextEditingController _doseController = TextEditingController();
  final TextEditingController _instructionsController = TextEditingController();

  TextEditingController? _autocompleteTextController;

  String _selectedUnit = 'ml';
  String _selectedRoute = 'PO (Oral)';
  String _selectedFrequency = 'BID (Twice daily)';
  String? _selectedProductId;
  List<InventoryProductOption> _inventoryProducts = [];
  bool _loadingProducts = false;
  String? _prescriptionError;

  @override
  void initState() {
    super.initState();
    _vetNameController = TextEditingController(text: widget.defaultVetName);
    _subjectiveController = TextEditingController();
    _objectiveController = TextEditingController();
    _assessmentController = TextEditingController();
    _planController = TextEditingController();

    _tempController = TextEditingController();
    _hrController = TextEditingController();
    _rrController = TextEditingController();
    _crtController = TextEditingController();
    _gutCommentController = TextEditingController();
    _lamenessCommentController = TextEditingController();
    _inventoryProducts = widget.initialProducts;
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    if (widget.loadInventoryProducts == null) return;
    setState(() => _loadingProducts = true);
    try {
      final products = await widget.loadInventoryProducts!();
      if (mounted) {
        setState(() {
          _inventoryProducts = products;
          _loadingProducts = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _loadingProducts = false);
      }
    }
  }

  @override
  void dispose() {
    _vetNameController.dispose();
    _subjectiveController.dispose();
    _objectiveController.dispose();
    _assessmentController.dispose();
    _planController.dispose();
    _tempController.dispose();
    _hrController.dispose();
    _rrController.dispose();
    _crtController.dispose();
    _gutCommentController.dispose();
    _lamenessCommentController.dispose();
    _medicineSearchController.dispose();
    _doseController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  void _addPrescription() {
    final medName = _medicineSearchController.text.trim();
    final dose = _doseController.text.trim();

    if (medName.isEmpty) {
      setState(() {
        _prescriptionError = 'Please select or enter a medicine name';
      });
      return;
    }
    if (dose.isEmpty) {
      setState(() {
        _prescriptionError = 'Please enter dose quantity';
      });
      return;
    }

    setState(() {
      _prescriptionError = null;
      _prescriptions.add(
        PrescriptionItem(
          medicineName: medName,
          productId: _selectedProductId,
          doseQuantity: dose,
          unit: _selectedUnit,
          route: _selectedRoute,
          frequency: _selectedFrequency,
          instructions: _instructionsController.text.trim().isNotEmpty
              ? _instructionsController.text.trim()
              : null,
        ),
      );

      // Reset entry inputs
      _selectedProductId = null;
      _autocompleteTextController?.clear();
      _medicineSearchController.clear();
      _doseController.clear();
      _instructionsController.clear();
    });
  }

  void _removePrescription(int index) {
    setState(() {
      _prescriptions.removeAt(index);
    });
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      final temp = double.tryParse(_tempController.text.trim());
      final hr = int.tryParse(_hrController.text.trim());
      final rr = int.tryParse(_rrController.text.trim());

      // Combine structured prescriptions with general plan notes
      String? combinedPlan;
      final generalPlan = _planController.text.trim();

      if (_prescriptions.isNotEmpty) {
        final buffer = StringBuffer('Rx Prescriptions:\n');
        for (final rx in _prescriptions) {
          buffer.writeln(rx.formatForPlan());
        }
        if (generalPlan.isNotEmpty) {
          buffer.write('\nOrders & Clinical Instructions:\n$generalPlan');
        }
        combinedPlan = buffer.toString().trim();
      } else if (generalPlan.isNotEmpty) {
        combinedPlan = generalPlan;
      }

      final double? crt = _crtController.text.trim().isNotEmpty
          ? double.tryParse(_crtController.text.trim())
          : null;

      final hasEquineFindings = _respiratoryCheck != null ||
          _gutSounds != null ||
          _digestiveDisorder != null ||
          _gutCommentController.text.trim().isNotEmpty ||
          _movement != null ||
          _lamenessDegree != null ||
          _lameOn.isNotEmpty ||
          _digitalPulse.values.any((v) => v) ||
          _lamenessCommentController.text.trim().isNotEmpty;

      final Map<String, dynamic>? examFindings = hasEquineFindings
          ? {
              'respiratory': {
                if (_respiratoryCheck != null) 'check': _respiratoryCheck,
              },
              'gastrointestinal': {
                if (_gutSounds != null) 'gut_sounds': _gutSounds,
                if (_digestiveDisorder != null) 'digestive_disorder': _digestiveDisorder,
                if (_gutCommentController.text.trim().isNotEmpty)
                  'comment': _gutCommentController.text.trim(),
              },
              'musculoskeletal': {
                if (_movement != null) 'movement': _movement,
                if (_lameOn.isNotEmpty) 'lame_on': _lameOn.toList(),
                if (_lamenessDegree != null) 'lameness_degree': _lamenessDegree,
                'digital_pulse': Map<String, bool>.from(_digitalPulse),
                if (_lamenessCommentController.text.trim().isNotEmpty)
                  'comment': _lamenessCommentController.text.trim(),
              },
            }
          : null;

      widget.onConfirm(
        subjective: _subjectiveController.text.trim().isNotEmpty
            ? _subjectiveController.text.trim()
            : null,
        objective: _objectiveController.text.trim().isNotEmpty
            ? _objectiveController.text.trim()
            : null,
        assessment: _assessmentController.text.trim().isNotEmpty
            ? _assessmentController.text.trim()
            : null,
        plan: combinedPlan,
        temperatureCelsius: temp,
        heartRateBpm: hr,
        respiratoryRateBpm: rr,
        bodyConditionScore: _bcs,
        painScore: _painScore,
        mucousMembrane: _mucousMembrane,
        crtSeconds: crt,
        generalAttitude: _generalAttitude,
        appetite: _appetite,
        examFindings: examFindings,
        vetName: _vetNameController.text.trim(),
        prescriptions: _prescriptions.isNotEmpty ? List.unmodifiable(_prescriptions) : null,
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.90,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryEmeraldLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.medical_services_rounded,
                      color: AppColors.primaryEmeraldDark,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Record SOAP Progress Note',
                          style: AppTextStyles.titleMedium.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textCharcoal,
                          ),
                        ),
                        Text(
                          'Subjective • Objective • Assessment • Plan',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: AppColors.textMuted),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Clinician Name
              Text(
                'Attending Veterinarian',
                style: AppTextStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textCharcoal,
                ),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _vetNameController,
                decoration: _inputDecoration('Dr. Name, DVM'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Clinician name required' : null,
              ),
              const SizedBox(height: 16),

              // (S) History
              _buildSectionHeader('S', context.l10n.historySubjectiveLabel, 'Owner observations, demeanor, appetite'),
              const SizedBox(height: 6),
              TextFormField(
                controller: _subjectiveController,
                maxLines: 3,
                decoration: _inputDecoration('e.g., Bright and alert, owner notes mild coughing in morning...'),
              ),
              const SizedBox(height: 16),

              // (O) Notes & Vitals
              _buildSectionHeader('O', context.l10n.notesObjectiveLabel, 'Physical examination findings, clinical vitals'),
              const SizedBox(height: 8),

              // Vitals Row: Temp, HR, RR
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Temp (°C)', style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                        const SizedBox(height: 4),
                        TextFormField(
                          controller: _tempController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: _inputDecoration('38.5'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Heart Rate (bpm)', style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                        const SizedBox(height: 4),
                        TextFormField(
                          controller: _hrController,
                          keyboardType: TextInputType.number,
                          decoration: _inputDecoration('110'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Resp Rate (bpm)', style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                        const SizedBox(height: 4),
                        TextFormField(
                          controller: _rrController,
                          keyboardType: TextInputType.number,
                          decoration: _inputDecoration('24'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Pain Score & BCS Row
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Pain Score (0-4 CSU)', style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                        const SizedBox(height: 4),
                        DropdownButtonFormField<int>(
                          initialValue: _painScore,
                          decoration: _inputDecoration('Pain'),
                          items: const [
                            DropdownMenuItem(value: 0, child: Text('0 - No pain')),
                            DropdownMenuItem(value: 1, child: Text('1 - Mild')),
                            DropdownMenuItem(value: 2, child: Text('2 - Moderate')),
                            DropdownMenuItem(value: 3, child: Text('3 - Severe')),
                            DropdownMenuItem(value: 4, child: Text('4 - Extreme')),
                          ],
                          onChanged: (v) => setState(() => _painScore = v),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Body Condition (1-9)', style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                        const SizedBox(height: 4),
                        DropdownButtonFormField<int>(
                          initialValue: _bcs,
                          decoration: _inputDecoration('BCS'),
                          items: List.generate(
                            9,
                            (i) => DropdownMenuItem(value: i + 1, child: Text('${i + 1}/9')),
                          ),
                          onChanged: (v) => setState(() => _bcs = v),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // CRT & Mucous Membrane Row
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(context.l10n.crtSecondsLabel, style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                        const SizedBox(height: 4),
                        TextFormField(
                          controller: _crtController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: _inputDecoration('1.5'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(context.l10n.mucousMembraneLabel, style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                        const SizedBox(height: 4),
                        DropdownButtonFormField<String>(
                          initialValue: _mucousMembrane,
                          isExpanded: true,
                          decoration: _inputDecoration('—'),
                          items: const [
                            DropdownMenuItem(value: 'pink_moist', child: Text('Pink & Moist')),
                            DropdownMenuItem(value: 'pale', child: Text('Pale')),
                            DropdownMenuItem(value: 'congested', child: Text('Congested / Red')),
                            DropdownMenuItem(value: 'toxic_line', child: Text('Toxic Line')),
                            DropdownMenuItem(value: 'icteric', child: Text('Icteric')),
                            DropdownMenuItem(value: 'cyanotic', child: Text('Cyanotic')),
                          ],
                          onChanged: (v) => setState(() => _mucousMembrane = v),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // General Attitude & Appetite Row
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(context.l10n.generalAttitudeLabel, style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                        const SizedBox(height: 4),
                        DropdownButtonFormField<String>(
                          initialValue: _generalAttitude,
                          isExpanded: true,
                          decoration: _inputDecoration('—'),
                          items: const [
                            DropdownMenuItem(value: 'bar', child: Text('BAR (Bright & Alert)')),
                            DropdownMenuItem(value: 'qar', child: Text('QAR (Quiet)')),
                            DropdownMenuItem(value: 'depressed', child: Text('Depressed')),
                            DropdownMenuItem(value: 'obtunded', child: Text('Obtunded')),
                            DropdownMenuItem(value: 'anxious', child: Text('Anxious / Colicky')),
                          ],
                          onChanged: (v) => setState(() => _generalAttitude = v),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(context.l10n.appetiteLabel, style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                        const SizedBox(height: 4),
                        DropdownButtonFormField<String>(
                          initialValue: _appetite,
                          isExpanded: true,
                          decoration: _inputDecoration('—'),
                          items: const [
                            DropdownMenuItem(value: 'normal', child: Text('Normal')),
                            DropdownMenuItem(value: 'reduced', child: Text('Reduced')),
                            DropdownMenuItem(value: 'anorexic', child: Text('Anorexic / Off Feed')),
                          ],
                          onChanged: (v) => setState(() => _appetite = v),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Collapsible Equine Specialized Exam
              Material(
                color: AppColors.surfaceWhite,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: AppColors.borderWarm),
                ),
                clipBehavior: Clip.antiAlias,
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(horizontal: 12),
                  childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  title: Text(
                    context.l10n.equineSpecializedExam,
                    style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w700),
                  ),
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: _respiratoryCheck,
                      isExpanded: true,
                      decoration: _inputDecoration(context.l10n.respiratoryCheckLabel),
                      items: const [
                        DropdownMenuItem(value: 'normal', child: Text('Normal')),
                        DropdownMenuItem(value: 'harsh_lung', child: Text('Harsh Lung Sounds')),
                        DropdownMenuItem(value: 'wheezes', child: Text('Wheezes')),
                        DropdownMenuItem(value: 'crackles', child: Text('Crackles')),
                        DropdownMenuItem(value: 'nasal_discharge', child: Text('Nasal Discharge')),
                        DropdownMenuItem(value: 'cough', child: Text('Cough')),
                      ],
                      onChanged: (v) => setState(() => _respiratoryCheck = v),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _gutSounds,
                            isExpanded: true,
                            decoration: _inputDecoration(context.l10n.gutSoundsLabel),
                            items: const [
                              DropdownMenuItem(value: 'normal', child: Text('Normal')),
                              DropdownMenuItem(value: 'hyperactive', child: Text('Hyperactive')),
                              DropdownMenuItem(value: 'reduced', child: Text('Reduced')),
                              DropdownMenuItem(value: 'absent', child: Text('Absent')),
                            ],
                            onChanged: (v) => setState(() => _gutSounds = v),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _digestiveDisorder,
                            isExpanded: true,
                            decoration: _inputDecoration(context.l10n.digestiveDisorderLabel),
                            items: const [
                              DropdownMenuItem(value: 'none', child: Text('None')),
                              DropdownMenuItem(value: 'colic', child: Text('Colic')),
                              DropdownMenuItem(value: 'impaction', child: Text('Impaction')),
                              DropdownMenuItem(value: 'gas_tympany', child: Text('Gas / Tympany')),
                              DropdownMenuItem(value: 'diarrhea', child: Text('Diarrhea')),
                              DropdownMenuItem(value: 'reflux', child: Text('Gastric Reflux')),
                            ],
                            onChanged: (v) => setState(() => _digestiveDisorder = v),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _gutCommentController,
                      decoration: _inputDecoration(context.l10n.gutCommentLabel),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _movement,
                            isExpanded: true,
                            decoration: _inputDecoration(context.l10n.movementLabel),
                            items: const [
                              DropdownMenuItem(value: 'sound', child: Text('Sound')),
                              DropdownMenuItem(value: 'stiff', child: Text('Stiff')),
                              DropdownMenuItem(value: 'reluctant', child: Text('Reluctant to Move')),
                              DropdownMenuItem(value: 'ataxic', child: Text('Ataxic')),
                            ],
                            onChanged: (v) => setState(() => _movement = v),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _lamenessDegree,
                            isExpanded: true,
                            decoration: _inputDecoration(context.l10n.degreeOfLamenessLabel),
                            items: const [
                              DropdownMenuItem(value: '0/5', child: Text('0 / 5')),
                              DropdownMenuItem(value: '1/5', child: Text('1 / 5')),
                              DropdownMenuItem(value: '2/5', child: Text('2 / 5')),
                              DropdownMenuItem(value: '3/5', child: Text('3 / 5')),
                              DropdownMenuItem(value: '4/5', child: Text('4 / 5')),
                              DropdownMenuItem(value: '5/5', child: Text('5 / 5')),
                            ],
                            onChanged: (v) => setState(() => _lamenessDegree = v),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(context.l10n.lameOnLabel, style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                    ),
                    Wrap(
                      spacing: 6,
                      children: ['RF', 'LF', 'RH', 'LH'].map((limb) {
                        final selected = _lameOn.contains(limb);
                        return FilterChip(
                          label: Text(limb),
                          selected: selected,
                          onSelected: (v) => setState(() {
                            if (v) {
                              _lameOn.add(limb);
                            } else {
                              _lameOn.remove(limb);
                            }
                          }),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 6),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(context.l10n.digitalPulseLabel, style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                    ),
                    Wrap(
                      spacing: 8,
                      children: ['RF', 'LF', 'RH', 'LH'].map((limb) {
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Checkbox(
                              value: _digitalPulse[limb] ?? false,
                              onChanged: (v) => setState(() => _digitalPulse[limb] = v ?? false),
                            ),
                            Text(limb),
                          ],
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _lamenessCommentController,
                      decoration: _inputDecoration(context.l10n.lamenessCommentLabel),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _objectiveController,
                maxLines: 3,
                decoration: _inputDecoration('Physical exam: mucous membranes pink/moist, CRT <2s, palpation soft...'),
              ),
              const SizedBox(height: 16),

              // (A) Diagnosis
              _buildSectionHeader('A', context.l10n.diagnosisAssessmentLabel, 'Diagnostic interpretations, differentials, prognosis'),
              const SizedBox(height: 6),
              TextFormField(
                controller: _assessmentController,
                maxLines: 3,
                decoration: _inputDecoration('e.g., Acute uncomplicated gastroenteritis, dehydration ~5%...'),
              ),
              const SizedBox(height: 16),

              // (P) Treatment Plan Header
              _buildSectionHeader('P', context.l10n.treatmentPlanLabel, 'Treatment protocols, medications, monitoring, re-check orders'),
              const SizedBox(height: 10),

              // Structured Prescription & Medicine Selector Card
              _buildPrescriptionBuilderCard(),
              const SizedBox(height: 12),

              // List of Added Prescriptions
              if (_prescriptions.isNotEmpty) ...[
                _buildPrescriptionsList(),
                const SizedBox(height: 12),
              ],

              // Additional Clinical Orders & Notes
              Text(
                'Additional Clinical Orders & Instructions',
                style: AppTextStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textCharcoal,
                ),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _planController,
                maxLines: 2,
                decoration: _inputDecoration('e.g., 200ml LRS IV bolus, NPO for 12 hours, recheck renal panel in 48h...'),
              ),
              const SizedBox(height: 24),

              // Submit Button
              AnimatedPressable(
                onTap: _submit,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.primaryEmerald,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      'Save & Sign SOAP Note',
                      style: AppTextStyles.titleMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the interactive medication prescription builder card
  Widget _buildPrescriptionBuilderCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primaryEmerald.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primaryEmeraldLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.medication_rounded,
                  color: AppColors.primaryEmeraldDark,
                  size: 18,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Prescribe Medication / Treatment',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textCharcoal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Medicine Name with Autocomplete suggestions from synced clinic inventory
          Text(
            'Select Medicine',
            style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted),
          ),
          const SizedBox(height: 4),
          if (!_loadingProducts && _inventoryProducts.isEmpty)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: Text(
                context.l10n.noInventoryProductsSynced,
                style: AppTextStyles.bodySmall.copyWith(color: Colors.amber.shade900),
              ),
            ),
          Autocomplete<InventoryProductOption>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              final query = textEditingValue.text.trim().toLowerCase();
              if (query.isEmpty) {
                return _inventoryProducts.take(10);
              }
              return _inventoryProducts.where(
                (prod) =>
                    prod.name.toLowerCase().contains(query) ||
                    prod.sku.toLowerCase().contains(query),
              );
            },
            displayStringForOption: (option) => option.name,
            onSelected: (option) {
              _medicineSearchController.text = option.name;
              setState(() {
                _selectedProductId = option.id;
                if (VeterinaryFormulary.standardUnits.contains(option.baseUnit)) {
                  _selectedUnit = option.baseUnit;
                }
              });
            },
            fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
              _autocompleteTextController = controller;
              controller.addListener(() {
                _medicineSearchController.text = controller.text;
              });
              return TextFormField(
                controller: controller,
                focusNode: focusNode,
                onChanged: (_) {
                  if (_selectedProductId != null) {
                    setState(() => _selectedProductId = null);
                  }
                },
                decoration: _inputDecoration('Search or enter medication name...')
                    .copyWith(
                  prefixIcon: const Icon(Icons.search_rounded, size: 20, color: AppColors.textMuted),
                  suffixIcon: _loadingProducts
                      ? const Padding(
                          padding: EdgeInsets.all(12),
                          child: SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : null,
                ),
              );
            },
          ),
          const SizedBox(height: 10),

          // Dose Quantity & Unit Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dose Quantity
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Dose / Qty', style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                    const SizedBox(height: 4),
                    TextFormField(
                      controller: _doseController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: _inputDecoration('e.g. 2.5 or 250'),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),

              // Measurement Unit Dropdown
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Unit', style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedUnit,
                      decoration: _inputDecoration('Unit'),
                      items: VeterinaryFormulary.standardUnits.map((u) {
                        return DropdownMenuItem<String>(
                          value: u,
                          child: Text(u, style: const TextStyle(fontWeight: FontWeight.w600)),
                        );
                      }).toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _selectedUnit = v);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Route & Frequency Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Route
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Route', style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedRoute,
                      decoration: _inputDecoration('Route'),
                      isExpanded: true,
                      items: VeterinaryFormulary.standardRoutes.map((r) {
                        return DropdownMenuItem<String>(
                          value: r,
                          child: Text(
                            r,
                            style: const TextStyle(fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _selectedRoute = v);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),

              // Frequency
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Frequency', style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted)),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedFrequency,
                      decoration: _inputDecoration('Frequency'),
                      isExpanded: true,
                      items: VeterinaryFormulary.standardFrequencies.map((f) {
                        return DropdownMenuItem<String>(
                          value: f,
                          child: Text(
                            f,
                            style: const TextStyle(fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _selectedFrequency = v);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Duration / Instructions
          Text(
            'Special Instructions / Duration (Optional)',
            style: AppTextStyles.badgeLabel.copyWith(color: AppColors.textMuted),
          ),
          const SizedBox(height: 4),
          TextFormField(
            controller: _instructionsController,
            decoration: _inputDecoration('e.g., with meals x 7 days, taper over 14 days'),
          ),

          if (_prescriptionError != null) ...[
            const SizedBox(height: 6),
            Text(
              _prescriptionError!,
              style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],

          const SizedBox(height: 12),

          // Add Medication Button
          AnimatedPressable(
            onTap: _addPrescription,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.primaryEmeraldLight,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.primaryEmerald),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_rounded, size: 18, color: AppColors.primaryEmeraldDark),
                  SizedBox(width: 6),
                  Text(
                    '+ Add Medication to Plan',
                    style: TextStyle(
                      color: AppColors.primaryEmeraldDark,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the list of added prescriptions
  Widget _buildPrescriptionsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Prescriptions to Record',
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textCharcoal,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.badgeStableMint,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${_prescriptions.length}',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryEmeraldDark,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ..._prescriptions.asMap().entries.map((entry) {
          final index = entry.key;
          final rx = entry.value;

          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryEmeraldLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.vaccines_rounded,
                    size: 16,
                    color: AppColors.primaryEmeraldDark,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        rx.medicineName,
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textCharcoal,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${rx.doseQuantity} ${rx.unit} • ${rx.route} • ${rx.frequency}',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.primaryEmeraldDark,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (rx.instructions != null && rx.instructions!.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          rx.instructions!,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textMuted,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.remove_circle_outline_rounded,
                    color: AppColors.secondaryCoral,
                    size: 20,
                  ),
                  tooltip: 'Remove',
                  onPressed: () => _removePrescription(index),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSectionHeader(String letter, String title, String subtitle) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            color: AppColors.primaryEmeraldLight,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              letter,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryEmeraldDark,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.textCharcoal,
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            '($subtitle)',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textMuted,
              fontSize: 11,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.textLight),
      filled: true,
      fillColor: AppColors.surfaceWhite,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderSubtle),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderSubtle),
      ),
    );
  }
}
