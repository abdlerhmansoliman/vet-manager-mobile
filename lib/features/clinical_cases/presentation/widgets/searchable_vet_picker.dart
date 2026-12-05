import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../staff_profile/domain/entities/staff_entity.dart';
import '../../../staff_profile/domain/repositories/staff_repository.dart';

/// Searchable modal bottom sheet for selecting an attending veterinarian.
class SearchableVetPicker extends StatefulWidget {
  final String? selectedVetId;
  final bool allowAutoAssign;

  const SearchableVetPicker({
    super.key,
    this.selectedVetId,
    this.allowAutoAssign = false,
  });

  /// Opens the searchable vet picker and returns the selected [StaffEntity],
  /// or `null` if cancelled. If [allowAutoAssign] is true and user selects
  /// auto-assign, returns a sentinel or pops with `StaffEntity?`.
  static Future<StaffEntity?> show(
    BuildContext context, {
    String? selectedVetId,
    bool allowAutoAssign = false,
  }) {
    return showModalBottomSheet<StaffEntity>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SearchableVetPicker(
        selectedVetId: selectedVetId,
        allowAutoAssign: allowAutoAssign,
      ),
    );
  }

  @override
  State<SearchableVetPicker> createState() => _SearchableVetPickerState();
}

class _SearchableVetPickerState extends State<SearchableVetPicker> {
  final TextEditingController _searchController = TextEditingController();
  List<StaffEntity> _vets = [];
  bool _loading = true;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _loadVets();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadVets() async {
    try {
      final repo = context.read<IStaffRepository>();
      final staff = await repo.getStaffMembers(isActive: true);
      final doctors = staff.where((s) {
        return s.isActive && s.capabilities.isDoctor;
      }).toList()
        ..sort((a, b) => a.name.compareTo(b.name));

      if (mounted) {
        setState(() {
          _vets = doctors;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final q = _query.trim().toLowerCase();
    final filtered = q.isEmpty
        ? _vets
        : _vets.where((v) {
            return v.name.toLowerCase().contains(q) ||
                v.role.value.toLowerCase().contains(q) ||
                v.role.label.toLowerCase().contains(q);
          }).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.72,
      minChildSize: 0.45,
      maxChildSize: 0.92,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.attendingVeterinarian,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: TextField(
                  controller: _searchController,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: l10n.searchDoctorHint,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    isDense: true,
                  ),
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
              Expanded(
                child: _loading
                    ? const Center(child: CircularProgressIndicator())
                    : filtered.isEmpty
                        ? Center(
                            child: Text(
                              l10n.noMatchingDoctors,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: Colors.grey),
                            ),
                          )
                        : ListView.separated(
                            controller: scrollController,
                            itemCount: filtered.length,
                            separatorBuilder: (_, __) => const Divider(height: 1),
                            itemBuilder: (context, index) {
                              final vet = filtered[index];
                              final isSelected = vet.id == widget.selectedVetId;
                              return ListTile(
                                leading: CircleAvatar(
                                  child: Text(
                                    vet.name.isNotEmpty
                                        ? vet.name[0].toUpperCase()
                                        : '?',
                                  ),
                                ),
                                title: Text(
                                  vet.name,
                                  style: TextStyle(
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                                subtitle: Text(vet.role.label),
                                trailing: isSelected
                                    ? const Icon(Icons.check_circle,
                                        color: Colors.teal)
                                    : null,
                                onTap: () => Navigator.of(context).pop(vet),
                              );
                            },
                          ),
              ),
            ],
          ),
        );
      },
    );
  }
}
