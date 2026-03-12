/// Date utility functions.
class MiuDateUtils {
  MiuDateUtils._();

  /// Daftar 7 hari terakhir, termasuk hari ini.
  static List<DateTime> getLast7Days() {
    final now = DateTime.now();
    return List.generate(7, (i) {
      return DateTime(now.year, now.month, now.day - (6 - i));
    });
  }

  /// Hitung streak (hari berturut-turut ada entry).
  static int calculateStreak(List<DateTime> entryDates) {
    if (entryDates.isEmpty) return 0;

    final sorted = entryDates.toList()..sort((a, b) => b.compareTo(a));

    final today = DateTime.now();
    final normalizedToday = DateTime(today.year, today.month, today.day);

    // Cek apakah hari ini ada entry
    final firstDate = DateTime(
      sorted.first.year,
      sorted.first.month,
      sorted.first.day,
    );
    if (firstDate != normalizedToday &&
        firstDate != normalizedToday.subtract(const Duration(days: 1))) {
      return 0;
    }

    int streak = 1;
    for (int i = 0; i < sorted.length - 1; i++) {
      final current = DateTime(sorted[i].year, sorted[i].month, sorted[i].day);
      final previous = DateTime(
        sorted[i + 1].year,
        sorted[i + 1].month,
        sorted[i + 1].day,
      );

      final diff = current.difference(previous).inDays;
      if (diff == 1) {
        streak++;
      } else if (diff > 1) {
        break;
      }
      // diff == 0 artinya hari sama, skip
    }

    return streak;
  }
}
