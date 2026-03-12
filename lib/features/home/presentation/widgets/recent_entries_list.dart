import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/journal/providers/journal_provider.dart';
import 'package:miu/core/extensions/datetime_ext.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/shared/widgets/miu_blob_mascot.dart';

/// Recent entries list — maks 3 item terbaru.
class RecentEntriesList extends ConsumerWidget {
  const RecentEntriesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = MiuTheme.of(context);
    final entriesAsync = ref.watch(journalListProvider);

    return entriesAsync.when(
      data: (entries) {
        if (entries.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Center(
              child: Text(
                context.l10n.homeEmptyState,
                textAlign: TextAlign.center,
                style: theme.bodySmall,
              ),
            ),
          );
        }

        final recent = entries.take(3).toList();
        return Column(
          children: recent.map((entry) {
            return Container(
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: theme.surface,
                border: Border.all(color: theme.surfaceAlt, width: 2.5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  MiuBlobMascot(emoji: entry.mood.emoji, size: 26),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.feelingText.length > 40
                              ? '${entry.feelingText.substring(0, 40)}...'
                              : entry.feelingText,
                          style: theme.labelBold.copyWith(
                            fontSize: 13,
                            color: theme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          entry.createdAt.formattedShort,
                          style: theme.caption.copyWith(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  if (entry.tags.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: theme.surfaceAlt,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        entry.tags.first,
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontWeight: FontWeight.w700,
                          fontSize: 10,
                          color: theme.primaryDark,
                        ),
                      ),
                    ),
                ],
              ),
            );
          }).toList(),
        );
      },
      loading: () => const SizedBox(height: 100),
      error: (err, stack) => const SizedBox(height: 100),
    );
  }
}
