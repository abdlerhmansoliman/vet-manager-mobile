import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../database/app_database.dart';
import '../../domain/repositories/reproductive_repository.dart';
import '../reproductive_options.dart';
import 'reproductive_case_detail_screen.dart';

class CreateReproductiveCaseScreen extends StatefulWidget {
  final IReproductiveRepository repository;
  final ReproductiveCaseData? initialCase;
  final String? preselectedPatientId;

  const CreateReproductiveCaseScreen({
    super.key,
    required this.repository,
    this.initialCase,
    this.preselectedPatientId,
  });

  @override
  State<CreateReproductiveCaseScreen> createState() => _CreateReproductiveCaseScreenState();
}

class _CreateReproductiveCaseScreenState extends State<CreateReproductiveCaseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _sireNameController = TextEditingController();
  final _notesController = TextEditingController();

  List<PatientData> _femalePatients = [];
  List<PatientData> _malePatients = [];
  String? _selectedPatientId;
  String? _selectedSirePatientId;
  String _cycleType = 'breeding_tracking';
  String _status = 'monitoring';
  String? _breedingMethod;
  DateTime? _inseminationDate;
  DateTime? _expectedDeliveryDate;
  bool _saving = false;

  bool get _isEdit => widget.initialCase != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialCase;
    if (initial != null) {
      _selectedPatientId = initial.patientId;
      _titleController.text = initial.title ?? '';
      _cycleType = initial.cycleType;
      _status = initial.status;
      _breedingMethod = initial.breedingMethod;
      _selectedSirePatientId = initial.sirePatientId;
      _sireNameController.text = initial.sireName ?? '';
      _inseminationDate = initial.inseminationDate;
      _expectedDeliveryDate = initial.expectedDeliveryDate;
      _notesController.text = initial.notes ?? '';
    } else {
      _selectedPatientId = widget.preselectedPatientId;
    }
    _loadPatients();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _sireNameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _loadPatients() async {
    final females = await widget.repository.getPatients(femalesOnly: true);
    final males = await widget.repository.getPatients(malesOnly: true);
    if (mounted) {
      setState(() {
        _femalePatients = females;
        _malePatients = males;
      });
    }
  }

  Future<void> _pickDate(bool isInsemination) async {
    final initial = isInsemination ? (_inseminationDate ?? DateTime.now()) : (_expectedDeliveryDate ?? DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() {
        if (isInsemination) {
          _inseminationDate = picked;
        } else {
          _expectedDeliveryDate = picked;
        }
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_isEdit && (_selectedPatientId == null || _selectedPatientId!.isEmpty)) return;

    setState(() => _saving = true);
    try {
      if (_isEdit) {
        await widget.repository.updateCase(
          caseId: widget.initialCase!.id,
          title: _titleController.text.trim().isEmpty ? null : _titleController.text.trim(),
          cycleType: _cycleType,
          status: _status,
          breedingMethod: _breedingMethod,
          sirePatientId: _selectedSirePatientId,
          sireName: _sireNameController.text.trim().isEmpty ? null : _sireNameController.text.trim(),
          inseminationDate: _inseminationDate,
          expectedDeliveryDate: _expectedDeliveryDate,
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
        );
        if (mounted) Navigator.of(context).pop(true);
      } else {
        final created = await widget.repository.createCase(
          patientId: _selectedPatientId!,
          title: _titleController.text.trim().isEmpty ? null : _titleController.text.trim(),
          cycleType: _cycleType,
          status: _status,
          breedingMethod: _breedingMethod,
          sirePatientId: _selectedSirePatientId,
          sireName: _sireNameController.text.trim().isEmpty ? null : _sireNameController.text.trim(),
          inseminationDate: _inseminationDate,
          expectedDeliveryDate: _expectedDeliveryDate,
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
        );
        if (mounted) {
          await Navigator.of(context).pushReplacement<void, void>(
            MaterialPageRoute<void>(
              builder: (_) => ReproductiveCaseDetailScreen(
                caseId: created.id,
                repository: widget.repository,
              ),
            ),
          );
        }
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceWhite,
        elevation: 0,
        title: Text(
          _isEdit ? l10n.editReproductiveCase : l10n.newReproductiveCase,
          style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w800),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (!_isEdit) ...[
              DropdownButtonFormField<String>(
                initialValue: _femalePatients.any((p) => p.id == _selectedPatientId) ? _selectedPatientId : null,
                decoration: InputDecoration(
                  labelText: l10n.reproSelectFemalePatient,
                  filled: true,
                  fillColor: AppColors.surfaceWhite,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                items: _femalePatients
                    .map((p) => DropdownMenuItem(value: p.id, child: Text('${p.nameOrTag} (${p.species})')))
                    .toList(),
                onChanged: (v) => setState(() => _selectedPatientId = v),
                validator: (v) => (v == null || v.isEmpty) ? l10n.reproSelectFemalePatient : null,
              ),
              const SizedBox(height: 12),
            ],
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: l10n.reproductive,
                filled: true,
                fillColor: AppColors.surfaceWhite,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _cycleType,
              decoration: InputDecoration(
                labelText: l10n.reproCycleType,
                filled: true,
                fillColor: AppColors.surfaceWhite,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: ReproductiveOptions.cycleTypes
                  .map((o) => DropdownMenuItem(value: o.value, child: Text(o.label(l10n))))
                  .toList(),
              onChanged: (v) => setState(() => _cycleType = v ?? 'breeding_tracking'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _status,
              decoration: InputDecoration(
                labelText: l10n.reproStatus,
                filled: true,
                fillColor: AppColors.surfaceWhite,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: ReproductiveOptions.caseStatuses
                  .map((o) => DropdownMenuItem(value: o.value, child: Text(o.label(l10n))))
                  .toList(),
              onChanged: (v) => setState(() => _status = v ?? 'monitoring'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String?>(
              initialValue: _breedingMethod,
              decoration: InputDecoration(
                labelText: l10n.reproBreedingMethod,
                filled: true,
                fillColor: AppColors.surfaceWhite,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: [
                const DropdownMenuItem<String?>(value: null, child: Text('—')),
                ...ReproductiveOptions.breedingMethods
                    .map((o) => DropdownMenuItem<String?>(value: o.value, child: Text(o.label(l10n)))),
              ],
              onChanged: (v) => setState(() => _breedingMethod = v),
            ),
            const SizedBox(height: 12),
            if (_malePatients.isNotEmpty) ...[
              DropdownButtonFormField<String?>(
                initialValue: _malePatients.any((p) => p.id == _selectedSirePatientId) ? _selectedSirePatientId : null,
                decoration: InputDecoration(
                  labelText: l10n.reproSireLabel,
                  filled: true,
                  fillColor: AppColors.surfaceWhite,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                items: [
                  const DropdownMenuItem<String?>(value: null, child: Text('—')),
                  ..._malePatients.map((p) => DropdownMenuItem<String?>(value: p.id, child: Text(p.nameOrTag))),
                ],
                onChanged: (v) => setState(() => _selectedSirePatientId = v),
              ),
              const SizedBox(height: 12),
            ],
            TextFormField(
              controller: _sireNameController,
              decoration: InputDecoration(
                labelText: l10n.reproSireLabel,
                filled: true,
                fillColor: AppColors.surfaceWhite,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(true),
                    icon: const Icon(Icons.calendar_today_rounded, size: 16),
                    label: Text(
                      _inseminationDate != null
                          ? '${l10n.reproInseminationDate}: ${_inseminationDate!.toIso8601String().substring(0, 10)}'
                          : l10n.reproInseminationDate,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(false),
                    icon: const Icon(Icons.event_available_rounded, size: 16),
                    label: Text(
                      _expectedDeliveryDate != null
                          ? '${l10n.reproExpectedDeliveryDate}: ${_expectedDeliveryDate!.toIso8601String().substring(0, 10)}'
                          : l10n.reproExpectedDeliveryDate,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(l10n.reproAutoEddHint, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted)),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l10n.notesObjectiveLabel,
                filled: true,
                fillColor: AppColors.surfaceWhite,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saving ? null : _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryEmerald,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: Text(_saving ? '...' : (_isEdit ? l10n.save : l10n.newReproductiveCase)),
            ),
          ],
        ),
      ),
    );
  }
}
