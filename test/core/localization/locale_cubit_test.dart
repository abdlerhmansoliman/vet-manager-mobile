import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vet_manager_mobile/core/localization/locale_cubit.dart';
import 'package:vet_manager_mobile/core/network/api_client.dart';
import 'package:vet_manager_mobile/core/storage/secure_storage_service.dart';
import 'package:vet_manager_mobile/app/theme/text_styles.dart';

class _InMemorySecureStorage implements ISecureStorageService {
  final Map<String, String> store = {};

  @override
  Future<String?> read(String key) async => store[key];

  @override
  Future<void> write(String key, String value) async => store[key] = value;

  @override
  Future<void> delete(String key) async => store.remove(key);

  @override
  Future<String?> getAuthToken() async => store['auth_token'];

  @override
  Future<void> setAuthToken(String token) async => store['auth_token'] = token;

  @override
  Future<void> clearAuthToken() async => store.remove('auth_token');

  @override
  Future<String?> getTenantId() async => store['tenant_id'];

  @override
  Future<void> setTenantId(String tenantId) async => store['tenant_id'] = tenantId;

  @override
  Future<void> clearTenantId() async => store.remove('tenant_id');

  @override
  Future<String?> getRefreshToken() async => store['refresh_token'];

  @override
  Future<void> setRefreshToken(String token) async => store['refresh_token'] = token;

  @override
  Future<String?> getDoctorPin() async => store['doctor_pin'];

  @override
  Future<void> setDoctorPin(String pin) async => store['doctor_pin'] = pin;

  @override
  Future<bool> isBiometricEnabled() async => store['biometric_enabled'] == 'true';

  @override
  Future<void> setBiometricEnabled(bool enabled) async =>
      store['biometric_enabled'] = enabled.toString();

  @override
  Future<void> clearSession() async {
    store.remove('auth_token');
    store.remove('tenant_id');
    store.remove('auth_session');
    store.remove('refresh_token');
  }

  @override
  Future<void> deleteAll() async => store.clear();
}

class _CapturingAdapter implements HttpClientAdapter {
  RequestOptions? lastOptions;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastOptions = options;
    return ResponseBody.fromString(
      jsonEncode({'ok': true}),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }
}

void main() {
  test('persists selected Arabic locale and restores it across app restarts', () async {
    final storage = _InMemorySecureStorage();
    final cubit = LocaleCubit(storageService: storage);
    await cubit.loadPersistedLocale();
    expect(cubit.state.locale, const Locale('en'));

    await cubit.setLocale(const Locale('ar'));
    expect(cubit.state.locale, const Locale('ar'));
    expect(AppTextStyles.activeLanguageCode, 'ar');
    expect(storage.store[LocaleCubit.localeStorageKey], 'ar');

    // Simulate logout clearing session tokens
    await storage.setAuthToken('tok-1');
    await storage.setTenantId('ten-1');
    await storage.clearSession();
    expect(storage.store[LocaleCubit.localeStorageKey], 'ar');

    // Simulate full app restart with fresh LocaleCubit reading from same storage
    final restartedCubit = LocaleCubit(storageService: storage);
    await restartedCubit.loadPersistedLocale();
    expect(restartedCubit.state.locale, const Locale('ar'));
    expect(AppTextStyles.activeLanguageCode, 'ar');

    await cubit.close();
    await restartedCubit.close();
  });

  test('ApiClient sends Accept-Language matching LocaleCubit state', () async {
    final storage = _InMemorySecureStorage();
    final cubit = LocaleCubit(storageService: storage);
    final adapter = _CapturingAdapter();
    final dio = Dio();
    dio.httpClientAdapter = adapter;

    final apiClient = ApiClient(
      storageService: storage,
      localeProvider: () => cubit.state.locale.languageCode,
      dio: dio,
    );

    await cubit.setLocale(const Locale('ar'));
    await apiClient.get<Map<String, dynamic>>('/ping');
    expect(adapter.lastOptions?.headers['Accept-Language'], 'ar');

    await cubit.setLocale(const Locale('en'));
    await apiClient.get<Map<String, dynamic>>('/ping');
    expect(adapter.lastOptions?.headers['Accept-Language'], 'en');

    await cubit.close();
  });

  test('syncFromServerIfUnset adopts server locale only when unset and fires onLocaleChanged', () async {
    final storage = _InMemorySecureStorage();
    final syncedCodes = <String>[];
    final cubit = LocaleCubit(
      storageService: storage,
      autoLoad: false,
      onLocaleChanged: (code) async => syncedCodes.add(code),
    );

    await cubit.syncFromServerIfUnset('ar');
    expect(cubit.state.locale, const Locale('ar'));
    expect(storage.store[LocaleCubit.localeStorageKey], 'ar');

    // Explicit local preference must not be overwritten by server locale
    await cubit.setLocale(const Locale('en'));
    expect(syncedCodes, ['en']);
    await cubit.syncFromServerIfUnset('ar');
    expect(cubit.state.locale, const Locale('en'));
    expect(storage.store[LocaleCubit.localeStorageKey], 'en');

    await cubit.close();
  });
}
