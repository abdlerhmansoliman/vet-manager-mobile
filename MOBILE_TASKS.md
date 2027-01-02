# VetManager Mobile Application: Task & Branch Roadmap

> **Workflow Rule**: Each task corresponds to an isolated Git branch. Work proceeds strictly one branch at a time. After each branch is implemented, test-verified, and reviewed, we merge to `main` before starting the next.
>
> **Testing Mandate (Zero Untested Code & Zero Untested Requests)**:
> 1. **Every screen or widget containing ANY request** (API call, async database mutation, sync push/pull, or form submit) **MUST have dedicated automated tests** verifying:
>    - **In-flight loading state** (disabling action buttons, showing spinners, preventing double-taps).
>    - **Payload & Header integrity** (asserting exact endpoint URL, HTTP method, `X-Tenant-ID`, Sanctum Bearer token, and UUID v7 `Idempotency-Key`).
>    - **Success transition & UI feedback** (asserting `AppSnackbar.showSuccess`, navigation, cache/state update).
>    - **Failure handling & Clinical Error Shielding** (asserting 422 validation field errors, 401 unauthenticated, 403 forbidden, 500 server crash, and offline network failure with `ClinicalErrorFormatter` — **never leaking raw technical exceptions to users**).
> 2. **Real-World Backend Connection Protocol**:
>    - The mobile application connects to the Laravel backend strictly like a production client. Zero artificial live mock shortcuts.
>    - Real multi-tenant isolation via mandatory `X-Tenant-ID` header.
>    - Strict RFC 9562 UUID v7 `Idempotency-Key` headers on all mutating endpoints (`POST`, `PUT`, `PATCH`, `DELETE`).
>    - Real Laravel 11 validation format handling (`{"message": "...", "errors": {"field": [...]}}`).
>    - Real bidirectional delta sync protocol (`/api/v1/sync/push` & `/api/v1/sync/pull`) with force-reconciliation.
> **Mandatory AI Principal Architect Review (Claude via OpenRouter)**:
> Upon completing the implementation of any task or branch and passing all automated tests (`flutter test` / `php artisan test`), the complete diff and architecture must be submitted to Claude using the OpenRouter review pipeline (`source ~/.openrouter_helpers.sh && git diff | rev "..."`). The agent must inspect Claude's architectural review, implement all required edge-case mitigations and recommendations, and re-verify before finalizing or merging the branch.
>
---

## Progress Dashboard

| Part | Branch Name | Scope | Status |
| :--- | :--- | :--- | :--- |
| **01** | `mobile/01-project-scaffold` | Flutter 3.24+ project bootstrap, dependencies & build config | 🟢 **Completed** |
| **02** | `mobile/02-theme-ui-system` | Cheerful color palette, typography & micro-animations | 🟢 **Completed** |
| **03** | `mobile/03-core-network-tenancy` | Dio client, tenant interceptor, secure storage & errors | 🟢 **Completed** |
| **04** | `mobile/04-auth-smart-login` | Two-step email discovery, clinic cards & biometric unlock | 🟢 **Completed** |
| **05** | `mobile/05-drift-clinical-database` | Drift SQLite setup, clinical tables (Clients, Patients, Cases) | 🟢 **Completed** |
| **06** | `mobile/06-drift-pharmacy-tables` | 4-tier pharmacy tables (Products, Batches, Containers, Ledger) | 🟢 **Completed** |
| **07** | `mobile/07-offline-sync-engine` | FIFO mutation queue & Force-Reconcile conflict protocol | 🟢 **Completed** |
| **08** | `mobile/08-clients-patients-module` | Client/Patient lists, search, and `OpenContainer` hero morph | 🟢 **Completed** |
| **08-B** | `mobile/08-patient-crud-medical-file` | Patient Edit, Delete, Multi-Case Medical File & Quick Visit | 🟢 **Completed** |
| **09** | `mobile/09-cases-triage-board` | Triage board (Routine/Urgent/Critical), SOAP notes & addenda | 🟢 **Completed** |
| **09-B** | `mobile/offline-sync-error-shielding` | Clinical error shielding, AppSnackbar, inline form validation, and real-time sync push | 🟢 **Completed** |
| **09-C** | `mobile/clinical-hierarchy-3tier-edits` | Strict 3-Tier Hierarchy (`Patient->Case->Visit`), Compact Visit Tiles, Full 3-Tier Edit & Full-Stack Parity | 🟢 **Completed** |
| **11** | `mobile/11-staff-and-doctor-profile` | Doctor profile, on-duty toggle & Owner staff CRUD (Create/Edit/PIN) | 🟢 **Completed** |
| **13** | `mobile/13-diagnostic-media-r2` | Direct-to-R2 upload pipeline, WebP compression & zoom viewer | 🟢 **Completed** |
| **13-B** | `mobile/multi-clinic-switcher` | Multi-Clinic Switcher (Practice Selection & Tenant Re-authentication) | 🟢 **Completed** |
| **14** | `mobile/14-store-review-hardening` | Privacy manifest, account deletion & medical disclaimers | 🟢 **Completed** |
| **15** | `mobile/15-bilingual-localization` | Full-stack Arabic & English (`Accept-Language`, Cairo font, RTL, LocaleCubit) | 🟢 **Completed** |
| **16** | `feat/stitch-warm-clinical-ui` | Stitch Warm Clinical UI Modernization (Queue Bento, Multi-Visit Timeline, Vitals Ribbon, Alert Badges) | 🟢 **Completed** |
| **WEB** | `feat/clinic-doctor-web-portal` | Vue 3 + Inertia.js Clinic Doctor Web Portal with Strict 3-Tier Hierarchy & MinIO S3 | 🟢 **Completed** |
| **10** | `mobile/10-case-study-pdf-export` | Single Visit Report & Multi-Visit Case Dossier PDF Export via `Printing` | 🟢 **Completed** |
| **26** | `feat/client-attachments` | Client Attachments (Images & PDF) with `file_picker`, Drift v10 `clientId`, & Offline Queue | 🟢 **Completed** |
| **27** | `feat/client-attachments` | Case Note / Handover Instructions (`cases.notes`) across Drift v11, Sync & Case UI | 🟢 **Completed** |
| **12** | `mobile/12-witness-pin-and-dosing` | Fractional dosing slider & blurred witness PIN bottom sheet (deferred) | ⚪ Deferred |

