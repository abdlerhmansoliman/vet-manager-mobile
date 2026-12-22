import 'dart:async';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../../database/app_database.dart';
import '../../../../database/daos/reproductive_dao.dart';
import '../../../../sync/sync_manager.dart';

class ReproductiveUltrasoundItem {
  final String id;
  final String? title;
  final String? localFilePath;
  final String? remoteUrl;
  final bool isPending;

  const ReproductiveUltrasoundItem({
    required this.id,
    this.title,
    this.localFilePath,
    this.remoteUrl,
    this.isPending = false,
  });
}

abstract class IReproductiveRepository {
  Stream<List<ReproductiveCaseBundle>> watchCases({
    String? patientId,
    String? status,
    String? cycleType,
    String? pregnancyStatus,
    String? due,
    String? search,
  });

  Future<ReproductiveKpisData> getKpis();

  Stream<ReproductiveCaseDetailBundle?> watchCaseDetail(String caseId);

  Future<ReproductiveCaseData> createCase({
    required String patientId,
    String? attendingVetId,
    String? title,
    String cycleType = 'breeding_tracking',
    String status = 'monitoring',
    String? breedingMethod,
    String? sirePatientId,
    String? sireName,
    DateTime? inseminationDate,
    DateTime? expectedDeliveryDate,
    String? notes,
  });

  Future<ReproductiveCaseData> updateCase({
    required String caseId,
    String? attendingVetId,
    String? title,
    String? cycleType,
    String? status,
    String? breedingMethod,
    String? sirePatientId,
    String? sireName,
    DateTime? inseminationDate,
    DateTime? expectedDeliveryDate,
    String? notes,
  });

  Future<void> deleteCase(String caseId);

  Future<ReproductiveVisitData> createVisit({
    required String reproductiveCaseId,
    required DateTime visitDate,
    String? vetId,
    String? pregnancyCheck,
    String? rightOvary,
    String? leftOvary,
    String? uterineEdema,
    List<String>? cervix,
    String? uterineTone,
    String? uterus,
    List<String>? inseminationTimeAdvice,
    String? medicationsNotes,
    String? notes,
    DateTime? nextVisitDate,
  });

  Future<ReproductiveVisitData> updateVisit({
    required String visitId,
    DateTime? visitDate,
    String? vetId,
    String? pregnancyCheck,
    String? rightOvary,
    String? leftOvary,
    String? uterineEdema,
    List<String>? cervix,
    String? uterineTone,
    String? uterus,
    List<String>? inseminationTimeAdvice,
    String? medicationsNotes,
    String? notes,
    DateTime? nextVisitDate,
  });

  Future<ReproductiveVisitData> signVisit(String visitId);

  Future<void> deleteVisit(String visitId);

  Future<ReproductiveDoseData> recordDose({
    required String reproductiveCaseId,
    required String reproductiveVisitId,
    required String patientId,
    String? productId,
    required String medicineName,
    required String doseQuantity,
    required String unit,
    String? route,
    String? clinicalNotes,
  });

  Future<List<InventoryProductData>> getAvailableProducts();

  Future<List<PatientData>> getPatients({bool femalesOnly = false, bool malesOnly = false});

  Future<ReproductiveUltrasoundItem> uploadUltrasound({
    required String visitId,
    required String localFilePath,
    String? title,
  });

  Future<List<ReproductiveUltrasoundItem>> fetchVisitImages(String visitId);

  Future<void> deleteVisitImage(String visitId, String imageId);

  Future<Uint8List?> downloadCasePdf(String caseId);
}

class ReproductiveRepositoryImpl implements IReproductiveRepository {
  final AppDatabase db;
  final ReproductiveDao dao;
  final ISecureStorageService storageService;
  final ApiClient apiClient;
  final SyncManager? syncManager;

  static const _uuid = Uuid();

