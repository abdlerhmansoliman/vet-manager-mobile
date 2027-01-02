import '../../sync/sync_manager.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/screens/biometric_unlock_screen.dart';
import '../../features/auth/presentation/screens/smart_login_screen.dart';
import '../../features/showcase/presentation/screens/ui_showcase_screen.dart';

import '../../features/clients_patients/domain/repositories/patient_repository.dart';

import '../../features/clinical_cases/domain/repositories/case_repository.dart';
import '../../features/clinical_cases/presentation/screens/clinic_home_screen.dart';
import '../../features/clinical_cases/presentation/screens/case_detail_screen.dart';
import '../../features/clinical_cases/presentation/screens/case_summary_screen.dart';
import '../../features/clinical_cases/presentation/screens/visit_detail_screen.dart';
import '../../features/staff_profile/domain/entities/staff_entity.dart';
import '../../features/staff_profile/domain/repositories/staff_repository.dart';
import '../../features/staff_profile/presentation/screens/doctor_profile_screen.dart';
import '../../features/staff_profile/presentation/screens/staff_management_screen.dart';
import '../../features/media/domain/entities/diagnostic_image_entity.dart';
import '../../features/media/domain/repositories/media_repository.dart';
import '../../features/reproductive/domain/repositories/reproductive_repository.dart';
import '../../features/reproductive/presentation/screens/reproductive_case_detail_screen.dart';
import '../../features/media/presentation/screens/photo_viewer_screen.dart';
import '../../features/settings/data/clinic_settings_repository.dart';
import '../../features/settings/presentation/screens/delete_account_screen.dart';
import '../../features/settings/presentation/screens/medical_disclaimer_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/care_plan/presentation/screens/clinical_plan_screen.dart';
import '../../features/medications/presentation/screens/medication_record_screen.dart';
import '../../features/billing_foundations/presentation/screens/suppliers_screen.dart';
import '../../features/billing_foundations/presentation/screens/clinic_services_screen.dart';
import '../../features/sops/presentation/screens/clinic_sops_screen.dart';
import '../../features/sops/presentation/screens/clinic_sop_detail_screen.dart';
import '../../features/sops/presentation/screens/clinic_sop_form_screen.dart';
import '../../features/billing_foundations/presentation/screens/taxes_screen.dart';
import '../../features/billing_foundations/presentation/screens/discounts_screen.dart';
import '../../features/billing_foundations/presentation/screens/purchases_screen.dart';
import '../../features/billing_foundations/presentation/screens/purchase_return_detail_screen.dart';
import '../../features/billing_foundations/presentation/screens/purchase_return_form_screen.dart';
import '../../features/billing_foundations/presentation/screens/purchase_returns_screen.dart';
import '../../features/billing_foundations/presentation/screens/qty_adjustment_form_screen.dart';
import '../../features/billing_foundations/presentation/screens/qty_adjustments_screen.dart';
import '../../features/billing_foundations/presentation/screens/purchase_form_screen.dart';
import '../../features/billing_foundations/presentation/screens/purchase_detail_screen.dart';
import '../../features/billing_foundations/presentation/screens/sales_screen.dart';
import '../../features/billing_foundations/presentation/screens/sales_form_screen.dart';
import '../../features/billing_foundations/presentation/screens/sales_detail_screen.dart';
import '../../features/billing_foundations/presentation/screens/products_screen.dart';
import '../../features/billing_foundations/presentation/screens/product_detail_screen.dart';
import '../../features/billing_foundations/presentation/screens/product_edit_screen.dart';
import '../../features/auth/data/auth_repository.dart';