---

## Detailed Task Breakdown

### Phase 1: Foundation & Design System

#### Part 01: Project Scaffold & Build Configurations
* **Branch**: `mobile/01-project-scaffold`
* **Status**: 🟢 Completed
* **Files Created**:
  - `pubspec.yaml` (full dependency baseline)
  - `analysis_options.yaml` (strict linter rules)
  - `android/app/build.gradle.kts` (targetSdk 35, 16KB page alignment)
  - `ios/Runner/PrivacyInfo.xcprivacy` (Apple Required-Reason APIs skeleton)
* **Definition of Done**:
  - Project builds cleanly on Android and iOS debug targets.

---

#### Part 02: Cheerful UI System & Micro-Animations
* **Branch**: `mobile/02-theme-ui-system`
* **Status**: 🟢 Completed
* **Files Created**:
  - `lib/app/theme/app_colors.dart` (Warm Cream `#FAF8F5`, Emerald `#0D9488`, Coral `#FF7E67`, Pastel badges)
  - `lib/app/theme/text_styles.dart` (Plus Jakarta Sans via `google_fonts`)
  - `lib/app/theme/app_theme.dart` (Light and Dark `ThemeData`)
  - `lib/core/widgets/animated_pressable.dart` (Elastic spring tap feedback)
  - `lib/core/widgets/blurred_bottom_sheet.dart` (BackdropFilter blur + spring slide)
  - `lib/core/widgets/triage_priority_badge.dart` (Mint, Amber, Rose chips)
  - `lib/core/widgets/animal_species_avatar.dart` (Canine, Feline, Equine, Bovine)
* **Definition of Done**:
  - Semantic tokens match Warm Clinical spec; widget tests pass.

---

### Phase 2: Core Infrastructure & Smart Auth

#### Part 03: Network Core, Tenancy & Secure Storage
* **Branch**: `mobile/03-core-network-tenancy`
* **Status**: 🟢 Completed
* **Files Created**:
  - `lib/core/network/api_client.dart`
  - `lib/core/network/tenant_interceptor.dart`
  - `lib/core/network/idempotency_interceptor.dart`
  - `lib/core/network/error_interceptor.dart`
  - `lib/core/storage/secure_storage_service.dart`
  - `lib/core/errors/app_exceptions.dart`
* **Definition of Done**:
  - `X-Tenant-ID` and UUID v7 `Idempotency-Key` are automatically injected into mutating requests; typed exceptions map cleanly.

---

#### Part 04: Two-Step Smart Login & Biometrics
* **Branch**: `mobile/04-auth-smart-login`
* **Status**: 🟢 Completed
* **Files Created**:
  - `lib/features/auth/presentation/screens/smart_login_screen.dart`
  - `lib/features/auth/presentation/bloc/auth_bloc.dart`
  - `lib/features/auth/data/auth_repository.dart`
* **Definition of Done**:
  - Clinician enters email -> discovers clinics -> enters password/biometrics; all auth tests pass.

---

### Phase 3: Relational Persistence & Sync Engine

#### Part 05: Drift Relational Clinical Schema
* **Branch**: `mobile/05-drift-clinical-database`
* **Status**: 🟢 Completed
* **Files Created**:
  - `lib/database/tables/clients_table.dart`
  - `lib/database/tables/patients_table.dart`
  - `lib/database/tables/cases_table.dart`
  - `lib/database/tables/progress_notes_table.dart`
  - `lib/database/daos/client_patient_dao.dart`
  - `lib/database/daos/clinical_case_dao.dart`
* **Definition of Done**:
  - Relational constraints enforced, foreign keys protected, and in-memory SQLite tests pass.

---

#### Part 06: Drift 4-Tier Pharmacy Inventory Tables
* **Branch**: `mobile/06-drift-pharmacy-tables`
* **Status**: 🟢 Completed
* **Files Created**:
  - `lib/database/tables/products_table.dart`
  - `lib/database/tables/product_batches_table.dart`
  - `lib/database/tables/product_containers_table.dart`
  - `lib/database/tables/inventory_ledger_table.dart`
  - `lib/database/daos/inventory_dao.dart`
* **Definition of Done**:
  - First-Expired-First-Out (FEFO) queries prioritize open vials and nearest expiry batches; tests pass.

---

#### Part 07: Offline Sync Engine & Conflict Protocol
* **Branch**: `mobile/07-offline-sync-engine`
* **Status**: 🟢 Completed & Hardened
* **Files Created / Updated**:
  - `lib/sync/sync_queue_dispatcher.dart`
  - `lib/sync/sync_pull_service.dart`
  - `lib/sync/conflict_resolver.dart`
  - `lib/sync/sync_manager.dart`
  - `lib/core/network/idempotency_interceptor.dart`
* **Definition of Done**:
  - Offline mutation queue dispatches FIFO deltas to `/api/v1/sync/push` and `/pull` in strict hierarchy order (`Client -> Patient -> Case -> Visit`).
  - Persistent UUID v7 idempotency keys preserved without regeneration across retries.
  - Signed Visit Guard and Last-Write-Wins (LWW) conflict strategy enforced with soft-delete tombstones.
  - 281/281 mobile unit and widget tests pass with 0 analysis issues.

---

### Phase 4: Clinical Core Workflows

#### Part 08: Patients & Clients Directory
* **Branch**: `mobile/08-clients-patients-module`
* **Status**: 🟢 Completed
* **Files Created**:
  - `lib/features/clients_patients/presentation/screens/patient_list_screen.dart`
  - `lib/features/clients_patients/presentation/widgets/patient_card.dart`
  - `lib/features/clients_patients/presentation/bloc/patient_list_bloc.dart`
* **Definition of Done**:
  - Real-time searching, species filter chips, and smooth OpenContainer navigation; widget tests pass.

---

