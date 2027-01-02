import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/localization/l10n_extensions.dart';
import '../core/localization/locale_cubit.dart';
import '../core/localization/locale_state.dart';
import '../core/storage/secure_storage_service.dart';
import '../features/auth/data/auth_repository.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/auth/presentation/bloc/auth_event.dart';
import '../features/auth/presentation/bloc/auth_state.dart';
import '../features/clients_patients/domain/repositories/patient_repository.dart';
import '../features/clinical_cases/domain/repositories/case_repository.dart';
import '../features/media/domain/repositories/media_repository.dart';
import '../features/reproductive/domain/repositories/reproductive_repository.dart';
import '../features/medications/data/medication_schedule_repository.dart';
import '../features/care_plan/data/care_plan_repository.dart';
import '../features/billing_foundations/data/billing_foundations_repository.dart';
import '../features/billing_foundations/data/clinic_services_repository.dart';
import '../features/sops/data/clinic_sops_repository.dart';
import '../features/billing_foundations/data/purchase_invoices_repository.dart';
import '../features/billing_foundations/data/purchase_returns_repository.dart';
import '../features/billing_foundations/data/qty_adjustments_repository.dart';
import '../features/billing_foundations/data/sales_invoices_repository.dart';
import '../features/notifications/data/services/medication_reminder_service.dart';
import '../features/notifications/data/services/care_plan_reminder_service.dart';
import '../features/notifications/data/services/unsigned_visit_reminder_service.dart';
import '../features/notifications/domain/entities/notification_entity.dart';
import '../features/notifications/domain/repositories/notification_repository.dart';
import '../features/notifications/presentation/cubit/notification_cubit.dart';
import '../features/notifications/presentation/cubit/notification_state.dart';
import '../features/settings/data/clinic_settings_repository.dart';
import '../features/staff_profile/domain/repositories/staff_repository.dart';
import '../l10n/app_localizations.dart';
import '../sync/sync_manager.dart';
import 'router/app_router.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'theme/text_styles.dart';

/// Root Application Widget for VetManager Mobile Client.
class VetManagerApp extends StatefulWidget {
  final IAuthRepository? authRepository;
  final AuthBloc? authBloc;
  final LocaleCubit? localeCubit;
  final IPatientRepository? patientRepository;
  final ICaseRepository? caseRepository;
  final IStaffRepository? staffRepository;
  final IMediaRepository? mediaRepository;
  final IReproductiveRepository? reproductiveRepository;
  final IMedicationScheduleRepository? medicationScheduleRepository;
  final ICarePlanRepository? carePlanRepository;
  final IBillingFoundationsRepository? billingFoundationsRepository;
  final IClinicServicesRepository? clinicServicesRepository;
  final IClinicSopsRepository? clinicSopsRepository;
  final IPurchaseInvoicesRepository? purchaseInvoicesRepository;
  final IPurchaseReturnsRepository? purchaseReturnsRepository;
  final IQtyAdjustmentsRepository? qtyAdjustmentsRepository;
  final ISalesInvoicesRepository? salesInvoicesRepository;
  final INotificationRepository? notificationRepository;
  final IClinicSettingsRepository? clinicSettingsRepository;
  final NotificationCubit? notificationCubit;
  final UnsignedVisitReminderService? unsignedVisitReminderService;
  final MedicationReminderService? medicationReminderService;
  final CarePlanReminderService? carePlanReminderService;
  final SyncManager? syncManager;

  const VetManagerApp({
    super.key,
    this.authRepository,
    this.authBloc,
    this.localeCubit,
    this.patientRepository,
    this.caseRepository,
    this.staffRepository,
    this.mediaRepository,
    this.reproductiveRepository,
    this.medicationScheduleRepository,
    this.carePlanRepository,
    this.billingFoundationsRepository,
    this.clinicServicesRepository,
    this.clinicSopsRepository,
    this.purchaseInvoicesRepository,
    this.purchaseReturnsRepository,
    this.qtyAdjustmentsRepository,
    this.salesInvoicesRepository,
    this.notificationRepository,
    this.clinicSettingsRepository,
    this.notificationCubit,
    this.unsignedVisitReminderService,
    this.medicationReminderService,
    this.carePlanReminderService,
    this.syncManager,
  });

  @override
  State<VetManagerApp> createState() => _VetManagerAppState();
}

class _VetManagerAppState extends State<VetManagerApp> with WidgetsBindingObserver {
  late final AuthBloc _authBloc;
  late final LocaleCubit _localeCubit;
  late final AppRouter _appRouter;
  StreamSubscription<SyncState>? _syncSub;
  bool _wasOnline = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _authBloc = widget.authBloc ??
        AuthBloc(
          authRepository: widget.authRepository ?? AuthRepository(),
        );

    _localeCubit = widget.localeCubit ??
        LocaleCubit(storageService: SecureStorageService());

