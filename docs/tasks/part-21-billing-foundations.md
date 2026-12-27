# Part 21: Billing Foundations — Suppliers, Taxes & Discounts (Online-Only)

- **Branch:** `feat/billing-foundations`
- **Backend Counterpart:** [billing-foundations-suppliers-taxes-discounts.md](../../../vet-manager/docs/tasks/billing-foundations-suppliers-taxes-discounts.md)

## Implemented Components
- **Architecture:** Online-only REST API via `ApiClient` (no Drift SQLite tables, no offline sync queue — offline sync is reserved strictly for clinical patient-side entities).
- **Repository & Models:**
  - `BillingFoundationsRepository` + `SupplierItem`, `TaxItem`, `DiscountItem` (`lib/features/billing_foundations/data/billing_foundations_repository.dart`) calling `/api/v1/suppliers`, `/api/v1/taxes`, `/api/v1/discounts`.
- **UI & Navigation:**
  - `SuppliersScreen`, `TaxesScreen`, `DiscountsScreen` (`lib/features/billing_foundations/presentation/screens/`) with `canManageBilling` RBAC gating and pull-to-refresh.
  - Routes `/suppliers`, `/taxes`, `/discounts` in `AppRouter`, DI in `main.dart` & `app.dart`, and Billing Foundations section in `DoctorProfileScreen`.
- **Localization:** Full English & Arabic keys in `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`.
