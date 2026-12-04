import 'package:decimal/decimal.dart';

/// Clinical and Sync Validation Utilities for Medication Dosages and UTC Timestamps.
///
/// Encapsulates strict fail-closed validation rules shared across DAOs and sync conflict resolvers.
class DoseValidators {
  static final _qtyRe = RegExp(r'^\d{1,7}(\.\d{1,4})?$');

  /// Strictly validates and normalizes decimal quantities (max 4 decimal places, no exponents/signs, no rounding).
  ///
  /// Returns standard 4-decimal representation (e.g. "1.5" -> "1.5000") or null if invalid.
  static String? normalizeDoseQty(String raw) {
    final trimmed = raw.trim();
    if (!_qtyRe.hasMatch(trimmed)) return null;
    final d = Decimal.tryParse(trimmed);
    if (d == null || d <= Decimal.zero) return null;
    return d.toStringAsFixed(4);
  }

  static final _isoRe = RegExp(
    r'^(\d{4})-(\d{2})-(\d{2})[T ](\d{2}):(\d{2})(?::(\d{2})(?:\.(\d{1,9}))?)?\s?([zZ]|[+-]\d{2}(?::?\d{2})?)?$',
  );

  /// Parses an ISO-8601 or SQL datetime string strictly into a UTC DateTime object.
  ///
  /// In accordance with the VetManager backend API contract, SQL-format datetime strings
  /// without an explicit timezone offset are guaranteed to be stored and emitted in UTC.
  /// Rejects date-only strings, out-of-range timezone offsets (beyond -12:00 to +14:00, or invalid minutes),
  /// and calendar rollover (e.g. Feb 29 on non-leap years, Apr 31, hour 25).
  static DateTime? parseUtc(dynamic val) {
    if (val == null) return null;
    if (val is! String) return null;
    final s = val.trim();
    if (s.isEmpty) return null;

    final m = _isoRe.firstMatch(s);
    if (m == null) return null;

    final y = int.parse(m[1]!);
    final mo = int.parse(m[2]!);
    final d = int.parse(m[3]!);
    final h = int.parse(m[4]!);
    final mi = int.parse(m[5]!);
    final sec = int.parse(m[6] ?? '0');
    final us = m[7] == null ? 0 : int.parse(m[7]!.padRight(6, '0').substring(0, 6));

    final wall = DateTime.utc(y, mo, d, h, mi, sec, 0, us);
    // Reject calendar/time rollover (e.g. Feb 30, hour 25, 60 seconds)
    if (wall.year != y ||
        wall.month != mo ||
        wall.day != d ||
        wall.hour != h ||
        wall.minute != mi ||
        wall.second != sec) {
      return null;
    }

    final tz = m[8];
    if (tz == null) {
      return wall;
    }
    if (tz == 'Z' || tz == 'z') {
      return wall;
    }

    final sign = tz[0] == '-' ? -1 : 1;
    final digits = tz.substring(1).replaceAll(':', '');
    final hours = int.parse(digits.substring(0, 2));
    final minutes = digits.length >= 4 ? int.parse(digits.substring(2, 4)) : 0;

    // Real-world timezone offsets range strictly from -12:00 to +14:00, minutes must be 0-59
    if (minutes > 59) return null;
    if (sign == 1) {
      if (hours > 14 || (hours == 14 && minutes > 0)) return null;
    } else {
      if (hours > 12 || (hours == 12 && minutes > 0)) return null;
    }

    final off = Duration(hours: hours, minutes: minutes);
    return wall.subtract(off * sign);
  }
}
