import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/theme/app_text_styles.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/journal/providers/journal_provider.dart';
import 'package:miu/core/extensions/datetime_ext.dart';

/// Journal List Screen — Tampil daftar semua entri.
class JournalScreen extends ConsumerWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entriesAsync = ref.watch(journalListProvider);

    return Scaffold(
      backgroundColor: AppColors.cream,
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
                    style: AppTextStyles.bodyLarge,
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(24),
            itemCount: entries.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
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
                    color: AppColors.warmWhite,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.peach, width: 2.5),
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
                                Text(
                                  entry.mood.emoji,
                                  style: const TextStyle(fontSize: 14),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  entry.mood.toLocalizedString(context),
                                  style: const TextStyle(
                                    fontFamily: 'Nunito',
                                    fontWeight:
                                        String.fromEnvironment(
                                              'dart.vm.product',
                                            ) ==
                                            'true'
                                        ? FontWeight.w700
                                        : FontWeight.bold,
                                    fontSize: 11,
                                    color: AppColors.ink,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            entry.createdAt.formattedShort,
                            style: AppTextStyles.caption,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        entry.feelingText,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodyLarge.copyWith(height: 1.5),
                      ),
                      if (entry.tags.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: entry.tags.map((tag) {
                            return Text(
                              '#$tag',
                              style: const TextStyle(
                                fontFamily: 'Nunito',
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                                color: AppColors.inkMuted,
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
        error: (err, __) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
