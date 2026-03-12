import 'package:intl/intl.dart';

/// DateTime extension helpers.
extension DateTimeExt on DateTime {
  /// Cek apakah hari yang sama.
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  /// Format: "Kamis, 12 Maret"
  String get formattedFull {
    return DateFormat('EEEE, d MMMM', 'id_ID').format(this);
  }

  /// Format: "12 Mar · 20:05"
  String get formattedShort {
    return '${DateFormat('d MMM', 'id_ID').format(this)} · ${DateFormat('HH:mm').format(this)}';
  }

  /// Format: "yyyy-MM-dd" untuk Hive key.
  String get dateKey {
    return DateFormat('yyyy-MM-dd').format(this);
  }

  /// Format: "Maret 2026" untuk grouping journal.
  String get monthYear {
    return DateFormat('MMMM yyyy', 'id_ID').format(this);
  }

  /// Ambil nama hari pendek (Sen, Sel, Rab...).
  String get shortDayName {
    return DateFormat('E', 'id_ID').format(this);
  }
}
