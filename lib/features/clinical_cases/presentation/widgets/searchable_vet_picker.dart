import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../staff_profile/domain/entities/staff_entity.dart';
import '../../../staff_profile/domain/repositories/staff_repository.dart';

/// Searchable modal bottom sheet for selecting an attending veterinarian.
class SearchableVetPicker extends StatefulWidget {
  final String? selectedVetId;
  final List<String> selectedVetIds;
  final bool multiple;
  final bool allowAutoAssign;
  final List<String> excludeIds;

  const SearchableVetPicker({
    super.key,
    this.selectedVetId,
    this.selectedVetIds = const [],
    this.multiple = false,
    this.allowAutoAssign = false,
    this.excludeIds = const [],
  });

  /// Opens the searchable vet picker for single selection.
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

  /// Opens the searchable vet picker for selecting multiple additional doctors.
  static Future<List<StaffEntity>?> showMultiple(
    BuildContext context, {
    List<String> selectedVetIds = const [],
    List<String> excludeIds = const [],
  }) {
    return showModalBottomSheet<List<StaffEntity>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SearchableVetPicker(
        selectedVetIds: selectedVetIds,
        multiple: true,
        excludeIds: excludeIds,
      ),
    );
  }

  @override
  State<SearchableVetPicker> createState() => _SearchableVetPickerState();
}

class _SearchableVetPickerState extends State<SearchableVetPicker> {
  final TextEditingController _searchController = TextEditingController();
  List<StaffEntity> _vets = [];
  late Set<String> _selectedIds;
  bool _loading = true;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _selectedIds = Set<String>.from(widget.selectedVetIds);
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
        return s.isActive &&
            s.capabilities.isDoctor &&
            !widget.excludeIds.contains(s.id);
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
                    if (widget.multiple)
                      FilledButton(
                        onPressed: () {
                          final selected = _vets
                              .where((v) => _selectedIds.contains(v.id))
                              .toList();
                          Navigator.of(context).pop(selected);
                        },
                        child: Text(MaterialLocalizations.of(context).okButtonLabel),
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
                              final isSelected = widget.multiple
                                  ? _selectedIds.contains(vet.id)
                                  : vet.id == widget.selectedVetId;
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
                                trailing: widget.multiple
                                    ? Checkbox(
                                        value: isSelected,
                                        onChanged: (_) {
                                          setState(() {
                                            if (isSelected) {
                                              _selectedIds.remove(vet.id);
                                            } else {
                                              _selectedIds.add(vet.id);
                                            }
                                          });
                                        },
                                      )
                                    : (isSelected
                                        ? const Icon(Icons.check_circle,
                                            color: AppColors.primaryEmerald)
                                        : null),
                                onTap: () {
                                  if (widget.multiple) {
                                    setState(() {
                                      if (isSelected) {
                                        _selectedIds.remove(vet.id);
                                      } else {
                                        _selectedIds.add(vet.id);
                                      }
                                    });
                                  } else {
                                    Navigator.of(context).pop(vet);
                                  }
                                },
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