#### Part 08-B: Patient Medical File & CRUD Operations
* **Branch**: `mobile/08-patient-crud-medical-file`
* **Status**: 🟢 Completed
* **Files Created**:
  - `lib/features/clients_patients/presentation/screens/create_patient_screen.dart`
  - `lib/features/clients_patients/presentation/screens/patient_detail_screen.dart`
* **Definition of Done**:
  - Complete patient medical profile with visits, diagnoses, and edit/delete actions; all tests pass.

---

#### Part 09: Cases Board & SOAP Notes
* **Branch**: `mobile/09-cases-triage-board`
* **Status**: 🟢 Completed
* **Files Created**:
  - `lib/features/clinical_cases/presentation/screens/cases_board_screen.dart`
  - `lib/features/clinical_cases/presentation/screens/case_detail_screen.dart`
  - `lib/features/clinical_cases/presentation/widgets/soap_notes_view.dart`
  - `lib/features/clinical_cases/presentation/widgets/create_addendum_dialog.dart`
* **Definition of Done**:
  - Doctor can triage cases, record SOAP notes, and append immutable signed addenda; tests pass.

---

#### Part 09-B: Clinical Error Shielding & Sync Hardening
* **Branch**: `mobile/offline-sync-error-shielding`
* **Status**: 🟢 Completed
* **Files Created**:
  - `lib/core/errors/clinical_error_formatter.dart` (Centralized user-friendly error translation)
  - `lib/core/widgets/app_snackbar.dart` (Floating clinical feedback banners)
  - `test/core/errors/clinical_error_formatter_test.dart` (19 test cases)
  - `test/core/widgets/app_snackbar_test.dart` (5 widget test cases)
* **Definition of Done**:
  - Zero raw technical exceptions leak to users; inline form validations protect SQLite constraints; background sync triggers seamlessly on patient registration/update/delete; all 150 automated tests pass.

---

#### Part 09-C: Strict 3-Tier Clinical Hierarchy & Universal 3-Level Edits
* **Branch**: `mobile/clinical-hierarchy-3tier-edits`
* **Status**: 🟢 Completed
* **Architectural Invariants & Implementations**:
  - **Decoupled Patient Profile**: `PatientDetailScreen` strictly displays Clinical Cases ONLY (zero visits/SOAP notes/media here). Primary action: `"Create New Case"`.
  - **Case Screen as Exclusive Visit Container**: `CaseDetailScreen` displays visits as clean, compact `VisitCard` title tiles. Zero diagnostic media here. Primary action: `"Start New Visit"`.
  - **Visit Screen as Exclusive Clinical Encounter**: `VisitDetailScreen` exclusively contains SOAP exams, MinIO S3 media direct uploads via presigned URLs, administered doses, immutable addenda, and record signing.
  - **Universal 3-Tier Editing**:
    1. Patient Edit: Demographics, allergies, weight, microchip, owner contacts (`PUT /api/v1/patients/{id}`).
    2. Case Edit: Chief Complaint (`_showEditChiefComplaintDialog`) & Diagnoses (`_showEditDiagnosesDialog`) with dedicated action keys (`PUT /api/v1/cases/{id}`).
    3. Visit Edit: Visit Title & Type in AppBar (`_showEditVisitDialog`) before signing & locking (`PUT /api/v1/visits/{id}`).
  - **Full-Stack Backend Parity**:
    - Backend Visit CRUD: `GET /cases/{case}/visits`, `POST /cases/{case}/visits`, `GET /visits/{visit}`, `PUT /visits/{visit}`.
    - Bidirectional Sync: Added `visits` deltas to `SyncController.php` and mutation ingestion to `ProcessSyncMutationsJob.php`.
    - Automated Test Verification: **277 mobile tests passing (`flutter test`), 0 analyzer issues (`flutter analyze`), 106 backend tests passing (`php artisan test`)**.

---

#### Part 10: Case Study & Visit PDF Export
* **Branch**: `mobile/10-case-study-pdf-export`
* **Status**: 🟢 **Completed**
* **Files Modified**:
  - `lib/features/clinical_cases/domain/repositories/case_repository.dart` (`getVisitPdf`, `getCasePdf`)
  - `lib/features/clinical_cases/data/repositories/case_repository_impl.dart` (`_validatePdf` magic byte verification, `_downloadPdf`, 90s receiveTimeout, `Uint8List`)
  - `lib/features/clinical_cases/presentation/screens/visit_detail_screen.dart` (PDF action in AppBar, native print/share preview, loading spinner, localized error handling)
  - `lib/features/clinical_cases/presentation/screens/case_detail_screen.dart` (PDF action in AppBar, native print/share preview, loading spinner, localized error handling)
  - `lib/core/network/error_interceptor.dart` (Safely decode JSON error bodies up to 64KB on binary response errors)
  - `lib/l10n/app_en.arb` & `lib/l10n/app_ar.arb` (PDF export tooltips, error banners, and screen reader labels)
  - `test/features/clinical_cases/case_repository_impl_test.dart` (Unit tests for magic bytes, 200 Uint8List return, binary JSON error parsing, and empty response rejection)
  - `test/features/clinical_cases/visit_detail_screen_test.dart` (Widget tests for export visit PDF button)
  - `test/features/clinical_cases/case_detail_screen_test.dart` (Widget tests for export case PDF button)
* **Backend Alignment & Real Protocol**:
  - Connects to unified Laravel backend endpoint `PdfController`:
    - `GET /api/v1/visits/{visit}/pdf` (Single Visit Encounter Report)
    - `GET /api/v1/cases/{case}/pdf` (Cumulative Multi-Visit Case Dossier)
  - Strictly validates magic bytes `"%PDF-"` (`[0x25, 0x50, 0x44, 0x46, 0x2D]`) and enforces 50MB ceiling.
  - Native print preview, wireless AirPrint/Wi-Fi printing, and PDF saving handled via `Printing.layoutPdf`.
* **Screen Request & Contract Testing Checklist (MANDATORY)**:
  - [x] **In-flight Loading**: In-flight spinner with accessibility semantics, disabling repeated taps while document compiles.
  - [x] **Contract Integrity**: Encodes URI path parameters safely and enforces `Accept: application/pdf` headers.
  - [x] **Success UI Feedback**: Handed over directly to OS print/preview sheet without in-memory cloning overhead.
  - [x] **Error Shielding**: Maps network dropouts to `pdfExportNoConnection`, un-synced encounters to `pdfExportNotSynced`, and unexpected server errors to localized shields.
