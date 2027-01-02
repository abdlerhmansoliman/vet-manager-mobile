import 'dart:ffi';
import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:vet_manager_mobile/database/app_database.dart';
import 'package:vet_manager_mobile/database/daos/medication_schedule_dao.dart';

void main() {
  late AppDatabase db;
  late MedicationScheduleDao dao;

  setUpAll(() {
    open.overrideFor(
      OperatingSystem.linux,
      () => DynamicLibrary.open('libsqlite3.so.0'),
    );
  });

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    dao = db.medicationScheduleDao;

    final rawNow = DateTime.now().toUtc();
    final now = DateTime.utc(
      rawNow.year,
      rawNow.month,
      rawNow.day,
      rawNow.hour,
      rawNow.minute,
      rawNow.second,
    );

    await db.into(db.clientsTable).insert(
          ClientsTableCompanion.insert(
            id: 'client-1',
            tenantId: 'tenant-1',
            name: 'Owner One',
            phonePrimary: '555-0100',
            createdAt: now,
            updatedAt: now,
          ),
        );

    await db.into(db.patientsTable).insert(
          PatientsTableCompanion.insert(
            id: 'patient-1',
            tenantId: 'tenant-1',
            clientId: 'client-1',
            nameOrTag: 'Stormy',
            species: 'Equine',
            createdAt: now,
            updatedAt: now,
          ),
        );

    await db.into(db.clinicalCasesTable).insert(
          ClinicalCasesTableCompanion.insert(
            id: 'case-active',
            tenantId: 'tenant-1',
            caseNumber: 'CAS-100',
            patientId: 'patient-1',
            primaryVeterinarianId: 'vet-1',
            assignedVeterinarianIds: const Value('["vet-2"]'),
            chiefComplaint: 'Limb infection',
            admittedAt: now,
            createdAt: now,
            updatedAt: now,
          ),
        );

    await db.into(db.clinicalCasesTable).insert(
          ClinicalCasesTableCompanion.insert(
            id: 'case-deleted',
            tenantId: 'tenant-1',
            caseNumber: 'CAS-DEL',
            patientId: 'patient-1',
            primaryVeterinarianId: 'vet-1',
            chiefComplaint: 'Deleted case',
            admittedAt: now,
            createdAt: now,
            updatedAt: now,
            deletedAt: Value(now),
          ),
        );

    await db.into(db.clinicalCasesTable).insert(
          ClinicalCasesTableCompanion.insert(
            id: 'case-other-tenant',
            tenantId: 'tenant-2',
            caseNumber: 'CAS-T2',
            patientId: 'patient-1',
            primaryVeterinarianId: 'vet-1',
            chiefComplaint: 'Other tenant',
            admittedAt: now,
            createdAt: now,
            updatedAt: now,
          ),
        );
  });

  tearDown(() async {
    await db.close();
  });

  test('watchAllClinicOrders joins case/patient/doses and excludes deleted cases & other tenants',
      () async {
    final rawNow = DateTime.now().toUtc();
    final now = DateTime.utc(
      rawNow.year,
      rawNow.month,
      rawNow.day,
      rawNow.hour,
      rawNow.minute,
      rawNow.second,
    );
    final twoHoursAgo = now.subtract(const Duration(hours: 2));
    final inOneHour = now.add(const Duration(hours: 1));
    final lastDoseAt = now.add(const Duration(days: 3));

    await db.into(db.medicationOrdersTable).insert(
          MedicationOrdersTableCompanion.insert(
            id: 'order-1',
            tenantId: 'tenant-1',
            caseId: 'case-active',
            patientId: 'patient-1',
            productId: 'prod-1',
            productName: const Value('Amoxicillin LA'),
            baseUnit: const Value('ml'),
            prescribedByUserId: 'vet-1',
            prescribedByName: const Value('Dr. John'),
            doseAmountBaseUnits: '10',
            frequency: 'q24h',
            durationDays: const Value(4),
            totalDoses: const Value(4),
            startedAt: now.subtract(const Duration(days: 1)),
            createdAt: now,
            updatedAt: now,
          ),
        );

    // Order on soft-deleted case (must be excluded)
    await db.into(db.medicationOrdersTable).insert(
          MedicationOrdersTableCompanion.insert(
            id: 'order-deleted-case',
            tenantId: 'tenant-1',
            caseId: 'case-deleted',
            patientId: 'patient-1',
            productId: 'prod-1',
            prescribedByUserId: 'vet-1',
            doseAmountBaseUnits: '5',
            frequency: 'once',
            startedAt: now,
            createdAt: now,
            updatedAt: now,
          ),
        );

    // Order on other tenant (must be excluded)
    await db.into(db.medicationOrdersTable).insert(
          MedicationOrdersTableCompanion.insert(
            id: 'order-other-tenant',
            tenantId: 'tenant-2',
            caseId: 'case-other-tenant',
            patientId: 'patient-1',
            productId: 'prod-1',
            prescribedByUserId: 'vet-1',
            doseAmountBaseUnits: '5',
            frequency: 'once',
            startedAt: now,
            createdAt: now,
            updatedAt: now,
          ),
        );

    await db.into(db.scheduledDosesTable).insert(
          ScheduledDosesTableCompanion.insert(
            id: 'dose-1',
            tenantId: 'tenant-1',
            medicationOrderId: 'order-1',
            caseId: 'case-active',
            patientId: 'patient-1',
            productId: 'prod-1',
            sequenceNumber: 1,
            scheduledAt: twoHoursAgo,
            status: const Value('pending'),
            createdAt: now,
            updatedAt: now,
          ),
        );

    await db.into(db.scheduledDosesTable).insert(
          ScheduledDosesTableCompanion.insert(
            id: 'dose-2',
            tenantId: 'tenant-1',
            medicationOrderId: 'order-1',
            caseId: 'case-active',
            patientId: 'patient-1',
            productId: 'prod-1',
            sequenceNumber: 2,
            scheduledAt: inOneHour,
            status: const Value('pending'),
            createdAt: now,
            updatedAt: now,
          ),
        );

    await db.into(db.scheduledDosesTable).insert(
          ScheduledDosesTableCompanion.insert(
            id: 'dose-3',
            tenantId: 'tenant-1',
            medicationOrderId: 'order-1',
            caseId: 'case-active',
            patientId: 'patient-1',
            productId: 'prod-1',
            sequenceNumber: 3,
            scheduledAt: lastDoseAt,
            status: const Value('pending'),
            createdAt: now,
            updatedAt: now,
          ),
        );

    final results = await dao.watchAllClinicOrders(tenantId: 'tenant-1').first;

    expect(results, hasLength(1));
    final item = results.first;
    expect(item.order.id, 'order-1');
    expect(item.caseNumber, 'CAS-100');
    expect(item.patientName, 'Stormy');
    expect(item.patientSpecies, 'Equine');
    expect(item.casePrimaryVetId, 'vet-1');
    expect(item.caseAssignedVetIds, ['vet-2']);
    expect(item.overdueCount, 1);
    expect(item.dueTodayCount(now), greaterThanOrEqualTo(1));
    expect(item.hasDueToday(now), isTrue);
    expect(item.nextDueAt?.toUtc(), twoHoursAgo);
    expect(item.endsAt.toUtc(), lastDoseAt);
  });
}