  ReproductiveRepositoryImpl({
    required this.db,
    required this.dao,
    required this.storageService,
    required this.apiClient,
    this.syncManager,
  });

  Future<String> _tenantId() async {
    return await storageService.getTenantId() ?? 'default';
  }

  Future<String> _userId() async {
    final userJson = await storageService.read('auth_session');
    if (userJson != null) {
      try {
        final map = jsonDecode(userJson);
        if (map is Map) {
          if (map['user'] is Map && map['user']['id'] != null) {
            return map['user']['id'].toString();
          }
          if (map['id'] != null) {
            return map['id'].toString();
          }
        }
      } catch (_) {}
    }
    return '';
  }

  @override
  Stream<List<ReproductiveCaseBundle>> watchCases({
    String? patientId,
    String? status,
    String? cycleType,
    String? pregnancyStatus,
    String? due,
    String? search,
  }) async* {
    final tenantId = await _tenantId();
    yield* dao.watchCases(
      tenantId: tenantId,
      patientId: patientId,
      status: status,
      cycleType: cycleType,
      pregnancyStatus: pregnancyStatus,
      due: due,
      search: search,
    );
  }

  @override
  Future<ReproductiveKpisData> getKpis() async {
    final tenantId = await _tenantId();
    return dao.getKpis(tenantId);
  }

  @override
  Stream<ReproductiveCaseDetailBundle?> watchCaseDetail(String caseId) {
    return dao.watchCaseDetail(caseId);
  }

  @override
  Future<ReproductiveCaseData> createCase({
    required String patientId,
    String? attendingVetId,
    String? title,
    String cycleType = 'breeding_tracking',
    String status = 'monitoring',
    String? breedingMethod,
    String? sirePatientId,
    String? sireName,
    DateTime? inseminationDate,
    DateTime? expectedDeliveryDate,
    String? notes,
  }) async {
    final tenantId = await _tenantId();
    final userId = await _userId();
    final created = await dao.createCase(
      tenantId: tenantId,
      patientId: patientId,
      attendingVetId: attendingVetId ?? (userId.isNotEmpty ? userId : null),
      title: title,
      cycleType: cycleType,
      status: status,
      breedingMethod: breedingMethod,
      sirePatientId: sirePatientId,
      sireName: sireName,
      inseminationDate: inseminationDate,
      expectedDeliveryDate: expectedDeliveryDate,
      notes: notes,
    );
    unawaited(syncManager?.syncNow());
    return created;
  }

  @override
  Future<ReproductiveCaseData> updateCase({
    required String caseId,
    String? attendingVetId,
    String? title,
    String? cycleType,
    String? status,
    String? breedingMethod,
    String? sirePatientId,
    String? sireName,
    DateTime? inseminationDate,
    DateTime? expectedDeliveryDate,
    String? notes,
  }) async {
    final updated = await dao.updateCase(
      caseId: caseId,
      attendingVetId: attendingVetId,
      title: title,
      cycleType: cycleType,
      status: status,
      breedingMethod: breedingMethod,
      sirePatientId: sirePatientId,
      sireName: sireName,
      inseminationDate: inseminationDate,
      expectedDeliveryDate: expectedDeliveryDate,
      notes: notes,
    );
    unawaited(syncManager?.syncNow());
    return updated;
  }

  @override
  Future<void> deleteCase(String caseId) async {
    await dao.deleteCase(caseId);
    unawaited(syncManager?.syncNow());
  }