* **Definition of Done**:
  - Attending vet can generate, preview, print, or share single visit reports or full multi-visit case dossiers from mobile; all 340 mobile tests and 170 backend tests pass.


---

### Phase 5: Staff, Dosing & Media

#### Part 11: Doctor Profile & Staff Management
* **Branch**: `mobile/11-staff-and-doctor-profile`
* **Status**: 🟢 **Completed**
* **Files to Create**:
  - `lib/features/staff_profile/domain/entities/staff_entity.dart` (9 roles, capabilities matrix)
  - `lib/features/staff_profile/domain/entities/vet_profile_entity.dart` (License, DEA, active workload, availability)
  - `lib/features/staff_profile/data/repositories/staff_repository_impl.dart`
  - `lib/features/staff_profile/presentation/bloc/staff_bloc.dart`
  - `lib/features/staff_profile/presentation/screens/doctor_profile_screen.dart` (Doctor credentials, active workload metrics, real-time `is_available` toggle)
  - `lib/features/staff_profile/presentation/screens/staff_management_screen.dart` (Owner staff CRUD: create, update, activate/suspend, reset 4-digit PIN)
  - `test/features/staff_profile/doctor_profile_screen_test.dart`
  - `test/features/staff_profile/staff_management_test.dart`
  - `test/features/staff_profile/staff_bloc_test.dart`
  - `test/features/staff_profile/staff_repository_test.dart`
* **Backend Alignment & Real Protocol**:
  - Directly matches Laravel 11 endpoints with full headers (`X-Tenant-ID`, Sanctum Bearer, `Idempotency-Key`):
    - `GET /api/v1/staff` & `POST /api/v1/staff` (fields: `name`, `email`, `password`, `role`, `phone`, `pin`, `job_title`, `specialty`, `license_number`, `is_available`)
    - `GET /api/v1/staff/{user}` & `PUT /api/v1/staff/{user}`
    - `PATCH /api/v1/staff/{user}/availability` (payload: `{"is_available": bool}`)
    - `PATCH /api/v1/staff/{user}/status` (payload: `{"is_active": bool}`)
    - `DELETE /api/v1/staff/{user}`
  - Supports all 9 backend `StaffRole`s: `owner`, `doctor`, `head_vet`, `field_doctor`, `assistant`, `vet_tech`, `counter`, `receptionist`, `employee`.
  - Integrates `capabilities` matrix: `can_manage_staff`, `can_witness_controlled_substances`, `can_access_owner_dashboard`, `can_prescribe_medication`, `can_perform_surgery`, `can_manage_billing`.
* **Screen Request & Contract Testing Checklist (MANDATORY)**:
  - [x] **DoctorProfileScreen Requests**:
    - Test `PATCH /api/v1/staff/{user}/availability`: in-flight switch animation, real payload `{"is_available": bool}`, `X-Tenant-ID` header, success feedback banner, and offline recovery.
  - [x] **StaffManagementScreen Requests**:
    - Test `GET /api/v1/staff`: loading skeleton, rendered staff list, error retry banner.
    - Test `POST /api/v1/staff`: client-side form validation (email format, 4-digit numeric PIN), in-flight submission spinner, 422 Laravel validation error mapping (highlighting duplicate email or short password inline), and success feedback banner.
    - Test `PATCH /api/v1/staff/{user}/status`: modal confirmation, in-flight state update, and status toggle.
    - Test `DELETE /api/v1/staff/{user}`: soft-delete confirmation dialog, request execution, and list removal.
* **Definition of Done**:
  - Doctor can toggle on-duty availability; Clinic Owner can manage staff CRUD, roles, and witness PINs; all request widget and unit tests pass.

---

#### Part 12: Controlled Substances & Witness PIN Dual-Authorization
* **Branch**: `mobile/12-witness-pin-and-dosing`
* **Status**: ⚪ Pending
* **Files to Create**:
  - `lib/features/inventory_doses/data/datasources/inventory_dose_remote_datasource.dart`
  - `lib/features/inventory_doses/domain/usecases/verify_witness_pin_usecase.dart`
  - `lib/features/inventory_doses/presentation/screens/administer_dose_screen.dart` (Fractional dosing slider with `Decimal` precision)
  - `lib/features/inventory_doses/presentation/widgets/witness_pin_bottom_sheet.dart` (Blurred 4-digit supervisor PIN modal)
  - `lib/features/inventory_doses/presentation/widgets/void_dose_bottom_sheet.dart` (Movement reversal & waste reason audit)
  - `test/features/inventory_doses/administer_dose_screen_test.dart`
  - `test/features/inventory_doses/witness_pin_bottom_sheet_test.dart`
  - `test/features/inventory_doses/verify_witness_pin_usecase_test.dart`
* **Backend Alignment & Real Protocol**:
  - Witness Verification: binds to `POST /api/v1/auth/verify-pin` (payload: `witness_email` or `witness_id` + `pin`), validating `canWitnessControlledSubstances()` and returning verified witness metadata.
  - State-Modifying Movements:
    - Dispense/Dose: `POST /api/v1/inventory/consume` with mandatory `Idempotency-Key` header and payload `{"product_id", "quantity", "movement_type": "dispense", "reason"}`.
    - Waste/Discard: `POST /api/v1/inventory/waste` with mandatory `Idempotency-Key` header and payload `{"product_id", "quantity", "reason"}`.
* **Screen Request & Contract Testing Checklist (MANDATORY)**:
  - [ ] **AdministerDoseScreen Requests**:
    - Test `POST /api/v1/inventory/consume`: in-flight spinner, exact `Decimal` precision payload, `Idempotency-Key` header, 422 insufficient stock error handling, and success transition.
  - [ ] **WitnessPinBottomSheet Requests**:
    - Test `POST /api/v1/auth/verify-pin`: in-flight loading animation, invalid PIN error (401/422) display, and successful witness validation unlocking the dosing flow.
  - [ ] **VoidDoseBottomSheet Requests**:
    - Test `POST /api/v1/inventory/waste`: reversal audit payload, mandatory reason field validation, and error shielding.
