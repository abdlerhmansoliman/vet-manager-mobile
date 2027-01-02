import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';

enum ClinicSopType {
  generalInstruction('general_instruction'),
  sop('sop');

  final String value;
  const ClinicSopType(this.value);

  static ClinicSopType fromValue(String? raw) {
    return raw == 'general_instruction'
        ? ClinicSopType.generalInstruction
        : ClinicSopType.sop;
  }
}

enum ClinicSopStatus {
  draft('draft'),
  active('active'),
  archived('archived');

  final String value;
  const ClinicSopStatus(this.value);

  static ClinicSopStatus fromValue(String? raw) {
    switch (raw) {
      case 'active':
        return ClinicSopStatus.active;
      case 'archived':
        return ClinicSopStatus.archived;
      default:
        return ClinicSopStatus.draft;
    }
  }
}

enum ClinicSopCategory {
  clinical('clinical'),
  surgery('surgery'),
  emergency('emergency'),
  hygiene('hygiene'),
  pharmacy('pharmacy'),
  reception('reception'),
  laboratory('laboratory'),
  administrative('administrative'),
  general('general');

  final String value;
  const ClinicSopCategory(this.value);

  static ClinicSopCategory fromValue(String? raw) {
    final norm = raw?.trim();
    for (final cat in ClinicSopCategory.values) {
      if (cat.value == norm) return cat;
    }
    return ClinicSopCategory.general;
  }
}

class SopRoleResponsibility {
  final String title;
  final String responsibility;

  const SopRoleResponsibility({
    required this.title,
    required this.responsibility,
  });

  factory SopRoleResponsibility.fromJson(Map<String, dynamic> json) {
    return SopRoleResponsibility(
      title: json['title']?.toString() ?? '',
      responsibility: json['responsibility']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title.trim(),
        'responsibility': responsibility.trim(),
      };
}

class SopProcedureStep {
  final int stepNumber;
  final String phase;
  final String description;

  const SopProcedureStep({
    required this.stepNumber,
    required this.phase,
    required this.description,
  });

  factory SopProcedureStep.fromJson(Map<String, dynamic> json, [int index = 0]) {
    return SopProcedureStep(
      stepNumber: int.tryParse(json['step_number']?.toString() ?? '') ?? (index + 1),
      phase: json['phase']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'step_number': stepNumber,
        'phase': phase.trim(),
        'description': description.trim(),
      };
}

class SopFormChecklist {
  final String title;
  final String notes;

  const SopFormChecklist({
    required this.title,
    this.notes = '',
  });

  factory SopFormChecklist.fromJson(Map<String, dynamic> json) {
    return SopFormChecklist(
      title: json['title']?.toString() ?? '',
      notes: json['notes']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title.trim(),
        'notes': notes.trim(),
      };
}

class ClinicSopVersionItem {
  final String id;
  final String versionNo;
  final String? changeSummary;
  final String? effectiveDate;
  final String? writerName;
  final String? approvedByName;

  const ClinicSopVersionItem({
    required this.id,
    required this.versionNo,
    this.changeSummary,
    this.effectiveDate,
    this.writerName,
    this.approvedByName,
  });

  factory ClinicSopVersionItem.fromJson(Map<String, dynamic> json) {
    return ClinicSopVersionItem(
      id: json['id']?.toString() ?? '',
      versionNo: json['version_no']?.toString() ?? '1.0',
      changeSummary: _nonEmpty(json['change_summary']),
      effectiveDate: _nonEmpty(json['effective_date']),
      writerName: _nonEmpty(json['writer_name']),
      approvedByName: _nonEmpty(json['approved_by_name']),
    );
  }
}

class ClinicSopAttachment {
  final String id;
  final String url;
  final String title;
  final String mimeType;
  final int fileSizeBytes;
  final DateTime createdAt;

  const ClinicSopAttachment({
    required this.id,
    required this.url,
    required this.title,
    required this.mimeType,
    this.fileSizeBytes = 0,
    required this.createdAt,
  });

  bool get isPdf =>
      mimeType.toLowerCase() == 'application/pdf' ||
      url.toLowerCase().contains('.pdf');

