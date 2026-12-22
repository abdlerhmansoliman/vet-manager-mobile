import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../clinical_cases/domain/repositories/case_repository.dart';
import '../../../media/domain/repositories/media_repository.dart';
import '../../../notifications/presentation/widgets/notification_bell_button.dart';
import '../../domain/entities/patient_entity.dart';
import '../../domain/repositories/patient_repository.dart';
import 'client_detail_screen.dart';
import 'client_form_screen.dart';

/// Main Clients / Owners Directory Screen.
class ClientListScreen extends StatefulWidget {
  final IPatientRepository repository;
  final ICaseRepository? caseRepository;
  final IMediaRepository? mediaRepository;
  final VoidCallback? onSync;

  const ClientListScreen({
    super.key,
    required this.repository,
    this.caseRepository,
    this.mediaRepository,
    this.onSync,
  });

  @override
  State<ClientListScreen> createState() => _ClientListScreenState();
}

class _ClientListScreenState extends State<ClientListScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedType = 'all';

  static const _clientTypeFilters = [
    'all',
    'individual',
    'farm_manager',
    'livestock_enterprise',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context),
            _buildSearchAndFilters(context),
            Expanded(
              child: _buildClientList(context),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'client_list_new_client_fab',
        onPressed: () async {
          await Navigator.of(context).push<ClientSummaryEntity>(
            MaterialPageRoute(
              builder: (context) => ClientFormScreen(
                repository: widget.repository,
                onSync: widget.onSync,
              ),
            ),
          );
          widget.onSync?.call();
        },
        backgroundColor: AppColors.primaryEmerald,
        foregroundColor: Colors.white,
        elevation: 3,
        icon: const Icon(Icons.person_add_alt_1_rounded),
        label: Text(
          context.l10n.newClient,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.clientsDirectory,
                  style: AppTextStyles.headlineMedium.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textCharcoal,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  context.l10n.manageClientsSubtitle,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              const NotificationBellButton(),
              IconButton(
                icon: const Icon(Icons.sync_rounded, color: AppColors.primaryEmerald, size: 22),
                tooltip: context.l10n.syncNow,
                onPressed: () {
                  widget.onSync?.call();
                  AppSnackbar.showInfo(
                    context,
                    context.l10n.syncingData,
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            controller: _searchController,
            onChanged: (query) => setState(() => _searchQuery = query),
            decoration: InputDecoration(
              hintText: context.l10n.searchClientsHint,
              prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textMuted),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded, size: 20),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
              filled: true,
              fillColor: AppColors.surfaceWhite,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.borderWarm),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.borderWarm),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _clientTypeFilters.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final type = _clientTypeFilters[index];
              final isSelected = _selectedType == type;
              final label = type == 'all'
                  ? context.l10n.all
                  : context.formatClientType(type);

              return ChoiceChip(
                label: Text(label),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) setState(() => _selectedType = type);
                },
                selectedColor: AppColors.primaryEmerald,
                backgroundColor: AppColors.surfaceWhite,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textCharcoal,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 12,
                ),
                side: BorderSide(
                  color: isSelected ? AppColors.primaryEmerald : AppColors.borderWarm,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildClientList(BuildContext context) {
    return StreamBuilder<List<ClientSummaryEntity>>(
      stream: widget.repository.watchClients(
        query: _searchQuery,
        clientTypeFilter: _selectedType,
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryEmerald),
          );
        }

        final clients = snapshot.data ?? [];
        if (clients.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.borderWarm),
                    ),
                    child: const Icon(
                      Icons.people_outline_rounded,
                      size: 36,
                      color: AppColors.primaryEmerald,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _searchQuery.trim().isNotEmpty
                        ? context.l10n.noClientsMatching(_searchQuery.trim())
                        : context.l10n.noClientsYet,
                    style: AppTextStyles.titleMedium.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textCharcoal,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    context.l10n.noClientsEmptySubtitle,
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        return RefreshIndicator(
          color: AppColors.primaryEmerald,
          onRefresh: () async {
            widget.onSync?.call();
            await Future<void>.delayed(const Duration(milliseconds: 500));
          },
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
            itemCount: clients.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final client = clients[index];
              final initial = client.name.isNotEmpty ? client.name[0].toUpperCase() : 'C';

              return Material(
                color: AppColors.surfaceWhite,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (context) => ClientDetailScreen(
                          client: client,
                          repository: widget.repository,
                          caseRepository: widget.caseRepository,
                          mediaRepository: widget.mediaRepository,
                          onSync: widget.onSync,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderWarm),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.primaryEmeraldLight,
                          child: Text(
                            initial,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryEmeraldDark,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                client.name,
                                style: AppTextStyles.titleSmall.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textCharcoal,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                client.phonePrimary,
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textMuted,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryEmeraldLight,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      context.formatClientType(client.clientType),
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryEmeraldDark,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.backgroundCream,
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(color: AppColors.borderWarm),
                                    ),
                                    child: Text(
                                      context.l10n.patientsCountLabel(client.patientsCount),
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textCharcoal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit_outlined, color: AppColors.primaryEmerald, size: 20),
                          tooltip: context.l10n.editClient,
                          onPressed: () {
                            Navigator.of(context).push<ClientSummaryEntity>(
                              MaterialPageRoute(
                                builder: (context) => ClientFormScreen(
                                  repository: widget.repository,
                                  initialClient: client,
                                  onSync: widget.onSync,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
