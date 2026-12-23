# Part 19: Daily & Weekly Clinical Plan + Clinic Services + Visit Date Picker

- **Trello Card:** `#13` (`6b2ad4e4848e60846e381a8f`)
- **Backend Counterpart:** [clinical-care-plan-and-services.md](../../../vet-manager/docs/tasks/clinical-care-plan-and-services.md)

## Implemented Components
- **Drift v9 Schema & DAO:**
  - `lib/database/tables/clinic_services_table.dart` (`ClinicServicesTable`)
  - `lib/database/tables/clinical_care_tasks_table.dart` (`ClinicalCareTasksTable`)
  - `lib/database/daos/care_plan_dao.dart` (`CarePlanDao`, `watchDayPlan`, `watchWeeklySummary`, offline `createTasks`, `completeTask`, `rescheduleTask`, `skipTask`, `cancelSeries`, `createService`)
  - `lib/database/daos/clinical_case_dao.dart`: `updateCaseStatus` auto-cancels pending care tasks when a case is `closed` or `discharged`.
- **Sync & Reminders:**
  - `ConflictResolver` (`clinic_services` & `clinical_care_tasks` delta ingestion + series ack marking) & `SyncQueueDispatcher` (`clinic_service` tier 0, `care_task` tier 9).
  - `lib/features/notifications/data/services/care_plan_reminder_service.dart` (daily digest slots + timed task reminders).
  - `lib/features/notifications/data/services/unsigned_visit_reminder_service.dart` (anchors 24h unsigned-visit reminder to future `visitDate` when `visitDate > createdAt`).
- **UI & Routing:**
  - `ClinicalPlanScreen` (5th `Plan` tab in `ClinicHomeScreen`, Saturday–Friday weekly strip with case count badges, `My Plan` / `All Clinic` scope toggle, case-grouped cards with pending med badges, reproductive follow-ups).
  - `CreateCareTaskSheet`, `StartVisitSheet` Date & Time picker, `CaseDetailScreen` quick `+ Schedule Care Task` button, `AppRoutes.clinicalPlan`, `DoctorProfileScreen` `notifyOnCarePlanDue` toggle.
  - Full EN/AR localization in `app_en.arb` & `app_ar.arb`.

## Verification
- `flutter analyze`: 0 issues.
- `flutter test test/care_plan_test.dart test/medication_schedule_test.dart test/sync/`: 49/49 tests passed.