abstract class AppRoutes {
  static const String login = '/login';
  static const String biometricUnlock = '/biometric-unlock';
  static const String showcase = '/showcase';
  static const String patients = '/patients';
  static const String clients = '/clients';
  static const String cases = '/cases';
  static const String reproductive = '/reproductive';
  static const String clinicalPlan = '/clinical-plan';
  static const String menu = '/menu';
  static const String clinicServices = '/clinic-services';
  static const String sops = '/sops';
  static const String sopCreate = '/sops/create';
  static const String sopDetailRoute = '/sops/:id';
  static String sopDetail(String id) => '/sops/$id';
  static const String sopEditRoute = '/sops/:id/edit';
  static String sopEdit(String id) => '/sops/$id/edit';
  static const String medicationRecord = '/medication-record';
  static const String reproductiveCaseDetail = '/reproductive/:id';
  static const String caseDetail = '/cases/:id';
  static String caseMedicationsPath(String caseId) => '/cases/$caseId?tab=medications';
  static const String caseSummary = '/cases/:id/summary';
  static String caseSummaryPath(String caseId) => '/cases/$caseId/summary';
  static const String visitDetail = '/cases/:caseId/visits/:visitId';
  static String visitDetailPath(String caseId, String visitId) => '/cases/$caseId/visits/$visitId';
  static const String doctorProfile = '/profile';
  static const String staffManagement = '/staff';
  static const String photoViewer = '/photo-viewer';
  static const String deleteAccount = '/settings/delete-account';
  static const String medicalDisclaimer = '/settings/disclaimer';
  static const String notifications = '/notifications';
  static const String suppliers = '/suppliers';
  static const String taxes = '/taxes';
  static const String discounts = '/discounts';
  static const String purchases = '/purchases';
  static const String purchaseCreate = '/purchases/create';
  static const String purchaseDetailRoute = '/purchases/:id';
  static String purchaseDetail(String id) => '/purchases/$id';
  static const String purchaseEditRoute = '/purchases/:id/edit';
  static String purchaseEdit(String id) => '/purchases/$id/edit';
  static const String purchaseReturns = '/purchase-returns';
  static const String purchaseReturnCreate = '/purchase-returns/create';
  static const String purchaseReturnDetailRoute = '/purchase-returns/:id';
  static String purchaseReturnDetail(String id) => '/purchase-returns/$id';
  static const String purchaseReturnEditRoute = '/purchase-returns/:id/edit';
  static String purchaseReturnEdit(String id) => '/purchase-returns/$id/edit';
  static const String qtyAdjustments = '/qty-adjustments';
  static const String qtyAdjustmentCreate = '/qty-adjustments/create';
  static const String sales = '/sales';
  static const String saleCreate = '/sales/create';
  static const String saleDetailRoute = '/sales/:id';
  static String saleDetail(String id) => '/sales/$id';
  static const String saleEditRoute = '/sales/:id/edit';
  static String saleEdit(String id) => '/sales/$id/edit';
  static const String products = '/products';
  static const String productDetailRoute = '/products/:id';
  static String productDetail(String id) => '/products/$id';
  static const String productEditRoute = '/products/:id/edit';
  static String productEdit(String id) => '/products/$id/edit';
  static const String home = '/';
}

class AppRouter {
  final AuthBloc _authBloc;
  final IAuthRepository? _authRepository;
  final IPatientRepository? _patientRepository;
  final ICaseRepository? _caseRepository;
  final IStaffRepository? _staffRepository;
  final IMediaRepository? _mediaRepository;
  final IReproductiveRepository? _reproductiveRepository;
  final IClinicSettingsRepository? _clinicSettingsRepository;
  final SyncManager? _syncManager;

  AppRouter({
    required AuthBloc authBloc,
    IAuthRepository? authRepository,
    IPatientRepository? patientRepository,
    ICaseRepository? caseRepository,
    IStaffRepository? staffRepository,
    IMediaRepository? mediaRepository,
    IReproductiveRepository? reproductiveRepository,
    IClinicSettingsRepository? clinicSettingsRepository,
    SyncManager? syncManager,
  })  : _authBloc = authBloc,
        _authRepository = authRepository,
        _patientRepository = patientRepository,
        _caseRepository = caseRepository,
        _staffRepository = staffRepository,
        _mediaRepository = mediaRepository,
        _reproductiveRepository = reproductiveRepository,
        _clinicSettingsRepository = clinicSettingsRepository,
        _syncManager = syncManager;

