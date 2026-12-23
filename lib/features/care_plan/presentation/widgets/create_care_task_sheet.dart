import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../database/app_database.dart';
import '../../../../database/daos/care_plan_dao.dart';
import '../../../clinical_cases/domain/entities/case_entity.dart';
import '../../../clinical_cases/domain/repositories/case_repository.dart';
import '../../data/care_plan_repository.dart';

class CreateCareTaskSheet extends StatefulWidget {
  final String? caseId;
  final String? patientId;
  final String? initialDate;

  const CreateCareTaskSheet({
    super.key,
    this.caseId,
    this.patientId,
    this.initialDate,
  });

  static Future<bool?> show(
    BuildContext context, {
    String? caseId,
    String? patientId,
    String? initialDate,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => CreateCareTaskSheet(
        caseId: caseId,
        patientId: patientId,
        initialDate: initialDate,
      ),
    );
  }

  @override
  State<CreateCareTaskSheet> createState() => _CreateCareTaskSheetState();
}

class _CreateCareTaskSheetState extends State<CreateCareTaskSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _priceController = TextEditingController(text: '0.00');
  final _notesController = TextEditingController();

  String? _selectedCaseId;
  String? _selectedPatientId;
  String? _selectedServiceId;
  String _category = 'other';
  String _recurrence = 'once';
  int _occurrences = 3;
  late DateTime _dueDate;
  TimeOfDay? _dueTime;
  bool _saving = false;

  static const _categories = [
    'wound_care',
    'clinical_check',
    'follow_up',
    'surgery',
    'suture_removal',
    'lab_sample',
    'imaging',
    'vaccination',
    'other',
  ];

  static const _recurrences = [
    'once',
    'daily',
    'every_2_days',
    'every_3_days',
    'weekly',
  ];

  @override
  void initState() {
    super.initState();
    _selectedCaseId = widget.caseId;
    _selectedPatientId = widget.patientId;
    _dueDate = widget.initialDate != null && widget.initialDate!.isNotEmpty
        ? CarePlanDao.parseDateYmd(widget.initialDate!)
        : DateTime.now();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _categoryLabel(BuildContext context, String category) {
    final l10n = context.l10n;
    switch (category) {
      case 'wound_care':
        return l10n.careCategoryWoundCare;
      case 'clinical_check':
        return l10n.careCategoryClinicalCheck;
      case 'follow_up':
        return l10n.careCategoryFollowUp;
      case 'surgery':
        return l10n.careCategorySurgery;
      case 'suture_removal':
        return l10n.careCategorySutureRemoval;
      case 'lab_sample':
        return l10n.careCategoryLabSample;
      case 'imaging':
        return l10n.careCategoryImaging;
      case 'vaccination':
        return l10n.careCategoryVaccination;
      default:
        return l10n.careCategoryOther;
    }
  }

  String _recurrenceLabel(BuildContext context, String recurrence) {
    final l10n = context.l10n;
    switch (recurrence) {
      case 'daily':
        return l10n.recurrenceDaily;
      case 'every_2_days':
        return l10n.recurrenceEvery2Days;
      case 'every_3_days':
        return l10n.recurrenceEvery3Days;
      case 'weekly':
        return l10n.recurrenceWeekly;
      default:
        return l10n.recurrenceOnce;
    }
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      setState(() => _dueDate = picked);
    }
  }

  Future<void> _pickDueTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _dueTime ?? const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked != null && mounted) {
      setState(() => _dueTime = picked);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCaseId == null || _selectedPatientId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.selectCaseRequired)),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      final repo = context.read<ICarePlanRepository>();
      final dueTimeStr = _dueTime != null
          ? '${_dueTime!.hour.toString().padLeft(2, '0')}:${_dueTime!.minute.toString().padLeft(2, '0')}'
          : null;
      final price = double.tryParse(_priceController.text.trim()) ?? 0.0;

      await repo.createTasks(
        caseId: _selectedCaseId!,
        patientId: _selectedPatientId!,
        title: _titleController.text.trim(),
        clinicServiceId: _selectedServiceId,
        category: _category,
        dueDate: CarePlanDao.formatDateYmd(_dueDate),
        dueTime: dueTimeStr,
        unitPrice: price,
        recurrence: _recurrence,
        occurrences: _recurrence == 'once' ? 1 : _occurrences,
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
      );

      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final careRepo = context.read<ICarePlanRepository>();
    final caseRepo =
        widget.caseId == null ? context.read<ICaseRepository>() : null;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.borderWarm,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(l10n.scheduleCareTask, style: AppTextStyles.titleLarge),
              const SizedBox(height: 16),
              if (caseRepo != null) ...[
                StreamBuilder<List<CaseSummaryEntity>>(
                  stream: caseRepo.watchCases(),
                  builder: (context, snapshot) {
                    final activeCases = (snapshot.data ?? [])
                        .where((c) =>
                            c.status != 'closed' &&
                            c.status != 'discharged')
                        .toList();
                    return DropdownButtonFormField<String>(
                      initialValue: _selectedCaseId,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.clinicalCaseLabel,
                        border: const OutlineInputBorder(),
                      ),
                      items: activeCases.map((c) {
                        return DropdownMenuItem(
                          value: c.id,
                          child: Text(
                            '${c.caseNumber} • ${c.patientName} (${c.chiefComplaint})',
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val == null) return;
                        final chosen =
                            activeCases.firstWhere((c) => c.id == val);
                        setState(() {
                          _selectedCaseId = chosen.id;
                          _selectedPatientId = chosen.patientId;
                        });
                      },
                    );
                  },
                ),
                const SizedBox(height: 12),
              ],
              StreamBuilder<List<ClinicServiceData>>(
                stream: careRepo.watchActiveServices(),
                builder: (context, snapshot) {
                  final services = snapshot.data ?? [];
                  return DropdownButtonFormField<String?>(
                    initialValue: _selectedServiceId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.clinicServiceOptional,
                      border: const OutlineInputBorder(),
                    ),
                    items: [
                      DropdownMenuItem<String?>(
                        value: null,
                        child: Text(l10n.customTaskManual),
                      ),
                      ...services.map((s) {
                        return DropdownMenuItem<String?>(
                          value: s.id,
                          child: Text(
                            '${s.name} (${s.defaultPrice.toStringAsFixed(2)})',
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }),
                    ],
                    onChanged: (val) {
                      setState(() {
                        _selectedServiceId = val;
                        if (val != null) {
                          final svc = services.firstWhere((s) => s.id == val);
                          _titleController.text = svc.name;
                          if (_categories.contains(svc.category)) {
                            _category = svc.category;
                          } else {
                            _category = 'other';
                          }
                          _priceController.text =
                              svc.defaultPrice.toStringAsFixed(2);
                        }
                      });
                    },
                  );
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: l10n.careTaskTitle,
                  border: const OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.requiredField : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _category,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.categoryLabel,
                        border: const OutlineInputBorder(),
                      ),
                      items: _categories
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
                  SizedBox(
                    width: 120,
                    child: TextFormField(
                      controller: _priceController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: l10n.priceLabel,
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
                    child: OutlinedButton.icon(
                      onPressed: _pickDueDate,
                      icon: const Icon(Icons.calendar_today_outlined, size: 18),
                      label: Text(CarePlanDao.formatDateYmd(_dueDate)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickDueTime,
                      icon: const Icon(Icons.access_time_outlined, size: 18),
                      label: Text(
                        _dueTime != null
                            ? _dueTime!.format(context)
                            : l10n.optionalTime,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _recurrence,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.recurrenceLabel,
                        border: const OutlineInputBorder(),
                      ),
                      items: _recurrences
                          .map((r) => DropdownMenuItem(
                                value: r,
                                child: Text(_recurrenceLabel(context, r)),
                              ))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _recurrence = v);
                      },
                    ),
                  ),
                  if (_recurrence != 'once') ...[
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 110,
                      child: DropdownButtonFormField<int>(
                        initialValue: _occurrences,
                        decoration: InputDecoration(
                          labelText: l10n.occurrencesLabel,
                          border: const OutlineInputBorder(),
                        ),
                        items: List.generate(14, (i) => i + 2)
                            .map((n) => DropdownMenuItem(
                                  value: n,
                                  child: Text('$n'),
                                ))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _occurrences = v);
                        },
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: l10n.notesOptional,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _saving ? null : _submit,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primaryEmerald,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: _saving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(l10n.scheduleCareTask),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
