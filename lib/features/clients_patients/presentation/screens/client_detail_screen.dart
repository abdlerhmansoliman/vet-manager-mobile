import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../clinical_cases/domain/repositories/case_repository.dart';
import '../../../media/domain/repositories/media_repository.dart';
import '../../domain/entities/patient_entity.dart';
import '../../domain/repositories/patient_repository.dart';
import '../widgets/patient_card.dart';
import 'client_form_screen.dart';
import 'create_patient_screen.dart';

/// Client Profile & Registered Patients Screen.
class ClientDetailScreen extends StatefulWidget {
  final ClientSummaryEntity client;
  final IPatientRepository repository;
  final ICaseRepository? caseRepository;
  final IMediaRepository? mediaRepository;
  final VoidCallback? onSync;

  const ClientDetailScreen({
    super.key,
    required this.client,
    required this.repository,
    this.caseRepository,
    this.mediaRepository,
    this.onSync,
  });

  @override
  State<ClientDetailScreen> createState() => _ClientDetailScreenState();
}

class _ClientDetailScreenState extends State<ClientDetailScreen> {
  late ClientSummaryEntity _client;

  @override
  void initState() {
    super.initState();
    _client = widget.client;
  }

  Future<void> _navigateToEdit() async {
    final updated = await Navigator.of(context).push<ClientSummaryEntity>(
      MaterialPageRoute(
        builder: (context) => ClientFormScreen(
          repository: widget.repository,
          initialClient: _client,
          onSync: widget.onSync,
        ),
      ),
    );

    if (updated != null && mounted) {
      setState(() => _client = updated);
    }
  }

  Future<void> _navigateToAddPatient() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (context) => CreatePatientScreen(
          repository: widget.repository,
          preselectedClient: _client,
          onSync: widget.onSync,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundCream,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.l10n.clientDetails,
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.textCharcoal,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: AppColors.primaryEmerald),
            tooltip: context.l10n.editClient,
            onPressed: _navigateToEdit,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _buildProfileCard(context),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.l10n.registeredPatients,
                style: AppTextStyles.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textCharcoal,
                ),
              ),
              TextButton.icon(
                onPressed: _navigateToAddPatient,
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(context.l10n.addPatientForClient),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primaryEmerald,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          StreamBuilder<List<PatientEntity>>(
            stream: widget.repository.watchPatientsForClient(_client.id),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
                return const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primaryEmerald),
                  ),
                );
              }

              final patients = snapshot.data ?? [];
              if (patients.isEmpty) {
                return Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.borderWarm),
                  ),
                  child: Text(
                    context.l10n.noPatientsForClient,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
                  ),
                );
              }

              return Column(
                children: [
                  for (int i = 0; i < patients.length; i++)
                    PatientCard(
                      patient: patients[i],
                      index: i,
                      repository: widget.repository,
                      caseRepository: widget.caseRepository,
                      mediaRepository: widget.mediaRepository,
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    final initial = _client.name.isNotEmpty ? _client.name[0].toUpperCase() : 'C';
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderWarm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: AppColors.primaryEmeraldLight,
                child: Text(
                  initial,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryEmeraldDark,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _client.name,
                      style: AppTextStyles.titleMedium.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.textCharcoal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.primaryEmeraldLight,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        context.formatClientType(_client.clientType),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryEmeraldDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24, color: AppColors.borderWarm),
          _buildInfoRow(Icons.phone_rounded, context.l10n.primaryPhone, _client.phonePrimary),
          if (_client.phoneSecondary != null && _client.phoneSecondary!.isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildInfoRow(Icons.phone_in_talk_outlined, context.l10n.secondaryPhone, _client.phoneSecondary!),
          ],
          if (_client.contactPerson != null && _client.contactPerson!.isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildInfoRow(Icons.person_outline_rounded, context.l10n.contactPerson, _client.contactPerson!),
          ],
          if (_client.physicalAddress != null && _client.physicalAddress!.isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildInfoRow(Icons.location_on_outlined, context.l10n.clientAddress, _client.physicalAddress!),
          ],
          if (_client.notes != null && _client.notes!.isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildInfoRow(Icons.notes_rounded, context.l10n.clientNotes, _client.notes!),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.textMuted),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textMuted,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textCharcoal,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