    _appRouter = AppRouter(
      authBloc: _authBloc,
      authRepository: widget.authRepository,
      patientRepository: widget.patientRepository,
      caseRepository: widget.caseRepository,
      staffRepository: widget.staffRepository,
      mediaRepository: widget.mediaRepository,
      reproductiveRepository: widget.reproductiveRepository,
      clinicSettingsRepository: widget.clinicSettingsRepository,
      syncManager: widget.syncManager,
    );

    widget.unsignedVisitReminderService?.initialize(
      onNotificationTap: _handleLocalReminderTap,
    );
    widget.medicationReminderService?.initialize(
      onNotificationTap: _handleLocalReminderTap,
    );
    widget.carePlanReminderService?.initialize(
      onNotificationTap: _handleLocalReminderTap,
    );

    if (widget.syncManager != null) {
      _wasOnline = widget.syncManager!.currentState.isOnline;
      _syncSub = widget.syncManager!.stateStream.listen((syncState) {
        if (!_wasOnline && syncState.isOnline) {
          widget.notificationCubit?.onNetworkReconnected();
        }
        _wasOnline = syncState.isOnline;
      });
    }

    _authBloc.add(const AuthCheckRequested());
  }

  void _handleLocalReminderTap(String? payload) {
    if (payload == null || payload.isEmpty) return;
    try {
      final decoded = jsonDecode(payload);
      if (decoded is Map) {
        final type = decoded['type']?.toString() ?? '';
        final caseId = decoded['case_id']?.toString() ?? '';
        final visitId = decoded['visit_id']?.toString() ?? '';
        final dateStr = decoded['date']?.toString() ?? '';
        if (type == 'clinical_plan_digest' || type == 'clinical_plan_task') {
          final target = dateStr.isNotEmpty
              ? '${AppRoutes.clinicalPlan}?date=$dateStr'
              : AppRoutes.clinicalPlan;
          _appRouter.router.push(target);
        } else if (caseId.isNotEmpty && visitId.isNotEmpty) {
          _appRouter.router.push(AppRoutes.visitDetailPath(caseId, visitId));
        } else if (caseId.isNotEmpty && (type == 'medication_dose_due' || visitId.isEmpty)) {
          _appRouter.router.push('/cases/$caseId');
        }
      }
    } catch (_) {}
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      widget.notificationCubit?.onAppResumed();
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      widget.notificationCubit?.onAppPaused();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _syncSub?.cancel();
    if (widget.authBloc == null) {
      _authBloc.close();
    }
    if (widget.localeCubit == null) {
      _localeCubit.close();
    }
    super.dispose();
  }

  void _handleBannerTap(NotificationEntity banner) {
    final cubit = widget.notificationCubit;
    cubit?.dismissBanner();
    if (!banner.isRead) {
      cubit?.markAsRead(banner.id);
    }

    if (banner.entityType == 'clinical_plan') {
      _appRouter.router.push(AppRoutes.clinicalPlan);
    } else if (banner.entityType == 'case' && banner.entityId.isNotEmpty) {
      _appRouter.router.push('/cases/${banner.entityId}');
    } else {
      _appRouter.router.push(AppRoutes.notifications);
    }
  }

  @override
  Widget build(BuildContext context) {
    final repoProviders = <RepositoryProvider<dynamic>>[
      if (widget.caseRepository != null)
        RepositoryProvider<ICaseRepository>.value(value: widget.caseRepository!),
      if (widget.patientRepository != null)
        RepositoryProvider<IPatientRepository>.value(value: widget.patientRepository!),
      if (widget.staffRepository != null)
        RepositoryProvider<IStaffRepository>.value(value: widget.staffRepository!),
      if (widget.mediaRepository != null)
        RepositoryProvider<IMediaRepository>.value(value: widget.mediaRepository!),
      if (widget.reproductiveRepository != null)
        RepositoryProvider<IReproductiveRepository>.value(value: widget.reproductiveRepository!),
      if (widget.medicationScheduleRepository != null)
        RepositoryProvider<IMedicationScheduleRepository>.value(
          value: widget.medicationScheduleRepository!,
        ),
      if (widget.carePlanRepository != null)
        RepositoryProvider<ICarePlanRepository>.value(
          value: widget.carePlanRepository!,
        ),
      if (widget.billingFoundationsRepository != null)
        RepositoryProvider<IBillingFoundationsRepository>.value(
          value: widget.billingFoundationsRepository!,
        ),
      if (widget.clinicServicesRepository != null)
        RepositoryProvider<IClinicServicesRepository>.value(
          value: widget.clinicServicesRepository!,
        ),
      if (widget.clinicSopsRepository != null)
        RepositoryProvider<IClinicSopsRepository>.value(
          value: widget.clinicSopsRepository!,
        ),
      if (widget.purchaseInvoicesRepository != null)
        RepositoryProvider<IPurchaseInvoicesRepository>.value(
          value: widget.purchaseInvoicesRepository!,
        ),
      if (widget.purchaseReturnsRepository != null)
        RepositoryProvider<IPurchaseReturnsRepository>.value(
          value: widget.purchaseReturnsRepository!,
        ),
      if (widget.qtyAdjustmentsRepository != null)
        RepositoryProvider<IQtyAdjustmentsRepository>.value(
          value: widget.qtyAdjustmentsRepository!,
        ),
      if (widget.salesInvoicesRepository != null)
        RepositoryProvider<ISalesInvoicesRepository>.value(
          value: widget.salesInvoicesRepository!,
        ),
      if (widget.notificationRepository != null)
        RepositoryProvider<INotificationRepository>.value(
          value: widget.notificationRepository!,
        ),
      if (widget.clinicSettingsRepository != null)
        RepositoryProvider<IClinicSettingsRepository>.value(
          value: widget.clinicSettingsRepository!,
        ),
    ];

    final blocProviders = <BlocProvider<dynamic>>[
      BlocProvider<AuthBloc>.value(value: _authBloc),
      BlocProvider<LocaleCubit>.value(value: _localeCubit),
      if (widget.notificationCubit != null)
        BlocProvider<NotificationCubit>.value(value: widget.notificationCubit!),
    ];

    final app = MultiBlocProvider(
      providers: blocProviders,
      child: MultiBlocListener(
        listeners: [
          BlocListener<AuthBloc, AuthState>(
            listener: (context, authState) {
              if (authState is AuthAuthenticated) {
                unawaited(
                  _localeCubit
                      .syncFromServerIfUnset(authState.session.user.locale)
                      .then((_) {
                    final localeCode = _localeCubit.state.locale.languageCode;
                    widget.notificationCubit?.startSession(
                      tenantId: authState.session.tenant.id,
                      userId: authState.session.user.id,
                      localeCode: localeCode,
                    );
                    unawaited(
                      widget.medicationScheduleRepository?.reconcileReminders(localeCode: localeCode) ??
                          Future<void>.value(),
                    );
                    unawaited(
                      widget.carePlanRepository?.reconcileReminders(localeCode: localeCode) ??
                          Future<void>.value(),
                    );
                  }),
                );
              } else if (authState is AuthUnauthenticated) {
                widget.notificationCubit?.stopSession();
              }
            },
          ),
          BlocListener<LocaleCubit, LocaleState>(
            listener: (context, localeState) {
              if (_authBloc.state is AuthAuthenticated) {
                final localeCode = localeState.locale.languageCode;
                unawaited(
                  widget.medicationScheduleRepository?.reconcileReminders(localeCode: localeCode) ??
                      Future<void>.value(),
                );
                unawaited(
                  widget.carePlanRepository?.reconcileReminders(localeCode: localeCode) ??
                      Future<void>.value(),
                );
              }
            },
          ),
        ],
        child: BlocBuilder<LocaleCubit, LocaleState>(
          builder: (context, localeState) {
            return MaterialApp.router(
              title: 'VetManager',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightThemeForLocale(localeState.locale),
              darkTheme: AppTheme.darkTheme,
              themeMode: ThemeMode.light,
              locale: localeState.locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              routerConfig: _appRouter.router,
              builder: (context, child) {
                final cubit = widget.notificationCubit;
                if (cubit == null) {
                  return child ?? const SizedBox.shrink();
                }

                return Stack(
                  children: [
                    if (child != null) child,
                    BlocBuilder<NotificationCubit, NotificationState>(
                      bloc: cubit,
                      buildWhen: (prev, curr) => prev.latestBanner != curr.latestBanner,
                      builder: (bannerContext, notifState) {
                        final banner = notifState.latestBanner;
                        if (banner == null) return const SizedBox.shrink();
                        return _InAppNotificationBanner(
                          notification: banner,
                          onView: () => _handleBannerTap(banner),
                          onDismiss: cubit.dismissBanner,
                        );
                      },
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );

    if (repoProviders.isEmpty) {
      return app;
    }

    return MultiRepositoryProvider(
      providers: repoProviders,
      child: app,
    );
  }
}

class _InAppNotificationBanner extends StatelessWidget {
  final NotificationEntity notification;
  final VoidCallback onView;
  final VoidCallback onDismiss;

  const _InAppNotificationBanner({
    required this.notification,
    required this.onView,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final localeCode = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';
    final l10n = context.l10n;

    return Positioned(
      top: MediaQuery.of(context).padding.top + 8,
      left: 12,
      right: 12,
      child: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(14),
        color: AppColors.surfaceWhite,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.primaryEmerald.withValues(alpha: 0.45),
              width: 1.2,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryEmerald.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.notifications_active_rounded,
                  color: AppColors.primaryEmerald,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.localizedTitle(localeCode),
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.textCharcoal,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      notification.localizedBody(localeCode),
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textMuted,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              TextButton(
                key: const Key('in_app_notification_view_button'),
                onPressed: onView,
                child: Text(
                  l10n.viewAction,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.primaryEmerald,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close_rounded, size: 18, color: AppColors.textMuted),
                onPressed: onDismiss,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
