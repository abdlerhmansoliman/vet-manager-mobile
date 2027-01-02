import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app/app.dart';
import 'core/localization/locale_cubit.dart';
import 'core/network/api_client.dart';
import 'core/storage/secure_storage_service.dart';
import 'database/app_database.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/clients_patients/data/repositories/patient_repository_impl.dart';
import 'features/clinical_cases/data/repositories/case_repository_impl.dart';
import 'features/media/data/repositories/media_repository_impl.dart';
import 'features/reproductive/domain/repositories/reproductive_repository.dart';
import 'features/notifications/data/repositories/notification_repository_impl.dart';
import 'features/notifications/data/services/reverb_notification_service.dart';
import 'features/notifications/data/services/medication_reminder_service.dart';
import 'features/notifications/data/services/care_plan_reminder_service.dart';
import 'features/notifications/data/services/unsigned_visit_reminder_service.dart';
import 'features/notifications/presentation/cubit/notification_cubit.dart';
import 'features/medications/data/medication_schedule_repository.dart';
import 'features/care_plan/data/care_plan_repository.dart';
import 'features/billing_foundations/data/billing_foundations_repository.dart';
import 'features/billing_foundations/data/clinic_services_repository.dart';
import 'features/sops/data/clinic_sops_repository.dart';
import 'features/billing_foundations/data/purchase_invoices_repository.dart';
import 'features/billing_foundations/data/purchase_returns_repository.dart';
import 'features/billing_foundations/data/qty_adjustments_repository.dart';
import 'features/billing_foundations/data/sales_invoices_repository.dart';
import 'features/settings/data/clinic_settings_repository.dart';
import 'features/staff_profile/data/repositories/staff_repository_impl.dart';
import 'sync/conflict_resolver.dart';
import 'sync/sync_manager.dart';
import 'sync/sync_pull_service.dart';
import 'sync/sync_queue_dispatcher.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Edge-to-Edge System Navigation for Android 15 & iOS
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  final db = AppDatabase();
  final storageService = SecureStorageService();
  late final ApiClient apiClient;
  final localeCubit = LocaleCubit(
    storageService: storageService,
    autoLoad: false,
    onLocaleChanged: (code) async {
      final token = await storageService.getAuthToken();
      if (token != null && token.isNotEmpty) {
        await apiClient.patch<Map<String, dynamic>>(
          '/auth/locale',
          data: {'locale': code},
        );
      }
    },
  );
  await localeCubit.loadPersistedLocale();

  apiClient = ApiClient(
    storageService: storageService,
    localeProvider: () => localeCubit.state.locale.languageCode,
  );
  final authRepo = AuthRepository(
    apiClient: apiClient,
    storageService: storageService,
  );
  final conflictResolver = ConflictResolver(db: db);

  final reminderService = UnsignedVisitReminderService();
  final medicationReminderService = MedicationReminderService();
  final carePlanReminderService = CarePlanReminderService();

  final queueDispatcher = SyncQueueDispatcher(
    apiClient: apiClient,
    db: db,
    conflictResolver: conflictResolver,
  );

  final pullService = SyncPullService(
    apiClient: apiClient,
    db: db,
    conflictResolver: conflictResolver,
    storageService: storageService,
    medicationReminderService: medicationReminderService,
    carePlanReminderService: carePlanReminderService,
  );

  final syncManager = SyncManager(
    queueDispatcher: queueDispatcher,
    pullService: pullService,
    db: db,
    storageService: storageService,
  );

  final notificationRepo = NotificationRepositoryImpl(
    dao: db.notificationDao,
    apiClient: apiClient,
  );
  final reverbService = ReverbNotificationService(apiClient: apiClient);
  final notificationCubit = NotificationCubit(
    repository: notificationRepo,
    reverbService: reverbService,
    reminderService: reminderService,
    db: db,
  );
  final clinicSettingsRepo = ClinicSettingsRepository(
    apiClient: apiClient,
    storageService: storageService,
  );

  final patientRepo = PatientRepositoryImpl(
    dao: db.clientPatientDao,
    storageService: storageService,
    syncManager: syncManager,
  );
  final caseRepo = CaseRepositoryImpl(
    dao: db.clinicalCaseDao,
    storageService: storageService,
    apiClient: apiClient,
    reminderService: reminderService,
  );

  final staffRepo = StaffRepositoryImpl(apiClient: apiClient);
  final mediaRepo = MediaRepositoryImpl(
    apiClient: apiClient,
    db: db,
    storageService: storageService,
  );
  final reproductiveRepo = ReproductiveRepositoryImpl(
    db: db,
    dao: db.reproductiveDao,
    storageService: storageService,
    apiClient: apiClient,
    syncManager: syncManager,
  );
  final medicationScheduleRepo = MedicationScheduleRepositoryImpl(
    dao: db.medicationScheduleDao,
    storageService: storageService,
    reminderService: medicationReminderService,
    syncManager: syncManager,
  );
  final carePlanRepo = CarePlanRepositoryImpl(
    dao: db.carePlanDao,
    storageService: storageService,
    reminderService: carePlanReminderService,
    syncManager: syncManager,
  );
  final billingFoundationsRepo = BillingFoundationsRepository(
    apiClient: apiClient,
  );
  final clinicServicesRepo = ClinicServicesRepository(
    apiClient: apiClient,
  );
  final clinicSopsRepo = ClinicSopsRepository(
    apiClient: apiClient,
  );
  final purchaseInvoicesRepo = PurchaseInvoicesRepository(
    apiClient: apiClient,
  );
  final purchaseReturnsRepo = PurchaseReturnsRepository(
    apiClient: apiClient,
  );
  final qtyAdjustmentsRepo = QtyAdjustmentsRepository(
    apiClient: apiClient,
  );
  final salesInvoicesRepo = SalesInvoicesRepository(
    apiClient: apiClient,
  );

  runApp(VetManagerApp(
    authRepository: authRepo,
    localeCubit: localeCubit,
    patientRepository: patientRepo,
    caseRepository: caseRepo,
    staffRepository: staffRepo,
    mediaRepository: mediaRepo,
    reproductiveRepository: reproductiveRepo,
    medicationScheduleRepository: medicationScheduleRepo,
    carePlanRepository: carePlanRepo,
    billingFoundationsRepository: billingFoundationsRepo,
    clinicServicesRepository: clinicServicesRepo,
    clinicSopsRepository: clinicSopsRepo,
    purchaseInvoicesRepository: purchaseInvoicesRepo,
    purchaseReturnsRepository: purchaseReturnsRepo,
    qtyAdjustmentsRepository: qtyAdjustmentsRepo,
    salesInvoicesRepository: salesInvoicesRepo,
    notificationRepository: notificationRepo,
    clinicSettingsRepository: clinicSettingsRepo,
    notificationCubit: notificationCubit,
    unsignedVisitReminderService: reminderService,
    medicationReminderService: medicationReminderService,
    carePlanReminderService: carePlanReminderService,
    syncManager: syncManager,
  ));
}
