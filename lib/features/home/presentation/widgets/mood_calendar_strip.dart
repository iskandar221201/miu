import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/home/providers/home_provider.dart';
import 'package:miu/shared/widgets/miu_blob_mascot.dart';

/// Mood calendar strip — 7 hari terakhir.
class MoodCalendarStrip extends ConsumerWidget {
  const MoodCalendarStrip({super.key});

  static const _dayLabels = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = MiuTheme.of(context);
    final weekAsync = ref.watch(weekMoodMapProvider);

    return weekAsync.when(
      data: (weekMap) {
        final today = DateTime.now();
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: weekMap.entries.map((entry) {
              final day = entry.key;
              final journalEntry = entry.value;
              final isToday =
                  day.year == today.year &&
                  day.month == today.month &&
                  day.day == today.day;

              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: Column(
                  children: [
                    Text(
                      _dayLabels[day.weekday - 1],
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w700,
                        fontSize: 9,
                        color: theme.textMuted,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: journalEntry != null
                            ? Color(journalEntry.mood.colorValue)
                            : theme.surfaceAlt,
                        border: isToday
                            ? Border.all(color: theme.primary, width: 2)
                            : null,
                      ),
                      child: Center(
                        child: journalEntry != null
                            ? MiuBlobMascot(
                                emoji: journalEntry.mood.emoji,
                                size: 16,
                              )
                            : const SizedBox.shrink(),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        );
      },
      loading: () => const SizedBox(height: 50),
      error: (err, stack) => const SizedBox(height: 50),
    );
  }
}
