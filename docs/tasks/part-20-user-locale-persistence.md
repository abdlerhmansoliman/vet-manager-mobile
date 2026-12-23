# Part 20: Per-User Locale Persistence & Cross-Device Sync

- **Trello Card:** `#10` (`6b253a2d1eec2135941625d8`)
- **Backend Counterpart:** [user-locale-persistence.md](../../../vet-manager/docs/tasks/user-locale-persistence.md)

## Root Causes Fixed
1. `LocaleCubit` in `lib/main.dart` and `lib/app/app.dart` was previously instantiated without `SecureStorageService`, so `app_locale` was never persisted or restored on app restart.
2. `ApiClient` did not receive `localeProvider`, causing API requests to default to `Accept-Language: en`.

## Implemented Components
- **`lib/core/localization/locale_cubit.dart`**:
  - Added `autoLoad` and `onLocaleChanged` callback.
  - Added `syncFromServerIfUnset(String? serverLocale)` to hydrate the user's server-saved `locale` on first login without overriding an explicit local device preference.
  - Updates `AppTextStyles.activeLanguageCode` immediately on load and change.
- **`lib/features/auth/domain/models/auth_user.dart`**: added `locale` field in model, `fromJson`, `toJson`, and `props`.
- **`lib/main.dart`**: instantiates `LocaleCubit(storageService: storageService, autoLoad: false, onLocaleChanged: ...)`, awaits `loadPersistedLocale()` before `ApiClient` and `runApp()`, passes `localeProvider: () => localeCubit.state.locale.languageCode` to `ApiClient`, and syncs authenticated changes to `PATCH /api/v1/auth/locale`.
- **`lib/app/app.dart`**: passes `SecureStorageService()` to fallback `LocaleCubit`, syncs server locale on `AuthAuthenticated`, and reconciles local reminders on `LocaleCubit` changes.

## Verification
- `flutter analyze`: 0 issues.
- `flutter test test/core/localization/locale_cubit_test.dart`: 3/3 tests passed.