  factory ClinicSopAttachment.fromJson(Map<String, dynamic> json) {
    return ClinicSopAttachment(
      id: json['id']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Attachment',
      mimeType: json['mime_type']?.toString() ?? 'application/octet-stream',
      fileSizeBytes: int.tryParse(json['file_size_bytes']?.toString() ?? '0') ?? 0,
      createdAt: json['created_at'] != null
          ? (DateTime.tryParse(json['created_at'].toString()) ?? DateTime.now())
          : DateTime.now(),
    );
  }
}

class ClinicSopAcknowledgement {
  final String id;
  final String userId;
  final String userName;
  final String versionNo;
  final DateTime? acknowledgedAt;

  const ClinicSopAcknowledgement({
    required this.id,
    required this.userId,
    required this.userName,
    required this.versionNo,
    this.acknowledgedAt,
  });

  factory ClinicSopAcknowledgement.fromJson(Map<String, dynamic> json) {
    return ClinicSopAcknowledgement(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      userName: json['user_name']?.toString() ?? '',
      versionNo: json['version_no']?.toString() ?? '1.0',
      acknowledgedAt: json['acknowledged_at'] != null
          ? DateTime.tryParse(json['acknowledged_at'].toString())
          : null,
    );
  }
}

class ClinicSopSummary {
  final String id;
  final String? code;
  final ClinicSopType type;
  final String title;
  final ClinicSopCategory category;
  final ClinicSopStatus status;
  final bool isPinned;
  final List<String> tags;
  final List<String> applicableSpecies;
  final String currentVersion;
  final String? effectiveDate;
  final String? reviewDate;
  final String? expirationDate;
  final bool isDueForReview;
  final String? responsiblePersonId;
  final String? responsiblePersonName;
  final String? createdByName;
  final String? approvedByName;
  final int acknowledgementsCount;
  final bool acknowledgedByMe;
  final int attachmentsCount;

  const ClinicSopSummary({
    required this.id,
    this.code,
    required this.type,
    required this.title,
    required this.category,
    required this.status,
    this.isPinned = false,
    this.tags = const [],
    this.applicableSpecies = const [],
    this.currentVersion = '1.0',
    this.effectiveDate,
    this.reviewDate,
    this.expirationDate,
    this.isDueForReview = false,
    this.responsiblePersonId,
    this.responsiblePersonName,
    this.createdByName,
    this.approvedByName,
    this.acknowledgementsCount = 0,
    this.acknowledgedByMe = false,
    this.attachmentsCount = 0,
  });

  factory ClinicSopSummary.fromJson(Map<String, dynamic> json) {
    return ClinicSopSummary(
      id: json['id']?.toString() ?? '',
      code: _nonEmpty(json['code']),
      type: ClinicSopType.fromValue(json['type']?.toString()),
      title: json['title']?.toString() ?? '',
      category: ClinicSopCategory.fromValue(json['category']?.toString()),
      status: ClinicSopStatus.fromValue(json['status']?.toString()),
      isPinned: _parseBool(json['is_pinned']),
      tags: _parseStringList(json['tags']),
      applicableSpecies: _parseStringList(json['applicable_species']),
      currentVersion: json['current_version']?.toString() ?? '1.0',
      effectiveDate: _nonEmpty(json['effective_date']),
      reviewDate: _nonEmpty(json['review_date']),
      expirationDate: _nonEmpty(json['expiration_date']),
      isDueForReview: _parseBool(json['is_due_for_review']),
      responsiblePersonId: _nonEmpty(json['responsible_person_id']),
      responsiblePersonName: _nonEmpty(json['responsible_person_name']),
      createdByName: _nonEmpty(json['created_by_name']),
      approvedByName: _nonEmpty(json['approved_by_name']),
      acknowledgementsCount: int.tryParse(json['acknowledgements_count']?.toString() ?? '0') ?? 0,
      acknowledgedByMe: _parseBool(json['acknowledged_by_me']),
      attachmentsCount: int.tryParse(json['attachments_count']?.toString() ?? '0') ?? 0,
    );
  }
}

class ClinicSopDetail extends ClinicSopSummary {
  final String? body;
  final String? purpose;
  final String? scope;
  final List<SopRoleResponsibility> rolesResponsibilities;
  final List<SopProcedureStep> procedureSteps;
  final String? patientSafetyNotes;
  final String? regulatoryReferences;
  final List<SopFormChecklist> formsChecklists;
  final String? recordsDocumentation;
  final String? monitoringReview;
  final String? compliance;
  final List<ClinicSopVersionItem> versions;
  final List<ClinicSopAttachment> attachments;
  final List<ClinicSopAcknowledgement> acknowledgements;

