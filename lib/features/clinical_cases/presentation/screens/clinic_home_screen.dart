import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../sync/sync_manager.dart';
import '../../../clients_patients/domain/repositories/patient_repository.dart';
import '../../../clients_patients/presentation/screens/client_list_screen.dart';
import '../../../clients_patients/presentation/screens/patient_list_screen.dart';
import '../../../media/domain/repositories/media_repository.dart';
import '../../../reproductive/domain/repositories/reproductive_repository.dart';
import '../../../reproductive/presentation/screens/reproductive_board_screen.dart';
import '../../../care_plan/presentation/screens/clinical_plan_screen.dart';
import '../../domain/repositories/case_repository.dart';
import 'cases_board_screen.dart';
import 'clinic_menu_screen.dart';

/// Unified Clinic Workspace screen providing bottom navigation between
/// the Clinical Triage Board and the Patients & Clients Directory.
class ClinicHomeScreen extends StatefulWidget {
  final ICaseRepository? caseRepository;
  final IPatientRepository? patientRepository;
  final IMediaRepository? mediaRepository;
  final IReproductiveRepository? reproductiveRepository;
  final SyncManager? syncManager;
  final int initialIndex;

  const ClinicHomeScreen({
    super.key,
    this.caseRepository,
    this.patientRepository,
    this.mediaRepository,
    this.reproductiveRepository,
    this.syncManager,
    this.initialIndex = 0,
  });

  @override
  State<ClinicHomeScreen> createState() => _ClinicHomeScreenState();
}

class _ClinicHomeScreenState extends State<ClinicHomeScreen> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    // Automatically trigger cloud delta sync on workspace ingress
    widget.syncManager?.syncNow();
  }

  IMediaRepository? _resolveMediaRepo(BuildContext context) {
    if (widget.mediaRepository != null) return widget.mediaRepository;
    try {
      return RepositoryProvider.of<IMediaRepository>(context);
    } catch (_) {
      return null;
    }
  }

  IReproductiveRepository? _resolveReproductiveRepo(BuildContext context) {
    if (widget.reproductiveRepository != null) return widget.reproductiveRepository;
    try {
      return RepositoryProvider.of<IReproductiveRepository>(context);
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final effectiveMediaRepo = _resolveMediaRepo(context);
    final effectiveReproRepo = _resolveReproductiveRepo(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      body: IndexedStack(
        index: _currentIndex,
        children: [
          CasesBoardScreen(
            repository: widget.caseRepository,
            mediaRepository: effectiveMediaRepo,
            onSync: () => widget.syncManager?.syncNow(),
          ),
          if (widget.patientRepository != null)
            PatientListScreen(
              repository: widget.patientRepository!,
              caseRepository: widget.caseRepository,
              mediaRepository: effectiveMediaRepo,
              onSync: () => widget.syncManager?.syncNow(),
            )
          else
            const Scaffold(
              backgroundColor: AppColors.backgroundCream,
              body: Center(
                child: Text('Patient directory is loading...'),
              ),
            ),
          ReproductiveBoardScreen(
            repository: effectiveReproRepo,
            onSync: () => widget.syncManager?.syncNow(),
          ),
          if (widget.patientRepository != null)
            ClientListScreen(
              repository: widget.patientRepository!,
              caseRepository: widget.caseRepository,
              mediaRepository: effectiveMediaRepo,
              onSync: () => widget.syncManager?.syncNow(),
            )
          else
            const Scaffold(
              backgroundColor: AppColors.backgroundCream,
              body: Center(
                child: CircularProgressIndicator(color: AppColors.primaryEmerald),
              ),
            ),
          const ClinicalPlanScreen(),
          const ClinicMenuScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surfaceWhite,
          border: Border(
            top: BorderSide(color: AppColors.borderWarm, width: 1),
          ),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            indicatorColor: AppColors.primaryEmerald.withValues(alpha: 0.15),
            labelTextStyle: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppTextStyles.bodySmall.copyWith(
                  fontSize: 10.5,
                  color: AppColors.primaryEmerald,
                  fontWeight: FontWeight.w700,
                  overflow: TextOverflow.ellipsis,
                );
              }
              return AppTextStyles.bodySmall.copyWith(
                fontSize: 10.5,
                color: AppColors.textMuted,
                fontWeight: FontWeight.w500,
                overflow: TextOverflow.ellipsis,
              );
            }),
          ),
          child: NavigationBar(
            height: 64,
            backgroundColor: AppColors.surfaceWhite,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            selectedIndex: _currentIndex,
            onDestinationSelected: (index) {
              setState(() => _currentIndex = index);
            },
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.assignment_outlined, color: AppColors.textMuted),
                selectedIcon: const Icon(Icons.assignment_rounded, color: AppColors.primaryEmerald),
                label: context.l10n.triageCases,
              ),
              NavigationDestination(
                icon: const Icon(Icons.pets_outlined, color: AppColors.textMuted),
                selectedIcon: const Icon(Icons.pets_rounded, color: AppColors.primaryEmerald),
                label: context.l10n.patients,
              ),
              NavigationDestination(
                icon: const Icon(Icons.favorite_outline_rounded, color: AppColors.textMuted),
                selectedIcon: const Icon(Icons.favorite_rounded, color: AppColors.primaryEmerald),
                label: context.l10n.reproductive,
              ),
              NavigationDestination(
                icon: const Icon(Icons.people_outline_rounded, color: AppColors.textMuted),
                selectedIcon: const Icon(Icons.people_rounded, color: AppColors.primaryEmerald),
                label: context.l10n.clients,
              ),
              NavigationDestination(
                icon: const Icon(Icons.event_note_outlined, color: AppColors.textMuted),
                selectedIcon: const Icon(Icons.event_note_rounded, color: AppColors.primaryEmerald),
                label: context.l10n.clinicalPlanTab,
              ),
              NavigationDestination(
                key: const Key('nav_menu_tab'),
                icon: const Icon(Icons.menu_rounded, color: AppColors.textMuted),
                selectedIcon: const Icon(Icons.menu_rounded, color: AppColors.primaryEmerald),
                label: context.l10n.menuTab,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
