import 'package:equatable/equatable.dart';
import 'auth_user.dart';
import 'clinic_tenant.dart';

/// Active authenticated session containing scoped token, user details, and tenant context.
class AuthSession extends Equatable {
  final String token;
  final AuthUser user;
  final ClinicTenant tenant;
  final List<String> capabilities;
  final List<String> permissions;

  const AuthSession({
    required this.token,
    required this.user,
    required this.tenant,
    this.capabilities = const [],
    this.permissions = const [],
  });

  factory AuthSession.fromJson(Map<String, dynamic> json) {
    return AuthSession(
      token: json['token'] as String,
      user: AuthUser.fromJson(json['user'] as Map<String, dynamic>),
      tenant: ClinicTenant.fromJson(json['tenant'] as Map<String, dynamic>),
      capabilities: _parseCapabilities(json['capabilities']),
      permissions: _parseCapabilities(json['permissions']),
    );
  }

  /// Checks whether the active user holds a given dynamic RBAC permission.
  bool hasPermission(String permission) {
    if (permissions.contains(permission)) {
      return true;
    }
    if (permission == 'cases.assign_doctor') {
      return capabilities.contains('can_assign_case_doctor') ||
          capabilities.contains('can_manage_staff');
    }
    return false;
  }

  static List<String> _parseCapabilities(dynamic raw) {
    if (raw is List) {
      return raw.map((e) => e.toString()).toList();
    }
    if (raw is Map) {
      return raw.entries
          .where((e) => e.value == true || e.value == 1 || e.value == 'true')
          .map((e) => e.key.toString())
          .toList();
    }
    return const [];
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': user.toJson(),
      'tenant': tenant.toJson(),
      'capabilities': capabilities,
      'permissions': permissions,
    };
  }

  @override
  List<Object?> get props => [token, user, tenant, capabilities, permissions];
}
