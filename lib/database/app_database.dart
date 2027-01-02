import 'dart:io';
import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'converters/decimal_converter.dart';

import 'tables/clients_table.dart';
import 'tables/patients_table.dart';
import 'tables/clinical_cases_table.dart';
import 'tables/visits_table.dart';
import 'tables/clinical_progress_notes_table.dart';
import 'tables/dose_administrations_table.dart';
import 'tables/diagnoses_table.dart';
import 'tables/media_upload_queue_table.dart';
import 'tables/sync_queue_table.dart';
import 'tables/inventory_products_table.dart';
import 'tables/inventory_batches_table.dart';
import 'tables/inventory_containers_table.dart';
import 'tables/inventory_movement_ledger_table.dart';
import 'tables/species_table.dart';
import 'tables/sync_quarantine_table.dart';
import 'tables/notifications_table.dart';
import 'tables/reproductive_cases_table.dart';
import 'tables/reproductive_visits_table.dart';
import 'tables/reproductive_doses_table.dart';
import 'tables/medication_orders_table.dart';
import 'tables/scheduled_doses_table.dart';
import 'tables/clinic_services_table.dart';
import 'tables/clinical_care_tasks_table.dart';
import 'daos/client_patient_dao.dart';
import 'daos/clinical_case_dao.dart';
import 'daos/inventory_dao.dart';
import 'daos/species_dao.dart';
import 'daos/notification_dao.dart';
import 'daos/reproductive_dao.dart';
import 'daos/medication_schedule_dao.dart';
import 'daos/care_plan_dao.dart';

part 'app_database.g.dart';

/// Enterprise Offline-First Drift SQLite Database for VetManager.
///
/// Features:
/// - Strong foreign key enforcement via PRAGMA foreign_keys = ON
/// - Zero-leakage multi-tenant practice isolation
/// - Offline FIFO sync outbox queue
/// - In-memory test execution support
@DriftDatabase(
  tables: [
    ClientsTable,
    PatientsTable,
    ClinicalCasesTable,
    VisitsTable,
    ClinicalProgressNotesTable,
    DoseAdministrationsTable,
    DiagnosesTable,
    MediaUploadQueueTable,
    SyncQueueTable,
    InventoryProductsTable,
    InventoryBatchesTable,
    InventoryContainersTable,
    InventoryMovementLedgerTable,
    SpeciesTable,
    SyncQuarantineTable,
    NotificationsTable,
    ReproductiveCasesTable,
    ReproductiveVisitsTable,
    ReproductiveDosesTable,
    MedicationOrdersTable,
    ScheduledDosesTable,
    ClinicServicesTable,
    ClinicalCareTasksTable,
  ],
  daos: [
    ClientPatientDao,
    ClinicalCaseDao,
    InventoryDao,
    SpeciesDao,
    NotificationDao,
    ReproductiveDao,
    MedicationScheduleDao,
    CarePlanDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? e]) : super(e ?? _openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 11;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        await customStatement('PRAGMA foreign_keys = ON;');
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          await customStatement('DROP TABLE IF EXISTS sync_quarantine');
          await m.createTable(syncQuarantineTable);
        }
        if (from < 3) {
          try {
            await customStatement('ALTER TABLE dose_administrations ADD COLUMN product_id TEXT;');
          } catch (_) {
            // Column already exists
          }
        }
        if (from < 4) {
          try {
            await customStatement("ALTER TABLE clinical_cases ADD COLUMN assigned_veterinarian_ids TEXT NOT NULL DEFAULT '[]';");
          } catch (_) {
            // Column already exists
          }
        }
        if (from < 5) {
          await m.createTable(notificationsTable);
        }
        if (from < 6) {
          for (final stmt in [
            'ALTER TABLE clinical_progress_notes ADD COLUMN mucous_membrane TEXT;',
            'ALTER TABLE clinical_progress_notes ADD COLUMN crt_seconds REAL;',
            'ALTER TABLE clinical_progress_notes ADD COLUMN general_attitude TEXT;',
            'ALTER TABLE clinical_progress_notes ADD COLUMN appetite TEXT;',
            'ALTER TABLE clinical_progress_notes ADD COLUMN exam_findings TEXT;',
            "ALTER TABLE media_upload_queue ADD COLUMN category TEXT NOT NULL DEFAULT 'clinical';",
          ]) {
            try {
              await customStatement(stmt);
            } catch (_) {
              // Column already exists
            }
          }
        }
        if (from < 7) {
          await m.createTable(reproductiveCasesTable);
          await m.createTable(reproductiveVisitsTable);
          await m.createTable(reproductiveDosesTable);
          try {
            await customStatement('ALTER TABLE media_upload_queue ADD COLUMN reproductive_visit_id TEXT;');
          } catch (_) {
            // Column already exists
          }
        }
        if (from < 8) {
          await m.createTable(medicationOrdersTable);
          await m.createTable(scheduledDosesTable);
        }
        if (from < 9) {
          await m.createTable(clinicServicesTable);
          await m.createTable(clinicalCareTasksTable);
        }
        if (from < 10) {
          try {
            await customStatement('ALTER TABLE media_upload_queue ADD COLUMN client_id TEXT REFERENCES clients(id);');
          } catch (_) {
            // Column already exists
          }
        }
        if (from < 11) {
          try {
            await customStatement('ALTER TABLE cases ADD COLUMN notes TEXT;');
          } catch (_) {
            // Column already exists
          }
        }
      },
      beforeOpen: (details) async {
        await customStatement('PRAGMA foreign_keys = ON;');
        final m = createMigrator();
        for (final table in allTables) {
          try {
            await m.createTable(table);
          } catch (_) {
            // Table already exists in schema
          }
        }
        try {
          await customStatement('ALTER TABLE clinical_progress_notes ADD COLUMN visit_id TEXT REFERENCES visits(id);');
        } catch (_) {
          // Column already exists
        }
        try {
          await customStatement('ALTER TABLE media_upload_queue ADD COLUMN visit_id TEXT REFERENCES visits(id);');
        } catch (_) {
          // Column already exists
        }
        try {
          await customStatement('ALTER TABLE dose_administrations ADD COLUMN product_id TEXT;');
        } catch (_) {
          // Column already exists
        }
        try {
          await customStatement("ALTER TABLE clinical_cases ADD COLUMN assigned_veterinarian_ids TEXT NOT NULL DEFAULT '[]';");
        } catch (_) {
          // Column already exists
        }
        for (final stmt in [
          'ALTER TABLE clinical_progress_notes ADD COLUMN mucous_membrane TEXT;',
          'ALTER TABLE clinical_progress_notes ADD COLUMN crt_seconds REAL;',
          'ALTER TABLE clinical_progress_notes ADD COLUMN general_attitude TEXT;',
          'ALTER TABLE clinical_progress_notes ADD COLUMN appetite TEXT;',
          'ALTER TABLE clinical_progress_notes ADD COLUMN exam_findings TEXT;',
          "ALTER TABLE media_upload_queue ADD COLUMN category TEXT NOT NULL DEFAULT 'clinical';",
          'ALTER TABLE media_upload_queue ADD COLUMN reproductive_visit_id TEXT;',
          'ALTER TABLE media_upload_queue ADD COLUMN client_id TEXT REFERENCES clients(id);',
          'ALTER TABLE cases ADD COLUMN notes TEXT;',
        ]) {
          try {
            await customStatement(stmt);
          } catch (_) {
            // Column already exists
          }
        }
      },
    );
  }
}

LazyDatabase _openConnection({String dbName = 'vetmanager_clinical.sqlite'}) {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, dbName));
    return NativeDatabase.createInBackground(file);
  });
}