  late final GoRouter router = GoRouter(
    initialLocation: AppRoutes.login,
    refreshListenable: GoRouterRefreshStream(_authBloc.stream),
    redirect: (BuildContext context, GoRouterState state) {
      final authState = _authBloc.state;
      final isLoggingIn = state.matchedLocation == AppRoutes.login;
      final isBiometric = state.matchedLocation == AppRoutes.biometricUnlock;
      final isShowcase = state.matchedLocation == AppRoutes.showcase;

      // Allow developer/user to explore showcase screen freely
      if (isShowcase) return null;

      // Unauthenticated users are directed to password sign-in
      if (authState is AuthUnauthenticated || authState is AuthInitial) {
        if (!isLoggingIn) {
          return AppRoutes.login;
        }
        return null;
      }

      // Biometric lock screen is bypassed per user request; route to login
      if (isBiometric) {
        return AppRoutes.login;
      }

      // Authenticated users go directly to the main Clinic workspace
      if (authState is AuthAuthenticated) {
        if (isLoggingIn || isBiometric || state.matchedLocation == AppRoutes.home) {
          return AppRoutes.cases;
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const SmartLoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.biometricUnlock,
        builder: (context, state) {
          final authState = _authBloc.state;
          String? doctorName;
          String? clinicName;
          if (authState is AuthBiometricUnlockRequired) {
            doctorName = authState.doctorName;
            clinicName = authState.clinicName;
          }
          return BiometricUnlockScreen(
            doctorName: doctorName,
            clinicName: clinicName,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.showcase,
        builder: (context, state) => const UiShowcaseScreen(),
      ),
      GoRoute(
        path: AppRoutes.patients,
        builder: (context, state) {
          return ClinicHomeScreen(
            initialIndex: 1,
            caseRepository: _caseRepository,
            patientRepository: _patientRepository,
            mediaRepository: _mediaRepository,
            reproductiveRepository: _reproductiveRepository,
            syncManager: _syncManager,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.clients,
        builder: (context, state) {
          return ClinicHomeScreen(
            initialIndex: 3,
            caseRepository: _caseRepository,
            patientRepository: _patientRepository,
            mediaRepository: _mediaRepository,
            reproductiveRepository: _reproductiveRepository,
            syncManager: _syncManager,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.cases,
        builder: (context, state) {
          return ClinicHomeScreen(
            initialIndex: 0,
            caseRepository: _caseRepository,
            patientRepository: _patientRepository,
            mediaRepository: _mediaRepository,
            reproductiveRepository: _reproductiveRepository,
            syncManager: _syncManager,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.reproductive,
        builder: (context, state) {
          return ClinicHomeScreen(
            initialIndex: 2,
            caseRepository: _caseRepository,
            patientRepository: _patientRepository,
            mediaRepository: _mediaRepository,
            reproductiveRepository: _reproductiveRepository,
            syncManager: _syncManager,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.clinicalPlan,
        builder: (context, state) {
          final dateParam = state.uri.queryParameters['date'];
          if (dateParam != null && dateParam.isNotEmpty) {
            return ClinicalPlanScreen(initialDate: dateParam);
          }
          return ClinicHomeScreen(
            initialIndex: 4,
            caseRepository: _caseRepository,
            patientRepository: _patientRepository,
            mediaRepository: _mediaRepository,
            reproductiveRepository: _reproductiveRepository,
            syncManager: _syncManager,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.menu,
        builder: (context, state) {
          return ClinicHomeScreen(
            initialIndex: 5,
            caseRepository: _caseRepository,
            patientRepository: _patientRepository,
            mediaRepository: _mediaRepository,
            reproductiveRepository: _reproductiveRepository,
            syncManager: _syncManager,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.clinicServices,
        builder: (context, state) {
          return ClinicServicesScreen(syncManager: _syncManager);
        },
      ),
      GoRoute(
        path: AppRoutes.medicationRecord,
        builder: (context, state) {
          return MedicationRecordScreen(syncManager: _syncManager);
        },
      ),
      GoRoute(
        path: AppRoutes.reproductiveCaseDetail,
        builder: (context, state) {
          final caseId = state.pathParameters['id'] ?? '';
          return ReproductiveCaseDetailScreen(
            caseId: caseId,
            repository: _reproductiveRepository!,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.caseDetail,
        builder: (context, state) {
          final caseId = state.pathParameters['id'] ?? '';
          final initialSection = state.uri.queryParameters['tab'] == 'medications' ? 1 : 0;
          return CaseDetailScreen(
            caseId: caseId,
            repository: _caseRepository,
            mediaRepository: _mediaRepository,
            initialSection: initialSection,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.caseSummary,
        builder: (context, state) {
          final caseId = state.pathParameters['id'] ?? '';
          return CaseSummaryScreen(
            caseId: caseId,
            repository: _caseRepository,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.visitDetail,
        builder: (context, state) {
          final caseId = state.pathParameters['caseId'] ?? '';
          final visitId = state.pathParameters['visitId'] ?? '';
          return VisitDetailScreen(
            caseId: caseId,
            visitId: visitId,
            caseRepository: _caseRepository,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.photoViewer,
        builder: (context, state) {
          final image = state.extra as DiagnosticImageEntity;
          return PhotoViewerScreen(image: image);
        },
      ),
      GoRoute(
        path: AppRoutes.doctorProfile,
        builder: (context, state) {
          final extra = state.extra;
          StaffEntity? doctor;
          String? doctorId = state.uri.queryParameters['id'] ?? state.uri.queryParameters['doctorId'];

          if (extra is StaffEntity) {
            doctor = extra;
            doctorId = extra.id;
          } else if (extra is String && extra.isNotEmpty) {
            doctorId = extra;
          }

          if (doctor == null && _authBloc.state is AuthAuthenticated) {
            final authUser = (_authBloc.state as AuthAuthenticated).session.user;
            if (doctorId == null || doctorId == authUser.id) {
              doctorId = authUser.id;
              doctor = StaffEntity.fromAuthUser(authUser);
            }
          }

          return DoctorProfileScreen(
            doctorId: doctorId,
            initialDoctor: doctor,
            repository: _staffRepository,
            clinicSettingsRepository: _clinicSettingsRepository,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.staffManagement,
        builder: (context, state) {
          return StaffManagementScreen(
            repository: _staffRepository,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.medicalDisclaimer,
        builder: (context, state) => const MedicalDisclaimerScreen(),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.suppliers,
        builder: (context, state) => const SuppliersScreen(),
      ),
      GoRoute(
        path: AppRoutes.taxes,
        builder: (context, state) => const TaxesScreen(),
      ),
      GoRoute(
        path: AppRoutes.discounts,
        builder: (context, state) => const DiscountsScreen(),
      ),
      GoRoute(
        path: AppRoutes.purchases,
        builder: (context, state) => const PurchasesScreen(),
      ),
      GoRoute(
        path: AppRoutes.purchaseReturns,
        builder: (context, state) => const PurchaseReturnsScreen(),
      ),
      GoRoute(
        path: AppRoutes.purchaseReturnCreate,
        builder: (context, state) => PurchaseReturnFormScreen(
          initialPurchaseInvoiceId:
              state.uri.queryParameters['purchase_invoice_id'],
        ),
      ),
      GoRoute(
        path: AppRoutes.purchaseReturnDetailRoute,
        builder: (context, state) => PurchaseReturnDetailScreen(
          returnId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.purchaseReturnEditRoute,
        builder: (context, state) => PurchaseReturnFormScreen(
          returnId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.qtyAdjustments,
        builder: (context, state) => const QtyAdjustmentsScreen(),
      ),
      GoRoute(
        path: AppRoutes.qtyAdjustmentCreate,
        builder: (context, state) => const QtyAdjustmentFormScreen(),
      ),
      GoRoute(
        path: AppRoutes.purchaseCreate,
        builder: (context, state) => const PurchaseFormScreen(),
      ),
      GoRoute(
        path: AppRoutes.purchaseDetailRoute,
        builder: (context, state) => PurchaseDetailScreen(
          invoiceId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.purchaseEditRoute,
        builder: (context, state) => PurchaseFormScreen(
          invoiceId: state.pathParameters['id'],
        ),
      ),
      GoRoute(
        path: AppRoutes.sales,
        builder: (context, state) => const SalesScreen(),
      ),
      GoRoute(
        path: AppRoutes.saleCreate,
        builder: (context, state) => SalesFormScreen(
          initialCaseId: state.uri.queryParameters['case_id'],
          initialSaleType: state.uri.queryParameters['type'],
        ),
      ),
      GoRoute(
        path: AppRoutes.saleDetailRoute,
        builder: (context, state) => SalesDetailScreen(
          invoiceId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.saleEditRoute,
        builder: (context, state) => SalesFormScreen(
          invoiceId: state.pathParameters['id'],
        ),
      ),
      GoRoute(
        path: AppRoutes.products,
        builder: (context, state) => const ProductsScreen(),
      ),
      GoRoute(
        path: AppRoutes.productDetailRoute,
        builder: (context, state) => ProductDetailScreen(
          productId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.productEditRoute,
        builder: (context, state) => ProductEditScreen(
          productId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.sops,
        builder: (context, state) => const ClinicSopsScreen(),
      ),
      GoRoute(
        path: AppRoutes.sopCreate,
        builder: (context, state) => const ClinicSopFormScreen(),
      ),
      GoRoute(
        path: AppRoutes.sopDetailRoute,
        builder: (context, state) => ClinicSopDetailScreen(
          sopId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.sopEditRoute,
        builder: (context, state) => ClinicSopFormScreen(
          sopId: state.pathParameters['id'],
        ),
      ),
      GoRoute(
        path: AppRoutes.deleteAccount,
        builder: (context, state) {
          return DeleteAccountScreen(
            authRepository: _authRepository,
            authBloc: _authBloc,
          );
        },
      ),
    ],
  );
}

/// Helper class to convert a stream into a [Listenable] for [GoRouter].
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    stream.listen((_) => notifyListeners());
  }
}