  @override
  Future<ReproductiveVisitData> createVisit({
    required String reproductiveCaseId,
    required DateTime visitDate,
    String? vetId,
    String? pregnancyCheck,
    String? rightOvary,
    String? leftOvary,
    String? uterineEdema,
    List<String>? cervix,
    String? uterineTone,
    String? uterus,
    List<String>? inseminationTimeAdvice,
    String? medicationsNotes,
    String? notes,
    DateTime? nextVisitDate,
  }) async {
    final tenantId = await _tenantId();
    final userId = await _userId();
    final created = await dao.createVisit(
      tenantId: tenantId,
      reproductiveCaseId: reproductiveCaseId,
      visitDate: visitDate,
      vetId: vetId ?? (userId.isNotEmpty ? userId : null),
      pregnancyCheck: pregnancyCheck,
      rightOvary: rightOvary,
      leftOvary: leftOvary,
      uterineEdema: uterineEdema,
      cervix: cervix,
      uterineTone: uterineTone,
      uterus: uterus,
      inseminationTimeAdvice: inseminationTimeAdvice,
      medicationsNotes: medicationsNotes,
      notes: notes,
      nextVisitDate: nextVisitDate,
    );
    unawaited(syncManager?.syncNow());
    return created;
  }

  @override
  Future<ReproductiveVisitData> updateVisit({
    required String visitId,
    DateTime? visitDate,
    String? vetId,
    String? pregnancyCheck,
    String? rightOvary,
    String? leftOvary,
    String? uterineEdema,
    List<String>? cervix,
    String? uterineTone,
    String? uterus,
    List<String>? inseminationTimeAdvice,
    String? medicationsNotes,
    String? notes,
    DateTime? nextVisitDate,
  }) async {
    final updated = await dao.updateVisit(
      visitId: visitId,
      visitDate: visitDate,
      vetId: vetId,
      pregnancyCheck: pregnancyCheck,
      rightOvary: rightOvary,
      leftOvary: leftOvary,
      uterineEdema: uterineEdema,
      cervix: cervix,
      uterineTone: uterineTone,
      uterus: uterus,
      inseminationTimeAdvice: inseminationTimeAdvice,
      medicationsNotes: medicationsNotes,
      notes: notes,
      nextVisitDate: nextVisitDate,
    );
    unawaited(syncManager?.syncNow());
    return updated;
  }

  @override
  Future<ReproductiveVisitData> signVisit(String visitId) async {
    final userId = await _userId();
    final signed = await dao.signVisit(
      visitId: visitId,
      signerId: userId.isNotEmpty ? userId : 'mobile-user',
    );
    unawaited(syncManager?.syncNow());
    return signed;
  }

  @override
  Future<void> deleteVisit(String visitId) async {
    await dao.deleteVisit(visitId);
    unawaited(syncManager?.syncNow());
  }

  @override
  Future<ReproductiveDoseData> recordDose({
    required String reproductiveCaseId,
    required String reproductiveVisitId,
    required String patientId,
    String? productId,
    required String medicineName,
    required String doseQuantity,
    required String unit,
    String? route,
    String? clinicalNotes,
  }) async {
    final tenantId = await _tenantId();
    final userId = await _userId();
    final dose = await dao.recordDose(
      tenantId: tenantId,
      reproductiveCaseId: reproductiveCaseId,
      reproductiveVisitId: reproductiveVisitId,
      patientId: patientId,
      productId: productId,
      medicineName: medicineName,
      doseQuantity: doseQuantity,
      unit: unit,
      route: route,
      clinicalNotes: clinicalNotes,
      veterinarianId: userId.isNotEmpty ? userId : null,
    );
    unawaited(syncManager?.syncNow());
    return dose;
  }

  @override
  Future<List<InventoryProductData>> getAvailableProducts() async {
    final tenantId = await _tenantId();
    return (db.select(db.inventoryProductsTable)
          ..where((p) => p.tenantId.equals(tenantId) & p.deletedAt.isNull())
          ..orderBy([(p) => OrderingTerm.asc(p.name)]))
        .get();
  }

  @override
  Future<List<PatientData>> getPatients({bool femalesOnly = false, bool malesOnly = false}) async {
    final tenantId = await _tenantId();
    final query = db.select(db.patientsTable)
      ..where((p) => p.tenantId.equals(tenantId) & p.deletedAt.isNull())
      ..orderBy([(p) => OrderingTerm.asc(p.nameOrTag)]);
    final all = await query.get();
    if (femalesOnly) {
      return all.where((p) => p.gender == 'intact_female' || p.gender == 'spayed_female').toList();
    }
    if (malesOnly) {
      return all.where((p) => p.gender == 'intact_male').toList();
    }
    return all;
  }

