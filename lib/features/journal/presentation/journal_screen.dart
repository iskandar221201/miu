import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/journal/providers/journal_provider.dart';
import 'package:miu/core/extensions/datetime_ext.dart';
import 'package:miu/shared/widgets/miu_blob_mascot.dart';

/// Journal List Screen — Tampil daftar semua entri.
class JournalScreen extends ConsumerWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = MiuTheme.of(context);
    final entriesAsync = ref.watch(journalListProvider);

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(title: Text(context.l10n.journalTitle)),
      body: entriesAsync.when(
        data: (entries) {
          if (entries.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('☁️', style: TextStyle(fontSize: 60)),
                  const SizedBox(height: 24),
                  Text(
                    context.l10n.journalEmptyState,
                    textAlign: TextAlign.center,
                    style: theme.bodyLarge,
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(24),
            itemCount: entries.length,
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final entry = entries[index];
              return GestureDetector(
                onTap: () {
                  context.push(
                    AppRoutes.journalDetail.replaceFirst(':id', entry.id),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: theme.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: theme.surfaceAlt, width: 2.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Color(entry.mood.colorValue),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                MiuBlobMascot(
                                  emoji: entry.mood.emoji,
                                  size: 20,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  entry.mood.toLocalizedString(context),
                                  style: TextStyle(
                                    fontFamily: 'Nunito',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                    color: theme.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            entry.createdAt.formattedShort,
                            style: theme.caption,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        entry.feelingText,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: theme.bodyLarge.copyWith(height: 1.5),
                      ),
                      if (entry.tags.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: entry.tags.map((tag) {
                            return Text(
                              '#$tag',
                              style: TextStyle(
                                fontFamily: 'Nunito',
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                                color: theme.textMuted,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
