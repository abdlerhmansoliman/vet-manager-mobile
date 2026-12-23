# Part 18: Medication Courses & Scheduled Doses (MAR) + Offline Reminders

- **Trello Card:** `#12` (`6b2ad4e3250e52e52c283b73`)
- **Backend Counterpart:** [medication-schedule-mar.md](../../../vet-manager/docs/tasks/medication-schedule-mar.md)

## Implemented Components
- **Drift v8 Schema & DAO:**
  - `lib/database/tables/medication_orders_table.dart` (`MedicationOrdersTable`)
  - `lib/database/tables/scheduled_doses_table.dart` (`ScheduledDosesTable`)
  - `lib/database/daos/medication_schedule_dao.dart` (`MedicationScheduleDao`, `MedicationScheduleException` with localized error mapping)
- **Repository & Offline Reminders:**
  - `lib/features/medications/data/medication_schedule_repository.dart`
  - `lib/features/notifications/data/services/medication_reminder_service.dart` (schedules local notifications `leadMinutes` before each pending dose and cancels on administer/skip/discontinue)
  - `lib/features/settings/data/clinic_settings_repository.dart` (caches `notifyOnMedicationDue`, `medicationReminderLeadMinutes`, `medicationReminderTimes`)
- **Sync Engine:** `SyncPullService`, `ConflictResolver`, `SyncQueueDispatcher` (`medication_order` tier 7, `scheduled_dose` tier 8).
- **UI & L10n:** `MedicationScheduleTab`, `CreateMedicationOrderSheet`, `AdministerScheduledDoseSheet`, reminder settings in `DoctorProfileScreen`, EN/AR strings in `app_en.arb` & `app_ar.arb`.

## Verification
- `flutter test test/medication_schedule_test.dart`
