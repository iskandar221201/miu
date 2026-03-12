import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/journal/providers/journal_provider.dart';

/// Provider untuk insight data.
final tagFrequencyProvider = FutureProvider<Map<String, int>>((ref) async {
  final entries = await ref.watch(journalListProvider.future);
  final freq = <String, int>{};
  for (final entry in entries) {
    for (final tag in entry.tags) {
      freq[tag] = (freq[tag] ?? 0) + 1;
    }
  }
  return freq;
});

/// Provider untuk mood terbanyak minggu ini.
final weekTopMoodProvider = FutureProvider<MoodType?>((ref) async {
  final entries = await ref.watch(journalListProvider.future);
  final now = DateTime.now();
  final weekStart = now.subtract(Duration(days: now.weekday - 1));
  final weekEntries = entries.where(
    (e) => e.createdAt.isAfter(
      DateTime(weekStart.year, weekStart.month, weekStart.day),
    ),
  );
  if (weekEntries.isEmpty) return null;

  final counts = <MoodType, int>{};
  for (final e in weekEntries) {
    counts[e.mood] = (counts[e.mood] ?? 0) + 1;
  }

  final sorted = counts.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  return sorted.first.key;
});
