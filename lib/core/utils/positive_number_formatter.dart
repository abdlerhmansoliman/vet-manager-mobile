import 'package:flutter/services.dart';

/// Allows only positive decimal numbers (e.g. `12`, `12.5`, `0.25`) with up to [decimalRange] decimal places.
/// Blocks `-`, `+`, `e`, `E`, spaces, and duplicate decimal points.
class PositiveDecimalInputFormatter extends TextInputFormatter {
  PositiveDecimalInputFormatter({this.decimalRange = 4});

  final int decimalRange;

  late final RegExp _pattern = RegExp('^\\d*\\.?\\d{0,$decimalRange}\$');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }
    if (_pattern.hasMatch(newValue.text)) {
      return newValue;
    }
    return oldValue;
  }
}

/// Allows only non-negative integer digits (`0-9`).
class PositiveIntInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }
    if (RegExp(r'^\d+$').hasMatch(newValue.text)) {
      return newValue;
    }
    return oldValue;
  }
}