* **Definition of Done**:
  - Administering Schedule II–V substances triggers the blurred witness modal; verification completes via PIN before ledger mutation commits; void reversals record audit log; all request tests pass.

---

#### Part 13: Direct Cloudflare R2 / S3 Media Pipeline & Radiograph Viewer
* **Branch**: `mobile/13-diagnostic-media-r2`
* **Status**: 🟢 Completed
* **Files Created**:
  - `lib/features/media/domain/entities/diagnostic_image_entity.dart`
  - `lib/features/media/domain/repositories/media_repository.dart`
  - `lib/features/media/data/services/image_compression_service.dart` (WebP compression & SHA-256 integrity digest)
  - `lib/features/media/data/services/r2_direct_uploader.dart` (Direct HTTP PUT to Cloudflare R2 / S3 storage)
  - `lib/features/media/data/repositories/media_repository_impl.dart` (Drift SQLite offline fallback and sync retry)
  - `lib/features/media/presentation/bloc/media_bloc.dart` (Media state machine & upload progress tracking)
  - `lib/features/media/presentation/screens/photo_viewer_screen.dart` (Interactive PhotoView with Invert/High Contrast radiograph filters)
  - `lib/features/media/presentation/widgets/camera_capture_sheet.dart` (Modal image selector, captioning, and in-flight progress)
  - `lib/features/media/presentation/widgets/diagnostic_media_gallery.dart` (Embedded case file media gallery with delete confirmation)
  - `test/features/media/image_compression_service_test.dart`
  - `test/features/media/r2_direct_uploader_test.dart`
  - `test/features/media/media_repository_impl_test.dart`
  - `test/features/media/media_bloc_test.dart`
  - `test/features/media/photo_viewer_screen_test.dart`
  - `test/features/media/camera_capture_sheet_test.dart`
  - `test/features/media/diagnostic_media_gallery_test.dart`
* **Backend Alignment & Real Protocol**:
  - Aligns with backend polymorphic `images` table (`id` UUID, `imageable_type`, `imageable_id`, `url`, `title`, `mime_type`, `file_size_bytes`).
  - Supports attaching diagnostic images to both `ClinicalProgressNote` and `ClinicalCase`.
* **Screen Request & Contract Testing Checklist (MANDATORY)**:
  - [x] **CameraCaptureSheet Requests**:
    - Direct HTTP PUT upload progress stream (0% to 100% progress indicator).
    - Image attachment request to `ClinicalProgressNote` or `ClinicalCase`.
    - Upload failure retry and offline storage queuing in Drift `media_upload_queue`.
  - [x] **PhotoViewerScreen**:
    - Full-screen pinch-to-zoom interactive viewer up to 5x.
    - Radiograph filter modes: Standard, Invert (Negative Film), and High Contrast enhancement.
* **Definition of Done**:
  - Clinical photos compress locally to WebP, upload directly to S3/R2 storage with progress indicator, and link to clinical cases; pinch-to-zoom viewer works smoothly; all 28 media tests and 213 total regression tests pass with 0 warnings.

---

#### Part 13-B: Multi-Clinic Switcher (Practice Selection & Tenant Re-authentication)
* **Branch**: `mobile/multi-clinic-switcher`
* **Status**: 🟢 Completed
* **Files Created / Modified**:
  - `lib/features/auth/presentation/widgets/clinic_switcher_bottom_sheet.dart` (Modal bottom sheet showing active practice badge, other practice cards, password prompt, and switcher button)
  - `lib/features/auth/presentation/widgets/clinic_switcher_pill.dart` (Interactive AppBar pill displaying active clinic with one-tap switcher modal opening)
  - `lib/features/auth/presentation/bloc/auth_event.dart` (`AuthClinicsRequested`, `AuthSwitchClinicRequested`)
  - `lib/features/auth/presentation/bloc/auth_state.dart` (`availableClinics`, `isSwitchingClinic`, `switchingError`, `copyWith`)
  - `lib/features/auth/presentation/bloc/auth_bloc.dart` (Tenancy switching handler with re-authentication and secure storage update)
  - `lib/features/clinical_cases/presentation/screens/cases_board_screen.dart` (AppBar switcher pill integration)
  - `lib/features/staff_profile/presentation/screens/doctor_profile_screen.dart` (Doctor profile clinic card and switch action)
  - `test/features/auth/clinic_switcher_test.dart` (Full unit & widget tests covering BLoC transitions, bottom sheet rendering, switch interaction, error shielding, and pill trigger)
* **Backend Alignment & Real Protocol**:
  - Re-authenticates via real backend `POST /api/v1/auth/login` scoped with target `X-Tenant-ID`.
  - Mints new tenant-scoped Sanctum Bearer token and updates `SecureStorageService` (`_kAuthToken`, `_kTenantId`).
  - Seamlessly updates `TenantInterceptor` so subsequent network requests are routed to the switched clinic practice.
* **Screen Request & Contract Testing Checklist (MANDATORY)**:
  - [x] **In-flight Loading State**: Disables switch buttons and displays progress bar during authentication.
  - [x] **Payload & Contract Integrity**: Verifies target tenant ID, password, and tenant-scoped login payload.
  - [x] **Success Transition**: Immediately updates active session, dismisses bottom sheet, and shows success snackbar.
  - [x] **Failure & Error Shielding**: Tests 401 unauthenticated and bad credentials shielded through `ClinicalErrorFormatter`.
* **Definition of Done**:
  - Multi-clinic veterinarians can view active and associated practices, seamlessly re-authenticate into another clinic, and have the app context immediately synchronize; all 8 switcher tests and all 225 project tests pass.

---

