import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/theme/text_styles.dart';
import '../storage/secure_storage_service.dart';
import 'locale_state.dart';

/// Cubit managing persistent application localization (Arabic & English).
class LocaleCubit extends Cubit<LocaleState> {
  static const String localeStorageKey = 'app_locale';
  static const Locale defaultLocale = Locale('en');

  final ISecureStorageService? _storageService;
  final Future<void> Function(String localeCode)? _onLocaleChanged;

  LocaleCubit({
    ISecureStorageService? storageService,
    Locale? initialLocale,
    bool autoLoad = true,
    Future<void> Function(String localeCode)? onLocaleChanged,
  })  : _storageService = storageService,
        _onLocaleChanged = onLocaleChanged,
        super(LocaleState(initialLocale ?? defaultLocale)) {
    AppTextStyles.activeLanguageCode = state.locale.languageCode;
    if (initialLocale == null && autoLoad) {
      loadPersistedLocale();
    }
  }

  /// Loads saved language code from secure storage.
  Future<void> loadPersistedLocale() async {
    if (_storageService == null) return;
    try {
      final savedCode = await _storageService.read(localeStorageKey);
      if (savedCode != null && (savedCode == 'ar' || savedCode == 'en')) {
        AppTextStyles.activeLanguageCode = savedCode;
        if (!isClosed && state.locale.languageCode != savedCode) {
          emit(LocaleState(Locale(savedCode)));
        }
      }
    } catch (_) {
      // Fallback to default
    }
  }

  /// Adopts the server-persisted user locale if the device has no explicit local preference yet.
  Future<void> syncFromServerIfUnset(String? serverLocale) async {
    if (serverLocale != 'ar' && serverLocale != 'en') return;
    if (_storageService != null) {
      try {
        final existing = await _storageService.read(localeStorageKey);
        if (existing == 'ar' || existing == 'en') {
          return;
        }
        await _storageService.write(localeStorageKey, serverLocale!);
      } catch (_) {}
    }
    AppTextStyles.activeLanguageCode = serverLocale!;
    if (!isClosed && state.locale.languageCode != serverLocale) {
      emit(LocaleState(Locale(serverLocale)));
    }
  }

  /// Sets and persists a new locale ('en' or 'ar').
  Future<void> setLocale(Locale newLocale) async {
    AppTextStyles.activeLanguageCode = newLocale.languageCode;
    if (state.locale != newLocale && !isClosed) {
      emit(LocaleState(newLocale));
    }
    if (_storageService != null) {
      try {
        await _storageService.write(localeStorageKey, newLocale.languageCode);
      } catch (_) {
        // Handle gracefully
      }
    }
    if (_onLocaleChanged != null) {
      try {
        await _onLocaleChanged(newLocale.languageCode);
      } catch (_) {
        // Never fail offline locale switching if server sync fails
      }
    }
  }

  /// Toggles between English and Arabic.
  Future<void> toggleLocale() async {
    final next = state.isArabic ? const Locale('en') : const Locale('ar');
    await setLocale(next);
  }
}