  @override
  Future<ReproductiveUltrasoundItem> uploadUltrasound({
    required String visitId,
    required String localFilePath,
    String? title,
  }) async {
    final tenantId = await _tenantId();
    final now = DateTime.now().toUtc();
    final id = _uuid.v7();
    final hash = sha256.convert(utf8.encode('$id-$localFilePath-${now.millisecondsSinceEpoch}')).toString();

    String? remoteUrl;
    String status = 'pending';

    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(localFilePath),
        if (title != null && title.isNotEmpty) 'title': title,
      });
      final resp = await apiClient.dio.post<Map<String, dynamic>>(
        '/reproductive-visits/$visitId/images',
        data: formData,
      );
      remoteUrl = resp.data?['data']?['url']?.toString();
      status = 'completed';
    } catch (_) {
      status = 'pending';
    }

    await db.into(db.mediaUploadQueueTable).insert(
      MediaUploadQueueTableCompanion(
        id: Value(id),
        tenantId: Value(tenantId),
        reproductiveVisitId: Value(visitId),
        localFilePath: Value(localFilePath),
        remoteUrl: Value(remoteUrl),
        fileSizeBytes: const Value(0),
        checksumSha256: Value(hash),
        title: Value(title),
        category: const Value('ultrasound'),
        status: Value(status),
        createdAt: Value(now),
      ),
    );

    return ReproductiveUltrasoundItem(
      id: id,
      title: title,
      localFilePath: localFilePath,
      remoteUrl: remoteUrl,
      isPending: status != 'completed',
    );
  }

  @override
  Future<List<ReproductiveUltrasoundItem>> fetchVisitImages(String visitId) async {
    final localItems = await (db.select(db.mediaUploadQueueTable)
          ..where((m) => m.reproductiveVisitId.equals(visitId))
          ..orderBy([(m) => OrderingTerm.desc(m.createdAt)]))
        .get();

    final itemsById = <String, ReproductiveUltrasoundItem>{};
    for (final m in localItems) {
      itemsById[m.id] = ReproductiveUltrasoundItem(
        id: m.id,
        title: m.title,
        localFilePath: m.localFilePath,
        remoteUrl: m.remoteUrl,
        isPending: m.status != 'completed',
      );
    }

    try {
      final resp = await apiClient.dio.get<Map<String, dynamic>>('/reproductive-visits/$visitId/images');
      final list = resp.data?['data'];
      if (list is List) {
        for (final raw in list) {
          if (raw is Map) {
            final id = raw['id']?.toString() ?? '';
            if (id.isNotEmpty) {
              itemsById[id] = ReproductiveUltrasoundItem(
                id: id,
                title: raw['title']?.toString(),
                remoteUrl: raw['url']?.toString(),
                isPending: false,
              );
            }
          }
        }
      }
    } catch (_) {}

    return itemsById.values.toList();
  }

  @override
  Future<void> deleteVisitImage(String visitId, String imageId) async {
    try {
      await apiClient.dio.delete<void>('/reproductive-visits/$visitId/images/$imageId');
    } catch (_) {}
    await (db.delete(db.mediaUploadQueueTable)..where((m) => m.id.equals(imageId))).go();
  }

  @override
  Future<Uint8List?> downloadCasePdf(String caseId) async {
    try {
      final resp = await apiClient.dio.get<List<int>>(
        '/reproductive-cases/$caseId/pdf',
        options: Options(responseType: ResponseType.bytes),
      );
      if (resp.data != null) {
        return Uint8List.fromList(resp.data!);
      }
    } catch (_) {}
    return null;
  }
}
