import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../staff_profile/domain/entities/staff_entity.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_state.dart';

extension AuthContextExtensions on BuildContext {
  AuthAuthenticated? _authenticatedSession({bool watch = false}) {
    try {
      final authState = watch
          ? this.watch<AuthBloc?>()?.state
          : read<AuthBloc?>()?.state;
      return authState is AuthAuthenticated ? authState : null;
    } catch (_) {
      return null;
    }
  }

  bool canManageStaff({bool watch = false}) {
    final authState = _authenticatedSession(watch: watch);
    if (authState == null) return false;
    return StaffEntity.fromAuthUser(authState.session.user)
        .capabilities
        .canManageStaff;
  }

  String? activeClinicName({bool watch = false}) {
    return _authenticatedSession(watch: watch)?.session.tenant.name;
  }
}