  const ClinicSopDetail({
    required super.id,
    super.code,
    required super.type,
    required super.title,
    required super.category,
    required super.status,
    super.isPinned,
    super.tags,
    super.applicableSpecies,
    super.currentVersion,
    super.effectiveDate,
    super.reviewDate,
    super.expirationDate,
    super.isDueForReview,
    super.responsiblePersonId,
    super.responsiblePersonName,
    super.createdByName,
    super.approvedByName,
    super.acknowledgementsCount,
    super.acknowledgedByMe,
    super.attachmentsCount,
    this.body,
    this.purpose,
    this.scope,
    this.rolesResponsibilities = const [],
    this.procedureSteps = const [],
    this.patientSafetyNotes,
    this.regulatoryReferences,
    this.formsChecklists = const [],
    this.recordsDocumentation,
    this.monitoringReview,
    this.compliance,
    this.versions = const [],
    this.attachments = const [],
    this.acknowledgements = const [],
  });

  factory ClinicSopDetail.fromJson(Map<String, dynamic> json) {
    final s = ClinicSopSummary.fromJson(json);
    final rawSteps = json['procedure_steps'] as List<dynamic>? ?? const [];
    final rawRoles = json['roles_responsibilities'] as List<dynamic>? ?? const [];
    final rawForms = json['forms_checklists'] as List<dynamic>? ?? const [];
    final rawVersions = json['versions'] as List<dynamic>? ?? const [];
    final rawAttachments = json['attachments'] as List<dynamic>? ?? const [];
    final rawAcks = json['acknowledgements'] as List<dynamic>? ?? const [];

    return ClinicSopDetail(
      id: s.id,
      code: s.code,
      type: s.type,
      title: s.title,
      category: s.category,
      status: s.status,
      isPinned: s.isPinned,
      tags: s.tags,
      applicableSpecies: s.applicableSpecies,
      currentVersion: s.currentVersion,
      effectiveDate: s.effectiveDate,
      reviewDate: s.reviewDate,
      expirationDate: s.expirationDate,
      isDueForReview: s.isDueForReview,
      responsiblePersonId: s.responsiblePersonId,
      responsiblePersonName: s.responsiblePersonName,
      createdByName: s.createdByName,
      approvedByName: s.approvedByName,
      acknowledgementsCount: s.acknowledgementsCount,
      acknowledgedByMe: s.acknowledgedByMe,
      attachmentsCount: s.attachmentsCount,
      body: _nonEmpty(json['body']),
      purpose: _nonEmpty(json['purpose']),
      scope: _nonEmpty(json['scope']),
      rolesResponsibilities: rawRoles
          .whereType<Map<dynamic, dynamic>>()
          .map((e) => SopRoleResponsibility.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      procedureSteps: [
        for (int i = 0; i < rawSteps.length; i++)
          if (rawSteps[i] is Map<dynamic, dynamic>)
            SopProcedureStep.fromJson(
              Map<String, dynamic>.from(rawSteps[i] as Map<dynamic, dynamic>),
              i,
            ),
      ],
      patientSafetyNotes: _nonEmpty(json['patient_safety_notes']),
      regulatoryReferences: _nonEmpty(json['regulatory_references']),
      formsChecklists: rawForms
          .whereType<Map<dynamic, dynamic>>()
          .map((e) => SopFormChecklist.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      recordsDocumentation: _nonEmpty(json['records_documentation']),
      monitoringReview: _nonEmpty(json['monitoring_review']),
      compliance: _nonEmpty(json['compliance']),
      versions: rawVersions
          .whereType<Map<dynamic, dynamic>>()
          .map((e) => ClinicSopVersionItem.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      attachments: rawAttachments
          .whereType<Map<dynamic, dynamic>>()
          .map((e) => ClinicSopAttachment.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      acknowledgements: rawAcks
          .whereType<Map<dynamic, dynamic>>()
          .map((e) => ClinicSopAcknowledgement.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }
}

class ClinicSopInput {
  final ClinicSopType type;
  final String title;
  final String? code;
  final ClinicSopCategory category;
  final ClinicSopStatus status;
  final bool isPinned;
  final List<String> tags;
  final List<String> applicableSpecies;
  final String? body;
  final String? purpose;
  final String? scope;
  final List<SopRoleResponsibility> rolesResponsibilities;
  final List<SopProcedureStep> procedureSteps;
  final String? patientSafetyNotes;
  final String? regulatoryReferences;
  final List<SopFormChecklist> formsChecklists;
  final String? recordsDocumentation;
  final String? monitoringReview;
  final String? compliance;
  final String? effectiveDate;
  final String? reviewDate;
  final String? expirationDate;
  final String? responsiblePersonId;
  final String versionBump;
  final String? changeSummary;

  const ClinicSopInput({
    required this.type,
    required this.title,
    this.code,
    this.category = ClinicSopCategory.general,
    this.status = ClinicSopStatus.draft,
    this.isPinned = false,
    this.tags = const [],
    this.applicableSpecies = const [],
    this.body,
    this.purpose,
    this.scope,
    this.rolesResponsibilities = const [],
    this.procedureSteps = const [],
    this.patientSafetyNotes,
    this.regulatoryReferences,
    this.formsChecklists = const [],
    this.recordsDocumentation,
    this.monitoringReview,
    this.compliance,
    this.effectiveDate,
    this.reviewDate,
    this.expirationDate,
    this.responsiblePersonId,
    this.versionBump = 'none',
    this.changeSummary,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type.value,
      'title': title.trim(),
      'code': _nonEmpty(code),
      'category': category.value,
      'status': status.value,
      'is_pinned': isPinned,
      'tags': tags,
      'applicable_species': applicableSpecies,
      'body': _nonEmpty(body),
      'purpose': _nonEmpty(purpose),
      'scope': _nonEmpty(scope),
      'roles_responsibilities': rolesResponsibilities.map((e) => e.toJson()).toList(),
      'procedure_steps': procedureSteps.map((e) => e.toJson()).toList(),
      'patient_safety_notes': _nonEmpty(patientSafetyNotes),
      'regulatory_references': _nonEmpty(regulatoryReferences),
      'forms_checklists': formsChecklists.map((e) => e.toJson()).toList(),
      'records_documentation': _nonEmpty(recordsDocumentation),
      'monitoring_review': _nonEmpty(monitoringReview),
      'compliance': _nonEmpty(compliance),
      'effective_date': _nonEmpty(effectiveDate),
      'review_date': _nonEmpty(reviewDate),
      'expiration_date': _nonEmpty(expirationDate),
      'responsible_person_id': _nonEmpty(responsiblePersonId),
      'version_bump': versionBump,
      'change_summary': _nonEmpty(changeSummary),
    };
  }
}

abstract class IClinicSopsRepository {
  Future<List<ClinicSopSummary>> fetchSops({
    ClinicSopType? type,
    ClinicSopCategory? category,
    ClinicSopStatus? status,
    String? search,
    bool dueForReview = false,
  });

  Future<ClinicSopDetail> fetchSopDetail(String id);

  Future<ClinicSopDetail> createSop(ClinicSopInput input);

  Future<ClinicSopDetail> updateSop(String id, ClinicSopInput input);

  Future<ClinicSopDetail> approveSop(String id);

  Future<void> acknowledgeSop(String id);

  Future<void> archiveSop(String id);

  Future<ClinicSopAttachment> uploadAttachment(
    String sopId,
    File file, {
    String? title,
  });

  Future<void> deleteAttachment(String sopId, String imageId);

  Future<Uint8List> fetchPdfBytes(String sopId, {String? version});

  Future<Uint8List> downloadAttachmentBytes(String url);
}

class ClinicSopsRepository implements IClinicSopsRepository {
  final ApiClient _apiClient;

  ClinicSopsRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<List<ClinicSopSummary>> fetchSops({
    ClinicSopType? type,
    ClinicSopCategory? category,
    ClinicSopStatus? status,
    String? search,
    bool dueForReview = false,
  }) async {
    final params = <String, dynamic>{};
    if (type != null) params['type'] = type.value;
    if (category != null) params['category'] = category.value;
    if (status != null) params['status'] = status.value;
    if (search != null && search.trim().isNotEmpty) {
      params['search'] = search.trim();
    }
    if (dueForReview) params['due_for_review'] = 1;

    final response = await _apiClient.dio.get<Map<String, dynamic>>(
      '/sops',
      queryParameters: params,
    );

    final rawList = (response.data?['data'] as List<dynamic>?) ?? const <dynamic>[];
    return rawList
        .whereType<Map<dynamic, dynamic>>()
        .map((e) => ClinicSopSummary.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<ClinicSopDetail> fetchSopDetail(String id) async {
    final response = await _apiClient.dio.get<Map<String, dynamic>>('/sops/$id');
    final data = Map<String, dynamic>.from(response.data?['data'] as Map<dynamic, dynamic>);
    return ClinicSopDetail.fromJson(data);
  }

  @override
  Future<ClinicSopDetail> createSop(ClinicSopInput input) async {
    final response = await _apiClient.dio.post<Map<String, dynamic>>('/sops', data: input.toJson());
    final data = Map<String, dynamic>.from(response.data?['data'] as Map<dynamic, dynamic>);
    return ClinicSopDetail.fromJson(data);
  }

  @override
  Future<ClinicSopDetail> updateSop(String id, ClinicSopInput input) async {
    final response = await _apiClient.dio.put<Map<String, dynamic>>('/sops/$id', data: input.toJson());
    final data = Map<String, dynamic>.from(response.data?['data'] as Map<dynamic, dynamic>);
    return ClinicSopDetail.fromJson(data);
  }

  @override
  Future<ClinicSopDetail> approveSop(String id) async {
    final response = await _apiClient.dio.post<Map<String, dynamic>>('/sops/$id/approve');
    final data = Map<String, dynamic>.from(response.data?['data'] as Map<dynamic, dynamic>);
    return ClinicSopDetail.fromJson(data);
  }

  @override
  Future<void> acknowledgeSop(String id) async {
    await _apiClient.dio.post<dynamic>('/sops/$id/acknowledge');
  }

  @override
  Future<void> archiveSop(String id) async {
    await _apiClient.dio.delete<dynamic>('/sops/$id');
  }

  @override
  Future<ClinicSopAttachment> uploadAttachment(
    String sopId,
    File file, {
    String? title,
  }) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path),
      if (title != null && title.trim().isNotEmpty) 'title': title.trim(),
    });
    final response = await _apiClient.dio.post<Map<String, dynamic>>(
      '/sops/$sopId/attachments',
      data: formData,
    );
    final data = Map<String, dynamic>.from(response.data?['data'] as Map<dynamic, dynamic>);
    return ClinicSopAttachment.fromJson(data);
  }

  @override
  Future<void> deleteAttachment(String sopId, String imageId) async {
    await _apiClient.dio.delete<dynamic>('/sops/$sopId/attachments/$imageId');
  }

  @override
  Future<Uint8List> fetchPdfBytes(String sopId, {String? version}) async {
    final response = await _apiClient.dio.get<List<int>>(
      '/sops/$sopId/pdf',
      queryParameters: {
        if (version != null && version.isNotEmpty) 'version': version,
      },
      options: Options(
        responseType: ResponseType.bytes,
        headers: {'Accept': 'application/pdf'},
      ),
    );
    return Uint8List.fromList(response.data ?? const []);
  }

  @override
  Future<Uint8List> downloadAttachmentBytes(String url) async {
    final cleanDio = Dio();
    final response = await cleanDio.get<List<int>>(
      url,
      options: Options(responseType: ResponseType.bytes),
    );
    return Uint8List.fromList(response.data ?? const []);
  }
}

String? _nonEmpty(dynamic val) {
  if (val == null) return null;
  final s = val.toString().trim();
  return s.isEmpty ? null : s;
}

bool _parseBool(dynamic val) {
  if (val is bool) return val;
  if (val is num) return val != 0;
  if (val is String) {
    final n = val.trim().toLowerCase();
    return n == '1' || n == 'true';
  }
  return false;
}

List<String> _parseStringList(dynamic val) {
  if (val is! List) return const [];
  return val
      .map((e) => e.toString().trim())
      .where((e) => e.isNotEmpty)
      .toList();
}
