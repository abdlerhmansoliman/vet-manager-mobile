import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/text_styles.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../../../auth/presentation/extensions/auth_context_extensions.dart';

class ClinicMenuScreen extends StatelessWidget {
  const ClinicMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final clinicName = context.activeClinicName(watch: true);
    final canManageStaff = context.canManageStaff(watch: true);

    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceWhite,
        elevation: 0.5,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.menuTab,
              style: AppTextStyles.titleLarge.copyWith(
                color: AppColors.textCharcoal,
              ),
            ),
            if (clinicName != null && clinicName.isNotEmpty)
              Text(
                clinicName,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primaryEmerald,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 32),
        children: [
          _MenuSectionCard(
            title: l10n.menuSectionBilling,
            items: [
              _MenuEntry(
                key: const Key('menu_item_sales'),
                icon: Icons.point_of_sale_outlined,
                title: l10n.salesInvoicesTitle,
                onTap: () => context.push(AppRoutes.sales),
              ),
              _MenuEntry(
                key: const Key('menu_item_purchases'),
                icon: Icons.shopping_cart_checkout_outlined,
                title: l10n.purchasesTitle,
                onTap: () => context.push(AppRoutes.purchases),
              ),
              _MenuEntry(
                key: const Key('menu_item_purchase_returns'),
                icon: Icons.assignment_return_outlined,
                title: l10n.purchaseReturnsTitle,
                onTap: () => context.push(AppRoutes.purchaseReturns),
              ),
              _MenuEntry(
                key: const Key('menu_item_suppliers'),
                icon: Icons.local_shipping_outlined,
                title: l10n.suppliersTitle,
                onTap: () => context.push(AppRoutes.suppliers),
              ),
              _MenuEntry(
                key: const Key('menu_item_taxes'),
                icon: Icons.receipt_long_outlined,
                title: l10n.taxesTitle,
                onTap: () => context.push(AppRoutes.taxes),
              ),
              _MenuEntry(
                key: const Key('menu_item_discounts'),
                icon: Icons.discount_outlined,
                title: l10n.discountsTitle,
                onTap: () => context.push(AppRoutes.discounts),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _MenuSectionCard(
            title: l10n.menuSectionServicesAndInventory,
            items: [
              _MenuEntry(
                key: const Key('menu_item_clinic_services'),
                icon: Icons.medical_services_outlined,
                title: l10n.clinicServicesTitle,
                onTap: () => context.push(AppRoutes.clinicServices),
              ),
              _MenuEntry(
                key: const Key('menu_item_products'),
                icon: Icons.medication_outlined,
                title: l10n.inventoryProductsTitle,
                onTap: () => context.push(AppRoutes.products),
              ),
              _MenuEntry(
                key: const Key('menu_item_qty_adjustments'),
                icon: Icons.tune_outlined,
                title: l10n.stockAdjustmentsTitle,
                onTap: () => context.push(AppRoutes.qtyAdjustments),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _MenuSectionCard(
            title: l10n.menuSectionClinicalAndAccount,
            items: [
              _MenuEntry(
                key: const Key('menu_item_medication_record'),
                icon: Icons.medication_liquid_outlined,
                title: l10n.medicationRecordTitle,
                onTap: () => context.push(AppRoutes.medicationRecord),
              ),
              _MenuEntry(
                key: const Key('menu_item_clinic_sops'),
                icon: Icons.menu_book_outlined,
                title: l10n.clinicSopsTitle,
                onTap: () => context.push(AppRoutes.sops),
              ),
              _MenuEntry(
                key: const Key('menu_item_doctor_profile'),
                icon: Icons.person_outline_rounded,
                title: l10n.practitionerProfile,
                onTap: () => context.push(AppRoutes.doctorProfile),
              ),
              if (canManageStaff)
                _MenuEntry(
                  key: const Key('menu_item_staff_management'),
                  icon: Icons.group_outlined,
                  title: l10n.manageClinicStaff,
                  onTap: () => context.push(AppRoutes.staffManagement),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MenuEntry {
  final Key? key;
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _MenuEntry({
    this.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });
}

class _MenuSectionCard extends StatelessWidget {
  final String title;
  final List<_MenuEntry> items;

  const _MenuSectionCard({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppColors.warmAmbientShadow,
      ),
      child: Material(
        color: AppColors.surfaceWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.borderWarm),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 16, 6),
            child: Text(
              title,
              style: AppTextStyles.titleMedium.copyWith(
                color: AppColors.textCharcoal,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0)
              const Divider(
                height: 1,
                indent: 16,
                endIndent: 16,
                color: AppColors.borderWarm,
              ),
            ListTile(
              key: items[i].key,
              contentPadding:
                  const EdgeInsetsDirectional.fromSTEB(16, 2, 12, 2),
              leading: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.primaryEmerald.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  items[i].icon,
                  color: AppColors.primaryEmerald,
                  size: 20,
                ),
              ),
              title: Text(
                items[i].title,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textCharcoal,
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing: const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textMuted,
              ),
              onTap: items[i].onTap,
            ),
          ],
          const SizedBox(height: 6),
        ],
      ),
    ),
  );
  }
}
