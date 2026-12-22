import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:printing/printing.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../database/app_database.dart';
import '../../../../database/daos/reproductive_dao.dart';
import '../../domain/repositories/reproductive_repository.dart';
import '../reproductive_options.dart';
import 'create_reproductive_case_screen.dart';

class ReproductiveCaseDetailScreen extends StatefulWidget {
  final String caseId;
  final IReproductiveRepository repository;

  const ReproductiveCaseDetailScreen({
    super.key,
    required this.caseId,
    required this.repository,
  });

  @override
  State<ReproductiveCaseDetailScreen> createState() => _ReproductiveCaseDetailScreenState();
}

class _ReproductiveCaseDetailScreenState extends State<ReproductiveCaseDetailScreen> {
  String? _activeVisitId;
  bool _creatingNewVisit = false;
  bool _showProgression = false;
  bool _savingVisit = false;

  final _rightOvaryCtrl = TextEditingController();
  final _leftOvaryCtrl = TextEditingController();
  final _uterusCtrl = TextEditingController();
  final _medNotesCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  DateTime _visitDate = DateTime.now();
  DateTime? _nextVisitDate;
  String? _pregnancyCheck;
  String? _uterineEdema;
  String? _uterineTone;
  List<String> _cervix = [];
  List<String> _advice = [];

