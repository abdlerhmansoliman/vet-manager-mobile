import 'package:equatable/equatable.dart';

/// Lightweight inventory product option for medication administration selection.
class InventoryProductOption extends Equatable {
  final String id;
  final String sku;
  final String name;
  final String baseUnit;
  final bool isControlled;
  final String currentStockQty;

  const InventoryProductOption({
    required this.id,
    required this.sku,
    required this.name,
    required this.baseUnit,
    this.isControlled = false,
    this.currentStockQty = '0',
  });

  @override
  List<Object?> get props => [
        id,
        sku,
        name,
        baseUnit,
        isControlled,
        currentStockQty,
      ];
}
