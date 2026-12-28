# Part 22: Purchase Invoices & Stock Intake (Online-Only)

- **Branch:** `feat/purchase-invoices`
- **Status:** Completed
- **Backend Spec:** [vet-manager/docs/tasks/purchase-invoices.md](../../../vet-manager/docs/tasks/purchase-invoices.md)

## Scope Implemented
- **Online-Only Repository (`PurchaseInvoicesRepository`)**:
  - `GET /api/v1/purchases`, `POST /api/v1/purchases`, `GET /api/v1/purchases/{id}`, `PUT /api/v1/purchases/{id}`, `DELETE /api/v1/purchases/{id}`, `POST /api/v1/purchases/{id}/post`, `POST /api/v1/purchases/{id}/payments`, `GET/PUT /api/v1/inventory/products/{id}`, and `GET /api/v1/inventory/movements`.
  - Excluded from Drift SQLite and `SyncEngine` per clinical-only offline sync boundary.
- **Project-Wide Positive Numeric Formatters (`lib/core/utils/positive_number_formatter.dart`)**:
  - `PositiveDecimalInputFormatter` & `PositiveIntInputFormatter` blocking negatives, signs, scientific notation, and multiple decimal points. Applied to Taxes (supporting `percentage` & `fixed`), Discounts, Purchase Invoices, and Product Edit forms.
- **Screens & Navigation**:
  - `PurchasesScreen` (`/purchases`), `PurchaseFormScreen` (`/purchases/create`, `/purchases/:id/edit`), `PurchaseDetailScreen` (`/purchases/:id`).
  - `ProductsScreen` (`/products`), `ProductDetailScreen` (`/products/:id` with Last 10 Stock Movements), `ProductEditScreen` (`/products/:id/edit`).
  - Conditional Payment Status selector (default Deferred / Unpaid), searchable supplier & medication pickers (auto-increments qty `1 -> 2` on re-selection, `+ Split Batch` for separate batches), per-row tax dropdown, batch `Auto` button, expiry date picker, invoice discount, and payment recording sheet.
  - Added entry tiles in `DoctorProfileScreen` Billing Foundations card.
- **Bilingual Localization**: Added 66 EN/AR keys in `app_en.arb` and `app_ar.arb` and generated `AppLocalizations`.
- **Tests**: `test/purchase_invoices_test.dart`.
