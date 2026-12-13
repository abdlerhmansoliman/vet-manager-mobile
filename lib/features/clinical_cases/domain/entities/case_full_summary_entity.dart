import 'package:equatable/equatable.dart';

class CaseSummaryVitalColumn extends Equatable {
  final String columnKey;
  final String visitId;
  final String? noteId;
  final String visitTitle;
  final String visitType;
  final DateTime? recordedAt;
  final String? vetName;
  final String? temperatureC;
  final int? heartRateBpm;
  final int? respiratoryRate;
  final int? bodyConditionScore;
  final int? painScore;
  final String? bloodPressure;
  final String? weightKg;
  final String? mucousMembrane;
  final String? crtSeconds;
  final String? generalAttitude;
  final String? appetite;

  const CaseSummaryVitalColumn({
    required this.columnKey,
    required this.visitId,
    this.noteId,
    required this.visitTitle,
    required this.visitType,
    this.recordedAt,
    this.vetName,
    this.temperatureC,
    this.heartRateBpm,
    this.respiratoryRate,
    this.bodyConditionScore,
    this.painScore,
    this.bloodPressure,
    this.weightKg,
    this.mucousMembrane,
    this.crtSeconds,
    this.generalAttitude,
    this.appetite,
  });

  String? valueForMetric(String key) {
    switch (key) {
      case 'temperature_c':
        return temperatureC;
      case 'heart_rate_bpm':
        return heartRateBpm?.toString();
      case 'respiratory_rate':
        return respiratoryRate?.toString();
      case 'body_condition_score':
        return bodyConditionScore?.toString();
      case 'pain_score':
        return painScore?.toString();
      case 'blood_pressure':
        return bloodPressure;
      case 'weight_kg':
        return weightKg;
      case 'mucous_membrane':
        return mucousMembrane;
      case 'crt_seconds':
        return crtSeconds;
      case 'general_attitude':
        return generalAttitude;
      case 'appetite':
        return appetite;
      default:
        return null;
    }
  }

  @override
  List<Object?> get props => [
        columnKey,
        visitId,
        noteId,
        visitTitle,
        visitType,
        recordedAt,
        vetName,
        temperatureC,
        heartRateBpm,
        respiratoryRate,
        bodyConditionScore,
        painScore,
        bloodPressure,
        weightKg,
        mucousMembrane,
        crtSeconds,
        generalAttitude,
        appetite,
      ];
}

class CaseSummaryMedicationEntry extends Equatable {
  final String id;
  final String visitId;
  final String visitTitle;
  final String productName;
  final String doseAmount;
  final String unit;
  final String? route;
  final String? administeredBy;
  final DateTime administeredAt;

  const CaseSummaryMedicationEntry({
    required this.id,
    required this.visitId,
    required this.visitTitle,
    required this.productName,
    required this.doseAmount,
    required this.unit,
    this.route,
    this.administeredBy,
    required this.administeredAt,
  });

  @override
  List<Object?> get props => [
        id,
        visitId,
        visitTitle,
        productName,
        doseAmount,
        unit,
        route,
        administeredBy,
        administeredAt,
      ];
}

class CaseSummaryMediaEntry extends Equatable {
  final String id;
  final String? visitId;
  final String visitTitle;
  final DateTime? visitDate;
  final String localFilePath;
  final String? remoteUrl;
  final String? title;
  final DateTime createdAt;

  const CaseSummaryMediaEntry({
    required this.id,
    this.visitId,
    required this.visitTitle,
    this.visitDate,
    required this.localFilePath,
    this.remoteUrl,
    this.title,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        visitId,
        visitTitle,
        visitDate,
        localFilePath,
        remoteUrl,
        title,
        createdAt,
      ];
}

class CaseSummaryNoteEntry extends Equatable {
  final String id;
  final String? vetName;
  final String? subjective;
  final String? objective;
  final String? assessment;
  final String? plan;
  final bool isSigned;
  final DateTime createdAt;

  const CaseSummaryNoteEntry({
    required this.id,
    this.vetName,
    this.subjective,
    this.objective,
    this.assessment,
    this.plan,
    required this.isSigned,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        vetName,
        subjective,
        objective,
        assessment,
        plan,
        isSigned,
        createdAt,
      ];
}

class CaseSummaryVisitEntry extends Equatable {
  final String id;
  final String title;
  final String visitType;
  final String status;
  final bool isSigned;
  final DateTime? visitDate;
  final String? reasonForVisit;
  final List<CaseSummaryNoteEntry> notes;

  const CaseSummaryVisitEntry({
    required this.id,
    required this.title,
    required this.visitType,
    required this.status,
    required this.isSigned,
    this.visitDate,
    this.reasonForVisit,
    required this.notes,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        visitType,
        status,
        isSigned,
        visitDate,
        reasonForVisit,
        notes,
      ];
}

class CaseFullSummaryEntity extends Equatable {
  final String caseId;
  final String caseNumber;
  final String status;
  final String priority;
  final String patientName;
  final String patientSpecies;
  final String clientName;
  final List<CaseSummaryVitalColumn> vitalColumns;
  final List<CaseSummaryMedicationEntry> medications;
  final List<CaseSummaryMediaEntry> mediaItems;
  final List<CaseSummaryVisitEntry> visits;

  const CaseFullSummaryEntity({
    required this.caseId,
    required this.caseNumber,
    required this.status,
    required this.priority,
    required this.patientName,
    required this.patientSpecies,
    required this.clientName,
    required this.vitalColumns,
    required this.medications,
    required this.mediaItems,
    required this.visits,
  });

  @override
  List<Object?> get props => [
        caseId,
        caseNumber,
        status,
        priority,
        patientName,
        patientSpecies,
        clientName,
        vitalColumns,
        medications,
        mediaItems,
        visits,
      ];
}
