import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../data/clinic_sops_repository.dart';

class ClinicSopFormScreen extends StatefulWidget {
  final String? sopId;
  final IClinicSopsRepository? repository;

  const ClinicSopFormScreen({super.key, this.sopId, this.repository});

  @override
  State<ClinicSopFormScreen> createState() => _ClinicSopFormScreenState();
}

class _ClinicSopFormScreenState extends State<ClinicSopFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();
  final _tagsCtrl = TextEditingController();
  final _speciesCtrl = TextEditingController();
  final _bodyCtrl = TextEditingController();
  final _purposeCtrl = TextEditingController();
  final _scopeCtrl = TextEditingController();
  final _safetyCtrl = TextEditingController();
  final _regulatoryCtrl = TextEditingController();
  final _recordsCtrl = TextEditingController();
  final _monitoringCtrl = TextEditingController();
  final _complianceCtrl = TextEditingController();
  final _effectiveDateCtrl = TextEditingController();
  final _reviewDateCtrl = TextEditingController();
  final _expirationDateCtrl = TextEditingController();
  final _changeSummaryCtrl = TextEditingController();

  ClinicSopType _type = ClinicSopType.sop;
  ClinicSopCategory _category = ClinicSopCategory.general;
  ClinicSopStatus _status = ClinicSopStatus.draft;
  bool _isPinned = false;
  String? _responsiblePersonId;
  String _versionBump = 'none';
  bool _showAdvanced = false;
  bool _isLoading = false;
  bool _isSaving = false;

  final List<_EditableStep> _steps = [];
  final List<_EditableRole> _roles = [];
  final List<_EditableChecklist> _checklists = [];

  bool get _isEdit => widget.sopId != null;

  IClinicSopsRepository get _repo =>
      widget.repository ?? RepositoryProvider.of<IClinicSopsRepository>(context);

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      _isLoading = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadExisting());
    }
  }

  Future<void> _loadExisting() async {
    try {
      final sop = await _repo.fetchSopDetail(widget.sopId!);
      if (!mounted) return;
      setState(() {
        _type = sop.type;
        _category = sop.category;
        _status = sop.status;
        _isPinned = sop.isPinned;
        _titleCtrl.text = sop.title;
        _codeCtrl.text = sop.code ?? '';
        _tagsCtrl.text = sop.tags.join(', ');
        _speciesCtrl.text = sop.applicableSpecies.join(', ');
        _bodyCtrl.text = sop.body ?? '';
        _purposeCtrl.text = sop.purpose ?? '';
        _scopeCtrl.text = sop.scope ?? '';
        _safetyCtrl.text = sop.patientSafetyNotes ?? '';
        _regulatoryCtrl.text = sop.regulatoryReferences ?? '';
        _recordsCtrl.text = sop.recordsDocumentation ?? '';
        _monitoringCtrl.text = sop.monitoringReview ?? '';
        _complianceCtrl.text = sop.compliance ?? '';
        _effectiveDateCtrl.text = sop.effectiveDate ?? '';
        _reviewDateCtrl.text = sop.reviewDate ?? '';
        _expirationDateCtrl.text = sop.expirationDate ?? '';
        _responsiblePersonId = sop.responsiblePersonId;
        for (final s in sop.procedureSteps) {
          _steps.add(_EditableStep(phase: s.phase, description: s.description));
        }
        for (final r in sop.rolesResponsibilities) {
          _roles.add(_EditableRole(title: r.title, responsibility: r.responsibility));
        }
        for (final c in sop.formsChecklists) {
          _checklists.add(_EditableChecklist(title: c.title, notes: c.notes));
        }
        _showAdvanced = _roles.isNotEmpty ||
            _checklists.isNotEmpty ||
            _regulatoryCtrl.text.isNotEmpty ||
            _recordsCtrl.text.isNotEmpty ||
            _monitoringCtrl.text.isNotEmpty ||
            _complianceCtrl.text.isNotEmpty;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _codeCtrl.dispose();
    _tagsCtrl.dispose();
    _speciesCtrl.dispose();
    _bodyCtrl.dispose();
    _purposeCtrl.dispose();
    _scopeCtrl.dispose();
    _safetyCtrl.dispose();
    _regulatoryCtrl.dispose();
    _recordsCtrl.dispose();
    _monitoringCtrl.dispose();
    _complianceCtrl.dispose();
    _effectiveDateCtrl.dispose();
    _reviewDateCtrl.dispose();
    _expirationDateCtrl.dispose();
    _changeSummaryCtrl.dispose();
    for (final s in _steps) {
      s.dispose();
    }
    for (final r in _roles) {
      r.dispose();
    }
    for (final c in _checklists) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate(TextEditingController ctrl) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      ctrl.text = picked.toIso8601String().split('T').first;
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final tags = _tagsCtrl.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    final species = _speciesCtrl.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final input = ClinicSopInput(
      type: _type,
      title: _titleCtrl.text,
      code: _codeCtrl.text,
      category: _category,
      status: _status,
      isPinned: _isPinned,
      tags: tags,
      applicableSpecies: species,
      body: _bodyCtrl.text,
      purpose: _purposeCtrl.text,
      scope: _scopeCtrl.text,
      procedureSteps: [
        for (int i = 0; i < _steps.length; i++)
          SopProcedureStep(
            stepNumber: i + 1,
            phase: _steps[i].phaseCtrl.text,
            description: _steps[i].descCtrl.text,
          ),
      ],
      rolesResponsibilities: _roles
          .map((r) => SopRoleResponsibility(
                title: r.titleCtrl.text,
                responsibility: r.respCtrl.text,
              ))
          .toList(),
      formsChecklists: _checklists
          .map((c) => SopFormChecklist(
                title: c.titleCtrl.text,
                notes: c.notesCtrl.text,
              ))
          .toList(),
      patientSafetyNotes: _safetyCtrl.text,
      regulatoryReferences: _regulatoryCtrl.text,
      recordsDocumentation: _recordsCtrl.text,
      monitoringReview: _monitoringCtrl.text,
      compliance: _complianceCtrl.text,
      effectiveDate: _effectiveDateCtrl.text,
      reviewDate: _reviewDateCtrl.text,
      expirationDate: _expirationDateCtrl.text,
      responsiblePersonId: _responsiblePersonId,
      versionBump: _isEdit ? _versionBump : 'none',
      changeSummary: _changeSummaryCtrl.text,
    );

    try {
      if (_isEdit) {
        await _repo.updateSop(widget.sopId!, input);
      } else {
        await _repo.createSop(input);
      }
      if (!mounted) return;
      context.pop(true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
      setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceWhite,
        elevation: 0.5,
        title: Text(
          _isEdit ? l10n.sopEditDocument : l10n.sopNewDocument,
          style: AppTextStyles.titleLarge.copyWith(color: AppColors.textCharcoal),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 36),
                children: [
                  SegmentedButton<ClinicSopType>(
                    segments: [
                      ButtonSegment(
                        value: ClinicSopType.sop,
                        label: Text(l10n.sopTypeSops),
                      ),
                      ButtonSegment(
                        value: ClinicSopType.generalInstruction,
                        label: Text(l10n.sopTypeInstructionBadge),
                      ),
                    ],
                    selected: {_type},
                    onSelectionChanged: (sel) =>
                        setState(() => _type = sel.first),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _titleCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.sopTitleLabel,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? l10n.requiredField : null,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _codeCtrl,
                          decoration: InputDecoration(
                            labelText: l10n.sopCodeLabel,
                            border: const OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<ClinicSopStatus>(
                          initialValue: _status,
                          decoration: InputDecoration(
                            labelText: l10n.sopStatusLabel,
                            border: const OutlineInputBorder(),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: ClinicSopStatus.draft,
                              child: Text(l10n.sopStatusDraft),
                            ),
                            DropdownMenuItem(
                              value: ClinicSopStatus.active,
                              child: Text(l10n.sopStatusActive),
                            ),
                            DropdownMenuItem(
                              value: ClinicSopStatus.archived,
                              child: Text(l10n.sopStatusArchived),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) setState(() => _status = v);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<ClinicSopCategory>(
                          initialValue: _category,
                          decoration: InputDecoration(
                            labelText: l10n.sopCategoryLabel,
                            border: const OutlineInputBorder(),
                          ),
                          items: ClinicSopCategory.values
                              .map((c) => DropdownMenuItem(
                                    value: c,
                                    child: Text(_categoryLabel(context, c)),
                                  ))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _category = v);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _reviewDateCtrl,
                          readOnly: true,
                          onTap: () => _pickDate(_reviewDateCtrl),
                          decoration: InputDecoration(
                            labelText: l10n.sopReviewDate,
                            suffixIcon: const Icon(Icons.calendar_today, size: 18),
                            border: const OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _effectiveDateCtrl,
                          readOnly: true,
                          onTap: () => _pickDate(_effectiveDateCtrl),
                          decoration: InputDecoration(
                            labelText: l10n.sopEffectiveDate,
                            suffixIcon: const Icon(Icons.calendar_today, size: 18),
                            border: const OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _expirationDateCtrl,
                          readOnly: true,
                          onTap: () => _pickDate(_expirationDateCtrl),
                          decoration: InputDecoration(
                            labelText: l10n.sopExpirationDate,
                            suffixIcon: const Icon(Icons.calendar_today, size: 18),
                            border: const OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _tagsCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.sopTagsLabel,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _speciesCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.sopApplicableSpecies,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.sopPinToTop),
                    value: _isPinned,
                    onChanged: (v) => setState(() => _isPinned = v),
                  ),
                  const SizedBox(height: 8),
                  if (_type == ClinicSopType.generalInstruction)
                    TextFormField(
                      controller: _bodyCtrl,
                      maxLines: 6,
                      decoration: InputDecoration(
                        labelText: l10n.sopInstructionDetails,
                        border: const OutlineInputBorder(),
                      ),
                    )
                  else ...[
                    TextFormField(
                      controller: _purposeCtrl,
                      maxLines: 2,
                      decoration: InputDecoration(
                        labelText: l10n.sopPurpose,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _scopeCtrl,
                      maxLines: 2,
                      decoration: InputDecoration(
                        labelText: l10n.sopScope,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.sopProcedureSteps,
                          style: AppTextStyles.titleSmall,
                        ),
                        TextButton.icon(
                          onPressed: () =>
                              setState(() => _steps.add(_EditableStep())),
                          icon: const Icon(Icons.add),
                          label: Text(l10n.sopAddStep),
                        ),
                      ],
                    ),
                    for (int i = 0; i < _steps.length; i++) ...[
                      Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Text('#${i + 1}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  const Spacer(),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline,
                                        color: AppColors.badgeCriticalRoseText),
                                    onPressed: () => setState(() {
                                      _steps.removeAt(i).dispose();
                                    }),
                                  ),
                                ],
                              ),
                              TextFormField(
                                controller: _steps[i].phaseCtrl,
                                decoration: InputDecoration(
                                  labelText: l10n.sopStepPhase,
                                  isDense: true,
                                  border: const OutlineInputBorder(),
                                ),
                                validator: (v) => (v == null || v.trim().isEmpty)
                                    ? l10n.requiredField
                                    : null,
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _steps[i].descCtrl,
                                maxLines: 2,
                                decoration: InputDecoration(
                                  labelText: l10n.sopStepDescription,
                                  isDense: true,
                                  border: const OutlineInputBorder(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _safetyCtrl,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: l10n.sopSafetyNotes,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ExpansionTile(
                      initiallyExpanded: _showAdvanced,
                      title: Text(l10n.sopAdvancedSections),
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l10n.sopRolesResponsibilities,
                              style: AppTextStyles.titleSmall,
                            ),
                            TextButton.icon(
                              onPressed: () =>
                                  setState(() => _roles.add(_EditableRole())),
                              icon: const Icon(Icons.add),
                              label: Text(l10n.sopAddRole),
                            ),
                          ],
                        ),
                        for (int i = 0; i < _roles.length; i++) ...[
                          Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: TextFormField(
                                          controller: _roles[i].titleCtrl,
                                          decoration: InputDecoration(
                                            labelText: l10n.sopRoleTitle,
                                            isDense: true,
                                            border: const OutlineInputBorder(),
                                          ),
                                          validator: (v) =>
                                              (v == null || v.trim().isEmpty)
                                                  ? l10n.requiredField
                                                  : null,
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete_outline,
                                            color: AppColors
                                                .badgeCriticalRoseText),
                                        onPressed: () => setState(() {
                                          _roles.removeAt(i).dispose();
                                        }),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: _roles[i].respCtrl,
                                    decoration: InputDecoration(
                                      labelText: l10n.sopRoleResponsibility,
                                      isDense: true,
                                      border: const OutlineInputBorder(),
                                    ),
                                    validator: (v) =>
                                        (v == null || v.trim().isEmpty)
                                            ? l10n.requiredField
                                            : null,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l10n.sopFormsChecklists,
                              style: AppTextStyles.titleSmall,
                            ),
                            TextButton.icon(
                              onPressed: () => setState(
                                  () => _checklists.add(_EditableChecklist())),
                              icon: const Icon(Icons.add),
                              label: Text(l10n.sopAddChecklistItem),
                            ),
                          ],
                        ),
                        for (int i = 0; i < _checklists.length; i++) ...[
                          Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: TextFormField(
                                          controller: _checklists[i].titleCtrl,
                                          decoration: InputDecoration(
                                            labelText: l10n.sopChecklistTitle,
                                            isDense: true,
                                            border: const OutlineInputBorder(),
                                          ),
                                          validator: (v) =>
                                              (v == null || v.trim().isEmpty)
                                                  ? l10n.requiredField
                                                  : null,
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete_outline,
                                            color: AppColors
                                                .badgeCriticalRoseText),
                                        onPressed: () => setState(() {
                                          _checklists.removeAt(i).dispose();
                                        }),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: _checklists[i].notesCtrl,
                                    decoration: InputDecoration(
                                      labelText: l10n.sopChecklistNotes,
                                      isDense: true,
                                      border: const OutlineInputBorder(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _regulatoryCtrl,
                          maxLines: 2,
                          decoration: InputDecoration(
                            labelText: l10n.sopRegulatoryReferences,
                            border: const OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _recordsCtrl,
                          maxLines: 2,
                          decoration: InputDecoration(
                            labelText: l10n.sopRecordsDocumentation,
                            border: const OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _monitoringCtrl,
                          maxLines: 2,
                          decoration: InputDecoration(
                            labelText: l10n.sopMonitoringReview,
                            border: const OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _complianceCtrl,
                          maxLines: 2,
                          decoration: InputDecoration(
                            labelText: l10n.sopCompliance,
                            border: const OutlineInputBorder(),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (_isEdit) ...[
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _versionBump,
                      decoration: InputDecoration(
                        labelText: l10n.sopVersioning,
                        border: const OutlineInputBorder(),
                      ),
                      items: [
                        DropdownMenuItem(
                            value: 'none', child: Text(l10n.sopKeepVersion)),
                        DropdownMenuItem(
                            value: 'minor', child: Text(l10n.sopMinorBump)),
                        DropdownMenuItem(
                            value: 'major', child: Text(l10n.sopMajorBump)),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _versionBump = v);
                      },
                    ),
                    if (_versionBump != 'none') ...[
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _changeSummaryCtrl,
                        decoration: InputDecoration(
                          labelText: l10n.sopChangeSummary,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ],
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryEmerald,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _isSaving ? null : _save,
                      child: _isSaving
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(l10n.save),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  String _categoryLabel(BuildContext context, ClinicSopCategory cat) {
    final l10n = context.l10n;
    return switch (cat) {
      ClinicSopCategory.clinical => l10n.sopCatClinical,
      ClinicSopCategory.surgery => l10n.sopCatSurgery,
      ClinicSopCategory.emergency => l10n.sopCatEmergency,
      ClinicSopCategory.hygiene => l10n.sopCatHygiene,
      ClinicSopCategory.pharmacy => l10n.sopCatPharmacy,
      ClinicSopCategory.reception => l10n.sopCatReception,
      ClinicSopCategory.laboratory => l10n.sopCatLaboratory,
      ClinicSopCategory.administrative => l10n.sopCatAdministrative,
      ClinicSopCategory.general => l10n.sopCatGeneral,
    };
  }
}

class _EditableStep {
  final TextEditingController phaseCtrl;
  final TextEditingController descCtrl;

  _EditableStep({String phase = '', String description = ''})
      : phaseCtrl = TextEditingController(text: phase),
        descCtrl = TextEditingController(text: description);

  void dispose() {
    phaseCtrl.dispose();
    descCtrl.dispose();
  }
}

class _EditableRole {
  final TextEditingController titleCtrl;
  final TextEditingController respCtrl;

  _EditableRole({String title = '', String responsibility = ''})
      : titleCtrl = TextEditingController(text: title),
        respCtrl = TextEditingController(text: responsibility);

  void dispose() {
    titleCtrl.dispose();
    respCtrl.dispose();
  }
}

class _EditableChecklist {
  final TextEditingController titleCtrl;
  final TextEditingController notesCtrl;

  _EditableChecklist({String title = '', String notes = ''})
      : titleCtrl = TextEditingController(text: title),
        notesCtrl = TextEditingController(text: notes);

  void dispose() {
    titleCtrl.dispose();
    notesCtrl.dispose();
  }
}
