import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/theme/app_text_styles.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/journal/providers/journal_provider.dart';
import 'package:miu/core/extensions/datetime_ext.dart';
import 'package:miu/core/extensions/context_ext.dart';

/// Recent entries list — maks 3 item terbaru.
class RecentEntriesList extends ConsumerWidget {
  const RecentEntriesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                style: AppTextStyles.bodySmall,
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
                color: AppColors.warmWhite,
                border: Border.all(color: AppColors.peach, width: 2.5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(entry.mood.colorValue),
                    ),
                    child: Center(
                      child: Text(
                        entry.mood.emoji,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.feelingText.length > 40
                              ? '${entry.feelingText.substring(0, 40)}...'
                              : entry.feelingText,
                          style: AppTextStyles.labelBold.copyWith(
                            fontSize: 13,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          entry.createdAt.formattedShort,
                          style: AppTextStyles.caption.copyWith(fontSize: 11),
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
                        color: AppColors.peach,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        entry.tags.first,
                        style: const TextStyle(
                          fontFamily: 'Nunito',
                          fontWeight: FontWeight.w700,
                          fontSize: 10,
                          color: AppColors.warmRed,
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
      error: (_, __) => const SizedBox(height: 100),
    );
  }
}