#### Part 14: Store Review & Launch Hardening
* **Branch**: `mobile/14-store-review-hardening`
* **Status**: 🟢 Completed
* **Files Created / Modified**:
  - `lib/features/settings/presentation/screens/delete_account_screen.dart` (App Store Guideline 5.1.1(v) self-service deletion)
  - `lib/features/settings/presentation/screens/medical_disclaimer_screen.dart` (App Store Guideline 1.4.1 veterinary regulatory disclaimer)
  - `ios/Runner/PrivacyInfo.xcprivacy` (Apple Required-Reason APIs and data collection declarations)
  - `lib/features/auth/data/auth_repository.dart` (`deleteAccount` contract & implementation on `DELETE /api/v1/auth/account`)
  - `lib/features/auth/presentation/bloc/auth_bloc.dart` & `auth_event.dart` (`AuthDeleteAccountRequested`)
  - `lib/features/staff_profile/presentation/screens/doctor_profile_screen.dart` ("Legal & Account Privacy" section with actions)
  - `lib/app/router/app_router.dart` (`/settings/disclaimer`, `/settings/delete-account` routes)
  - `test/features/settings/delete_account_screen_test.dart` (8 tests covering loading state, payload integrity, dialog confirmation, and shielded error feedback)
  - `test/features/settings/medical_disclaimer_screen_test.dart` (3 tests covering regulatory cards and dismiss interactions)
  - `test/features/staff_profile/doctor_profile_screen_test.dart` (Navigation integration tests)
  - `test/app/router/app_router_test.dart` (Router integration tests)
* **Backend Alignment & Real Protocol**:
  - Binds to backend `DELETE /api/v1/auth/account` with mandatory password verification.
  - Clears hardware-backed session storage upon deletion confirmation.
* **Screen Request & Contract Testing Checklist (MANDATORY)**:
  - [x] **DeleteAccountScreen Requests**:
    - Test `DELETE /api/v1/auth/account`: dual-confirmation modal, password confirmation payload, in-flight progress, local session purge from `FlutterSecureStorage`, redirect to login screen, and 401/422 error display.
* **Definition of Done**:
  - Self-service account deletion functions properly with real request test verification; medical disclaimers satisfy App Store Guideline 1.4.1; privacy manifest passes Required-Reason API standards; all 240 project tests pass with 0 errors and 0 analyzer warnings.

---

#### Part 15: Bilingual Localization (Arabic & English)
* **Branch**: `mobile/15-bilingual-localization`
* **Status**: 🟢 Completed
* **Full-Stack Parity & Backend Components (`/var/www/vet-manager`)**:
  - `app/Http/Middleware/SetLocaleMiddleware.php` (`Accept-Language` header parser & query parameter negotiator, `Content-Language` response header).
  - `bootstrap/app.php` (Registered in global middleware priority stack and middleware alias).
  - `lang/en/messages.php` & `lang/ar/messages.php` (Bilingual clinical dictionaries for cases, visits, triage, inventory, locked guards).
  - `lang/en/validation.php` & `lang/ar/validation.php` (Localized Laravel 11 validation messages).
  - `tests/Feature/LocalizationTest.php` (5 tests verifying header negotiation, query fallback, and localized validation errors).
  - Backend test verification: 118/118 tests passed (928 assertions).
* **Mobile Client Components (`/home/abdelrhaman/www/vet-manager-mobile`)**:
  - `pubspec.yaml` (`generate: true`) & `l10n.yaml` (Official Flutter `gen-l10n` configuration).
  - `lib/l10n/app_en.arb` & `lib/l10n/app_ar.arb` (Comprehensive bilingual strings covering clinical hierarchy, SOAP, triage, pharmacy, sync, auth).
  - `lib/core/localization/locale_state.dart` (`isArabic`, `isEnglish`, `textDirection`).
  - `lib/core/localization/locale_cubit.dart` (State management with secure storage persistence key `app_locale`).
  - `lib/core/network/locale_interceptor.dart` (Dio interceptor attaching `Accept-Language: en` or `ar` to outgoing requests).
  - `lib/core/network/api_client.dart` (Injected `localeProvider` and registered `LocaleInterceptor`).
  - `lib/app/theme/text_styles.dart` & `lib/app/theme/app_theme.dart` (Dynamic typography switching: Google Fonts `Cairo` for Arabic vs `Plus Jakarta Sans` for English).
  - `lib/app/app.dart` (Provided `LocaleCubit`, wired `BlocBuilder<LocaleCubit, LocaleState>` to `MaterialApp.router` with `supportedLocales`, `localizationsDelegates`, `locale`, and locale-aware theme).
  - `lib/core/localization/l10n_extensions.dart` (Ergonomic `context.l10n`, `formatSpecies`, `formatGender`, `formatPriority`, and `formatStatus`).
  - `lib/features/clients_patients/presentation/screens/create_patient_screen.dart` (Full Arabic localization of form headers, fields, species chips, gender dropdown, age/weight, microchip/ear tag, owner details, and submit action).
  - `lib/features/clients_patients/presentation/screens/patient_list_screen.dart` & `patient_card.dart` (Localized directory headers, search hint, species chips, FAB, and card metadata).
  - `lib/features/clients_patients/presentation/screens/patient_detail_screen.dart` (Localized tabs, delete confirmation dialog, action buttons).
  - `lib/features/clinical_cases/presentation/screens/clinic_home_screen.dart` (Localized bottom navigation items for Triage Cases and Patients).
  - `lib/features/clinical_cases/presentation/screens/cases_board_screen.dart` (Localized app bar, search hint, tooltips, and priority tabs: الكل، حرجة، عاجلة، عادية).
  - `lib/features/staff_profile/presentation/screens/doctor_profile_screen.dart` ("Preferences & Localization" section and blurred modal language switcher sheet).
  - `test/core/localization/locale_cubit_test.dart` (9 tests verifying state, persistence, fallbacks, and toggling).
  - `test/core/network/locale_interceptor_test.dart` (2 tests verifying `Accept-Language` header injection and preservation).
  - `test/core/localization/localization_screens_test.dart` (6 automated tests verifying Arabic and English rendering across CreatePatientScreen, CasesBoardScreen, and ClinicHomeScreen).
  - `test/features/staff_profile/doctor_profile_screen_test.dart` (Language selection and modal bottom sheet widget tests).
* **Definition of Done**:
  - Full Arabic and English parity across Backend and Mobile; dynamic RTL mirroring and Cairo typography; entire UI layer translated with zero hardcoded English leaks; 100% test coverage with 300 passing mobile tests and 0 `flutter analyze` issues.