  @override
  void dispose() {
    _rightOvaryCtrl.dispose();
    _leftOvaryCtrl.dispose();
    _uterusCtrl.dispose();
    _medNotesCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  List<String> _decodeList(String? raw) {
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) return decoded.map((e) => e.toString()).toList();
    } catch (_) {}
    return [];
  }

  void _populateFromVisit(ReproductiveVisitData v) {
    _visitDate = v.visitDate;
    _nextVisitDate = v.nextVisitDate;
    _pregnancyCheck = v.pregnancyCheck;
    _rightOvaryCtrl.text = v.rightOvary ?? '';
    _leftOvaryCtrl.text = v.leftOvary ?? '';
    _uterineEdema = v.uterineEdema;
    _cervix = _decodeList(v.cervix);
    _uterineTone = v.uterineTone;
    _uterusCtrl.text = v.uterus ?? '';
    _advice = _decodeList(v.inseminationTimeAdvice);
    _medNotesCtrl.text = v.medicationsNotes ?? '';
    _notesCtrl.text = v.notes ?? '';
  }

  void _resetForNewVisit(ReproductiveVisitData? lastVisit) {
    _visitDate = lastVisit?.nextVisitDate ?? DateTime.now();
    _nextVisitDate = null;
    _pregnancyCheck = null;
    _rightOvaryCtrl.clear();
    _leftOvaryCtrl.clear();
    _uterineEdema = null;
    _cervix = [];
    _uterineTone = null;
    _uterusCtrl.clear();
    _advice = [];
    _medNotesCtrl.clear();
    _notesCtrl.clear();
  }

  void _appendChip(TextEditingController ctrl, String chip) {
    final current = ctrl.text.trim();
    ctrl.text = current.isEmpty ? chip : '$current, $chip';
  }

  Future<void> _saveVisit(ReproductiveCaseDetailBundle bundle) async {
    setState(() => _savingVisit = true);
    try {
      if (_creatingNewVisit || _activeVisitId == null) {
        final created = await widget.repository.createVisit(
          reproductiveCaseId: widget.caseId,
          visitDate: _visitDate,
          pregnancyCheck: _pregnancyCheck,
          rightOvary: _rightOvaryCtrl.text.trim().isEmpty ? null : _rightOvaryCtrl.text.trim(),
          leftOvary: _leftOvaryCtrl.text.trim().isEmpty ? null : _leftOvaryCtrl.text.trim(),
          uterineEdema: _uterineEdema,
          cervix: _cervix,
          uterineTone: _uterineTone,
          uterus: _uterusCtrl.text.trim().isEmpty ? null : _uterusCtrl.text.trim(),
          inseminationTimeAdvice: _advice,
          medicationsNotes: _medNotesCtrl.text.trim().isEmpty ? null : _medNotesCtrl.text.trim(),
          notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
          nextVisitDate: _nextVisitDate,
        );
        if (mounted) {
          setState(() {
            _creatingNewVisit = false;
            _activeVisitId = created.id;
          });
        }
      } else {
        await widget.repository.updateVisit(
          visitId: _activeVisitId!,
          visitDate: _visitDate,
          pregnancyCheck: _pregnancyCheck,
          rightOvary: _rightOvaryCtrl.text.trim().isEmpty ? null : _rightOvaryCtrl.text.trim(),
          leftOvary: _leftOvaryCtrl.text.trim().isEmpty ? null : _leftOvaryCtrl.text.trim(),
          uterineEdema: _uterineEdema,
          cervix: _cervix,
          uterineTone: _uterineTone,
          uterus: _uterusCtrl.text.trim().isEmpty ? null : _uterusCtrl.text.trim(),
          inseminationTimeAdvice: _advice,
          medicationsNotes: _medNotesCtrl.text.trim().isEmpty ? null : _medNotesCtrl.text.trim(),
          notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
          nextVisitDate: _nextVisitDate,
        );
      }
    } finally {
      if (mounted) setState(() => _savingVisit = false);
    }
  }

  Future<void> _exportPdf() async {
    final bytes = await widget.repository.downloadCasePdf(widget.caseId);
    if (bytes != null && mounted) {
      await Printing.sharePdf(bytes: bytes, filename: 'reproductive-${widget.caseId}.pdf');
    }
  }

  Future<void> _pickAndUploadUltrasound(String visitId) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (picked == null) return;
    await widget.repository.uploadUltrasound(visitId: visitId, localFilePath: picked.path);
  }

  Future<void> _showDoseSheet(ReproductiveCaseDetailBundle bundle, ReproductiveVisitData visit) async {
    final products = await widget.repository.getAvailableProducts();
    if (!mounted) return;
    final l10n = context.l10n;
    InventoryProductData? selectedProduct = products.isNotEmpty ? products.first : null;
    final qtyCtrl = TextEditingController();
    final routeCtrl = TextEditingController(text: 'IM');
    final noteCtrl = TextEditingController();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(ctx).viewInsets.bottom + 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.reproAdministerDose, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              if (products.isNotEmpty)
                DropdownButtonFormField<InventoryProductData>(
                  initialValue: selectedProduct,
                  items: products.map((p) => DropdownMenuItem(value: p, child: Text('${p.name} (${p.baseUnit})'))).toList(),
                  onChanged: (v) => setSheetState(() => selectedProduct = v),
                ),
              const SizedBox(height: 8),
              TextField(controller: qtyCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Dose')),
              const SizedBox(height: 8),
              TextField(controller: routeCtrl, decoration: const InputDecoration(labelText: 'Route')),
              const SizedBox(height: 8),
              TextField(controller: noteCtrl, decoration: InputDecoration(labelText: l10n.notesObjectiveLabel)),
              const SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryEmerald, foregroundColor: Colors.white),
                onPressed: () async {
                  if (qtyCtrl.text.trim().isEmpty) return;
                  await widget.repository.recordDose(
                    reproductiveCaseId: bundle.reproductiveCase.id,
                    reproductiveVisitId: visit.id,
                    patientId: bundle.patient.id,
                    productId: selectedProduct?.id,
                    medicineName: selectedProduct?.name ?? 'Medication',
                    doseQuantity: qtyCtrl.text.trim(),
                    unit: selectedProduct?.baseUnit ?? 'ml',
                    route: routeCtrl.text.trim(),
                    clinicalNotes: noteCtrl.text.trim().isEmpty ? null : noteCtrl.text.trim(),
                  );
                  if (ctx.mounted) Navigator.of(ctx).pop();
                },
                child: Text(l10n.reproAdministerDose),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return StreamBuilder<ReproductiveCaseDetailBundle?>(
      stream: widget.repository.watchCaseDetail(widget.caseId),
      builder: (context, snapshot) {
        final bundle = snapshot.data;
        if (bundle == null) {
          return const Scaffold(
            backgroundColor: AppColors.backgroundCream,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final rc = bundle.reproductiveCase;
        final visits = bundle.visits;
        final hasSigned = visits.any((v) => v.isSigned);

        if (!_creatingNewVisit && _activeVisitId == null && visits.isNotEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() {
                _activeVisitId = visits.last.id;
                _populateFromVisit(visits.last);
              });
            }
          });
        } else if (visits.isEmpty && !_creatingNewVisit) {
          _creatingNewVisit = true;
        }

        final activeVisit = _creatingNewVisit
            ? null
            : visits.where((v) => v.id == _activeVisitId).firstOrNull;
        final isLocked = activeVisit?.isSigned ?? false;
        final activeDoses = activeVisit != null ? (bundle.dosesByVisit[activeVisit.id] ?? []) : <ReproductiveDoseData>[];
        final activeMedia = activeVisit != null ? (bundle.mediaByVisit[activeVisit.id] ?? []) : <MediaUploadQueueData>[];

        return Scaffold(
          backgroundColor: AppColors.backgroundCream,
          appBar: AppBar(
            backgroundColor: AppColors.surfaceWhite,
            elevation: 0,
            title: Text(rc.caseNumber, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w800)),
            actions: [
              IconButton(
                icon: const Icon(Icons.picture_as_pdf_rounded, color: AppColors.primaryEmerald),
                tooltip: l10n.reproExportPdf,
                onPressed: _exportPdf,
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(
                    builder: (_) => CreateReproductiveCaseScreen(
                      repository: widget.repository,
                      initialCase: rc,
                    ),
                  ),
                ),
              ),
              if (!hasSigned)
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppColors.badgeCriticalRoseText),
                  onPressed: () async {
                    await widget.repository.deleteCase(rc.id);
                    if (context.mounted) Navigator.of(context).pop();
                  },
                ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Summary Header Card
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borderWarm),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${bundle.patient.nameOrTag} (${bundle.patient.species}) • ${bundle.client.name}',
                      style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        Chip(label: Text(ReproductiveOptions.labelFor(l10n, ReproductiveOptions.cycleTypes, rc.cycleType))),
                        Chip(label: Text(ReproductiveOptions.labelFor(l10n, ReproductiveOptions.caseStatuses, rc.status))),
                        if (rc.expectedDeliveryDate != null)
                          Chip(
                            label: Text('${l10n.reproExpectedDeliveryDate}: ${rc.expectedDeliveryDate!.toIso8601String().substring(0, 10)}'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: () => setState(() => _showProgression = !_showProgression),
                      icon: Icon(_showProgression ? Icons.expand_less : Icons.table_chart_outlined, size: 18),
                      label: Text(l10n.reproCycleProgression),
                    ),
                    if (_showProgression && visits.isNotEmpty)
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columns: [
                            const DataColumn(label: Text('#')),
                            DataColumn(label: Text(l10n.reproRightOvary)),
                            DataColumn(label: Text(l10n.reproLeftOvary)),
                            DataColumn(label: Text(l10n.reproUterineEdema)),
                            DataColumn(label: Text(l10n.reproStatus)),
                          ],
                          rows: visits
                              .map((v) => DataRow(cells: [
                                    DataCell(Text('${v.visitNumber}')),
                                    DataCell(Text(v.rightOvary ?? '—')),
                                    DataCell(Text(v.leftOvary ?? '—')),
                                    DataCell(Text(v.uterineEdema ?? '—')),
                                    DataCell(Text(ReproductiveOptions.labelFor(l10n, ReproductiveOptions.pregnancyChecks, v.pregnancyCheck))),
                                  ]))
                              .toList(),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Horizontal Visit Tabs
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ...visits.map((v) {
                      final selected = !_creatingNewVisit && _activeVisitId == v.id;
                      return Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: ChoiceChip(
                          selected: selected,
                          label: Text(v.visitNumber == 1 ? l10n.firstVisitMain : '${l10n.reproductiveVisit} #${v.visitNumber}'),
                          avatar: v.isSigned ? const Icon(Icons.lock_rounded, size: 14) : null,
                          onSelected: (_) => setState(() {
                            _creatingNewVisit = false;
                            _activeVisitId = v.id;
                            _populateFromVisit(v);
                          }),
                        ),
                      );
                    }),
                    ActionChip(
                      label: Text('+ ${l10n.addVisit}'),
                      onPressed: () => setState(() {
                        _creatingNewVisit = true;
                        _activeVisitId = null;
                        _resetForNewVisit(visits.isNotEmpty ? visits.last : null);
                      }),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Visit Exam Form
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borderWarm),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (isLocked)
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.primaryEmerald.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          l10n.reproSignedAndLocked,
                          style: AppTextStyles.bodySmall.copyWith(color: AppColors.primaryEmerald, fontWeight: FontWeight.w800),
                        ),
                      ),
                    Text(l10n.reproCyclePregnancyCheck, style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children: ReproductiveOptions.pregnancyChecks
                          .map((o) => ChoiceChip(
                                selected: _pregnancyCheck == o.value,
                                label: Text(o.label(l10n)),
                                onSelected: isLocked ? null : (_) => setState(() => _pregnancyCheck = _pregnancyCheck == o.value ? null : o.value),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _rightOvaryCtrl,
                      enabled: !isLocked,
                      decoration: InputDecoration(labelText: l10n.reproRightOvary),
                    ),
                    if (!isLocked)
                      Wrap(
                        spacing: 6,
                        children: ReproductiveOptions.ovaryQuickChips
                            .map((c) => ActionChip(label: Text('+ $c'), onPressed: () => _appendChip(_rightOvaryCtrl, c)))
                            .toList(),
                      ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _leftOvaryCtrl,
                      enabled: !isLocked,
                      decoration: InputDecoration(labelText: l10n.reproLeftOvary),
                    ),
                    if (!isLocked)
                      Wrap(
                        spacing: 6,
                        children: ReproductiveOptions.ovaryQuickChips
                            .map((c) => ActionChip(label: Text('+ $c'), onPressed: () => _appendChip(_leftOvaryCtrl, c)))
                            .toList(),
                      ),
                    const SizedBox(height: 12),
                    Text(l10n.reproUterineEdema, style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w700)),
                    Wrap(
                      spacing: 6,
                      children: ReproductiveOptions.uterineEdemaGrades
                          .map((o) => ChoiceChip(
                                selected: _uterineEdema == o.value,
                                label: Text(o.label(l10n)),
                                onSelected: isLocked ? null : (_) => setState(() => _uterineEdema = _uterineEdema == o.value ? null : o.value),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 12),
                    Text(l10n.reproCervix, style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w700)),
                    Wrap(
                      spacing: 6,
                      children: ReproductiveOptions.cervixStates
                          .map((o) => FilterChip(
                                selected: _cervix.contains(o.value),
                                label: Text(o.label(l10n)),
                                onSelected: isLocked
                                    ? null
                                    : (sel) => setState(() => sel ? _cervix.add(o.value) : _cervix.remove(o.value)),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 12),
                    Text(l10n.reproUterineTone, style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w700)),
                    Wrap(
                      spacing: 6,
                      children: ReproductiveOptions.uterineTones
                          .map((o) => ChoiceChip(
                                selected: _uterineTone == o.value,
                                label: Text(o.label(l10n)),
                                onSelected: isLocked ? null : (_) => setState(() => _uterineTone = _uterineTone == o.value ? null : o.value),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 10),
                    TextField(controller: _uterusCtrl, enabled: !isLocked, decoration: InputDecoration(labelText: l10n.reproUterus)),
                    const SizedBox(height: 12),
                    Text(l10n.reproInseminationAdvice, style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w700)),
                    Wrap(
                      spacing: 6,
                      children: ReproductiveOptions.inseminationAdviceOptions
                          .map((o) => FilterChip(
                                selected: _advice.contains(o.value),
                                label: Text(o.label(l10n)),
                                onSelected: isLocked
                                    ? null
                                    : (sel) => setState(() => sel ? _advice.add(o.value) : _advice.remove(o.value)),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 10),
                    TextField(controller: _medNotesCtrl, enabled: !isLocked, decoration: InputDecoration(labelText: l10n.reproMedicationNotes)),
                    const SizedBox(height: 10),
                    TextField(controller: _notesCtrl, enabled: !isLocked, maxLines: 2, decoration: InputDecoration(labelText: l10n.notesObjectiveLabel)),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: isLocked
                          ? null
                          : () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: _nextVisitDate ?? DateTime.now().add(const Duration(days: 1)),
                                firstDate: DateTime(2020),
                                lastDate: DateTime(2035),
                              );
                              if (picked != null) setState(() => _nextVisitDate = picked);
                            },
                      icon: const Icon(Icons.event_rounded, size: 16),
                      label: Text(_nextVisitDate != null
                          ? '${l10n.reproNextVisit}: ${_nextVisitDate!.toIso8601String().substring(0, 10)}'
                          : l10n.reproNextVisit),
                    ),
                    if (!isLocked) ...[
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _savingVisit ? null : () => _saveVisit(bundle),
                              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryEmerald, foregroundColor: Colors.white),
                              child: Text(_savingVisit ? '...' : l10n.reproSaveVisit),
                            ),
                          ),
                          if (activeVisit != null) ...[
                            const SizedBox(width: 8),
                            OutlinedButton(
                              onPressed: () => widget.repository.signVisit(activeVisit.id),
                              child: Text(l10n.reproSignAndLock),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              if (activeVisit != null) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.borderWarm),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(l10n.reproAdministerDose, style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w800)),
                          if (!isLocked)
                            TextButton.icon(
                              onPressed: () => _showDoseSheet(bundle, activeVisit),
                              icon: const Icon(Icons.add, size: 16),
                              label: Text(l10n.reproAdministerDose),
                            ),
                        ],
                      ),
                      ...activeDoses.map((d) => ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text(d.medicineName, style: const TextStyle(fontWeight: FontWeight.w700)),
                            subtitle: Text('${d.doseQuantity} ${d.unit}${d.route != null ? ' • ${d.route}' : ''}'),
                          )),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(l10n.reproUltrasoundImages, style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w800)),
                          if (!isLocked)
                            TextButton.icon(
                              onPressed: () => _pickAndUploadUltrasound(activeVisit.id),
                              icon: const Icon(Icons.add_photo_alternate_outlined, size: 16),
                              label: Text(l10n.reproUploadUltrasound),
                            ),
                        ],
                      ),
                      if (activeMedia.isNotEmpty)
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: activeMedia
                              .map((m) => ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: File(m.localFilePath).existsSync()
                                        ? Image.file(File(m.localFilePath), width: 88, height: 88, fit: BoxFit.cover)
                                        : Container(
                                            width: 88,
                                            height: 88,
                                            color: AppColors.backgroundCream,
                                            child: const Icon(Icons.image_outlined),
                                          ),
                                  ))
                              .toList(),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
