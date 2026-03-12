import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/data/models/journal_entry.dart';
import 'package:miu/features/journal/providers/journal_provider.dart';
import 'package:miu/core/utils/date_utils.dart';

/// Provider untuk streak saat ini.
final currentStreakProvider = FutureProvider<int>((ref) async {
  final entries = await ref.watch(journalListProvider.future);
  final dates = entries.map((e) => e.createdAt).toList();
  return MiuDateUtils.calculateStreak(dates);
});

/// Provider untuk mood entries 7 hari terakhir.
final weekMoodMapProvider = FutureProvider<Map<DateTime, JournalEntry?>>((
  ref,
) async {
  final entries = await ref.watch(journalListProvider.future);
  final days = MiuDateUtils.getLast7Days();
  final map = <DateTime, JournalEntry?>{};

  for (final day in days) {
    final match = entries.where((e) {
      return e.createdAt.year == day.year &&
          e.createdAt.month == day.month &&
          e.createdAt.day == day.day;
    });
    map[day] = match.isNotEmpty ? match.first : null;
  }

  return map;
});