---

### Phase 4: UI Modernization & Clinical Ergonomics

#### Part 16: Stitch Warm Clinical UI Modernization
* **Branch**: `feat/stitch-warm-clinical-ui`
* **Status**: 🟢 Completed
* **Design Inspiration**:
  - Google Stitch UI specifications (`/home/abdelrhaman/www/stitch_vet_clinical_encounter_screen`).
  - Strict preservation of the **3-Tier Clinical Hierarchy** (`Patient -> Case -> Visit`).
* **Design System & Token Upgrades**:
  - `lib/app/theme/app_colors.dart`: Added Stitch surface elevation scale (`surfaceContainerLowest`, `surfaceContainerLow`, `surfaceContainer`, `surfaceContainerHigh`, `surfaceContainerHighest`) and ultra-soft `warmAmbientShadow`.
  - `lib/app/theme/text_styles.dart`: Added `labelLarge`, `labelMedium`, and `labelSmall` tokens.
* **Component & Screen Modernizations**:
  - `lib/features/clinical_cases/presentation/widgets/case_card.dart`: Modernized queue card with animal avatar, triage priority badge, clock/relative time pill, chief complaint, reason tag, and direct "Open Visit" / "Triage" CTA.
  - `lib/features/clinical_cases/presentation/screens/cases_board_screen.dart`: Clinician Welcome Header ("Good morning, Dr. [Name]"), search bar, Quick Stats ribbon (Total Active, Critical, Triage Alert, Stable), Quick Action bar (+ New Case, Register Patient), Queue Section header, and Diagnostics Alerts preview.
  - `lib/features/clients_patients/presentation/screens/patient_detail_screen.dart`: Redesigned "Verified Alert" high-risk allergy banner, Demographics card with Patient ID header and age/weight/sex badges, Owner Contact card with avatar initials and Call / WhatsApp buttons, Case history cards with warm ambient shadows.
  - `lib/features/clinical_cases/presentation/widgets/visit_card.dart`: Bento layout with encounter ID, date/time badge, attending clinician pill, Mini Vitals Rail (TEMP, HEART RATE, RESP RATE), SOAP clinical preview snippet, administered medications tags, and "Continue Charting" / "View Full SOAP Record" CTA.
  - `lib/features/clinical_cases/presentation/screens/case_detail_screen.dart`: Stitch Case Master Bento layout with patient header, triage priority chip, Chief Complaint, Clinician & Admitted sub-metrics bento, Segmented Filter Chips (`All Visits`, `In Progress`, `Completed`), and chronological Visit timeline. Strictly zero diagnostic media galleries.
  - `lib/features/clinical_cases/presentation/screens/visit_detail_screen.dart`: Integrated horizontal scrollable Vitals Ribbon (`_buildQuickVitalsRibbon`) displaying Temp, Heart Rate, Resp Rate, BCS, and Pain score cards; dashed ergonomic `+ Add Dose` button; updated card shadows to `warmAmbientShadow`. Sole location for SOAP charting and diagnostic media uploads.
  - `lib/features/clinical_cases/presentation/widgets/soap_progress_card.dart`: Stitch 4-tier cards with colored letter pills (S amber, O emerald, A mint, P rose), character count indicators (`${content.length} chars`), and warm ambient shadow.
  - `lib/features/clinical_cases/presentation/widgets/dose_administration_card.dart`: Pill icon, green `✓ Administered` status badge, dose/route styling, timestamp, and clinician name.
  - `lib/features/staff_profile/presentation/screens/staff_management_screen.dart`: Added Stitch Clinic Division / "Facility Live" banner with live counters for active Clinicians and Vet Techs on site.
  - `lib/features/staff_profile/presentation/screens/doctor_profile_screen.dart`: Upgraded all section cards to warm ambient elevation.
* **Verification & Testing**:
  - `flutter analyze`: 0 issues found.
  - `flutter test`: 310/310 passed (100% test pass rate across all unit, widget, and BLoC tests).
* **Definition of Done**:
  - All screens match Google Stitch Warm Clinical aesthetic with full multi-visit support; zero breaking changes to existing Drift SQLite persistence, sync engine, or API contracts; strict 3-tier hierarchy preserved; 100% test pass rate.

---

### Phase 5: Internal Real-Time Notification System & Configurable Low-Stock Threshold

#### Part 17: Offline-First Notification Inbox, Reverb WebSockets, Threshold Settings & 24h Unsigned Visit Reminder
* **Status**: 🟢 Completed
* **Drift Schema & Persistence (`schemaVersion` 5)**:
  - `lib/database/tables/notifications_table.dart` & `lib/database/daos/notification_dao.dart`: Tenant- and user-scoped `notifications` table with offline `pendingReadSync` tracking and automatic read preservation across server refreshes.
  - `lib/database/app_database.dart`: Registered `NotificationsTable` + `NotificationDao` with `onUpgrade` migration for `schemaVersion = 5`.
* **Real-Time Reverb & Offline-First Repositories**:
  - `lib/core/config/app_env.dart` & `.env.example`: Added `REVERB_APP_KEY`, `REVERB_HOST`, `REVERB_PORT`, `REVERB_SCHEME`, and `reverbWsUri` (ws:8080 dev / wss:443 prod).
  - `lib/features/notifications/data/services/reverb_notification_service.dart`: Pure-Dart Pusher v7 / Laravel Reverb WebSocket client authenticating against `POST /api/v1/broadcasting/auth` for `private-tenant.{tenantId}.user.{userId}` and streaming `TenantNotificationCreated` events with guarded exponential backoff reconnect.
  - `lib/features/notifications/data/repositories/notification_repository_impl.dart`: Offline-first `INotificationRepository` syncing pending local reads and caching paginated notifications in Drift.
  - `lib/features/notifications/data/services/unsigned_visit_reminder_service.dart` & `CaseRepositoryImpl`: Schedules a local 24-hour reminder via `flutter_local_notifications` when an unsigned visit is created and cancels it immediately upon `signVisit()`.
* **Settings, Inbox UI & Deep Linking**:
  - `lib/features/settings/data/clinic_settings_repository.dart` & `DoctorProfileScreen`: Added `low_stock_threshold` numeric setting (`GET` / `PATCH /api/v1/clinic/settings`) restricted to `Owner` and `HeadVet` (`canManageClinicSettings`).
  - `lib/features/notifications/presentation/cubit/notification_cubit.dart`: Lifecycle-aware session orchestration (app resume/pause, connectivity reconnect, floating in-app banner with "View" action).
  - `lib/features/notifications/presentation/widgets/notification_bell_button.dart` & `NotificationsScreen`: AppBar unread badge, localized EN/AR inbox, deep linking to Cases/Patients/Details sheets, and auto-mark-read when opening assigned cases or patients directly.
  - `lib/l10n/app_en.arb` & `lib/l10n/app_ar.arb`: Full bilingual AR/EN strings generated via `flutter gen-l10n`.
* **Verification**:
  - `test/features/notifications/notification_system_test.dart`: Unit, Drift DAO, Reverb handshake, 24h local reminder, settings repository, and widget tests.

---

### Phase 6+: Modular Per-Task Documentation (`docs/tasks/`)
> [!NOTE]
> Parts 18+ are documented individually under [`docs/tasks/README.md`](./docs/tasks/README.md):
> - [Part 18: Medication Courses & Scheduled Doses (MAR)](./docs/tasks/part-18-medication-schedule-mar.md)
> - [Part 19: Daily & Weekly Clinical Plan + Clinic Services](./docs/tasks/part-19-clinical-care-plan.md)
> - [Part 20: Per-User Locale Persistence & Cross-Device Sync](./docs/tasks/part-20-user-locale-persistence.md)





### Part 23: Sales Invoices (Clinical Case & Pharmacy Billing — Online-Only)
- **Branch:** `feat/sales-invoices` → merged into `main`
- **Architecture:** Online-only billing feature (excluded from Drift SQLite and `/api/v1/sync/*`). Pre-flushes pending `SyncManager.syncNow()` mutations when opening a case for billing while online so newly administered offline doses appear immediately.
- **Key Files:**
  - `lib/features/billing_foundations/data/sales_invoices_repository.dart`: `SalesInvoiceModel`, `SalesInvoiceItemModel`, `UnbilledCaseSummaryModel`, `SalesServiceOption`, `SalesClientOption`, and `/api/v1/sales/*` endpoints.
  - `lib/features/billing_foundations/presentation/screens/sales_screen.dart`: Invoices list + Pending Cases tab (`unbilledCases`).
  - `lib/features/billing_foundations/presentation/screens/sales_form_screen.dart`: Auto-loads unbilled doses & completed care tasks, supports adding services & take-home pharmacy boxes (`PositiveIntInputFormatter`), per-line tax, discount, and default `paid` payment mode (`paid|partial|unpaid`).
  - `lib/features/billing_foundations/presentation/screens/sales_detail_screen.dart`: Invoice summary, Post Draft, Delete Draft, and Record Payment modal.
  - Wired into `main.dart`, `app.dart`, `app_router.dart`, `doctor_profile_screen.dart`, `case_detail_screen.dart`, and EN/AR ARB (`flutter gen-l10n`).
- **Verification:** `flutter analyze` (0 issues) & `flutter test` (`386/386` passed including `test/sales_invoices_test.dart`).

### Part 24: Direct Pharmacy Sales (Walk-in / OTC — Online-Only)
- **Branch:** `feat/pharmacy-direct-sales`
- **Architecture:** Extends the online-only Sales Invoices flow (`sales_invoices.sale_type = 'pharmacy'`) with walk-in customer support (`client_id` nullable, optional `customer_name` & `customer_phone`), enforcing full cash/card payment (`payment_mode = 'paid'`) for walk-in sales without a registered client.
- **Key Changes:**
  - `lib/features/billing_foundations/data/sales_invoices_repository.dart`: Added `saleType`, nullable `clientId`, `customerName`, `customerPhone`, `displayCustomerName`, and `saleType` filter in `listInvoices`.
  - `lib/app/router/app_router.dart`: Passes `type` query parameter (`?type=pharmacy`) into `SalesFormScreen(initialSaleType: ...)`.
  - `lib/features/billing_foundations/presentation/screens/sales_screen.dart`: Added `saleType` filter dropdown (`All Types`, `Clinical`, `Pharmacy`), `Pharmacy` / `Clinical` badges, `effectiveCustomerName` display, quick Pharmacy Sale AppBar button, and bottom-sheet type picker on FAB.
  - `lib/features/billing_foundations/presentation/screens/sales_form_screen.dart`: Added `initialSaleType` support (`pharmacy` mode defaults to Walk-in with `SegmentedButton`, optional name/phone, hides `Add Service`, locks payment mode to `paid` when Walk-in).
  - `lib/features/billing_foundations/presentation/screens/sales_detail_screen.dart`: Displays `Pharmacy Sale` / `Clinical Invoice` badge and `effectiveCustomerName` + `customerPhone`.
  - Added EN/AR ARB keys (`lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`) and regenerated `flutter gen-l10n`.
- **Verification:** `flutter analyze` (0 issues) & `flutter test` (all tests passing including new Pharmacy Direct Sale unit & widget tests in `test/sales_invoices_test.dart`).

### Part 25: Grouped Unbilled Doses & Care Tasks (Online-Only)
- **Branch:** `feat/grouped-unbilled-invoice-items`
- **Changes:**
  - `SalesInvoiceItemModel` (`lib/features/billing_foundations/data/sales_invoices_repository.dart`) parses and serializes `billable_ids` (`List<String>`) alongside `billable_id`.
  - `_DraftSaleLine` (`lib/features/billing_foundations/presentation/screens/sales_form_screen.dart`) forwards `billableIds` from `unbilled-items` into `POST /api/v1/sales` and `PUT /api/v1/sales/{id}` payloads so all grouped `DoseAdministration` and `ClinicalCareTask` records are linked in `sales_invoice_item_billables`.
- **Verification:** `flutter analyze` (0 issues) & `flutter test test/sales_invoices_test.dart`.
