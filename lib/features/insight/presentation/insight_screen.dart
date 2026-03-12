import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/theme/app_text_styles.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/insight/providers/insight_provider.dart';

/// Insight Screen: Statistik mini dari jurnal.
class InsightScreen extends ConsumerWidget {
  const InsightScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final freqAsync = ref.watch(tagFrequencyProvider);
    final topMoodAsync = ref.watch(weekTopMoodProvider);

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(context.l10n.insightTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.peach,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.insightMoodLabel,
                    style: AppTextStyles.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  topMoodAsync.when(
                    data: (mood) {
                      if (mood == null) {
                        return Text(
                          context.l10n.insightEmptyMood,
                          style: AppTextStyles.displayMedium.copyWith(
                            fontSize: 18,
                          ),
                        );
                      }
                      return Row(
                        children: [
                          Text(
                            mood.emoji,
                            style: const TextStyle(fontSize: 40),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  mood.toLocalizedString(context).toUpperCase(),
                                  style: AppTextStyles.displayMedium,
                                ),
                                Text(
                                  context.l10n.insightMoodMessage,
                                  style: AppTextStyles.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (_, __) => const Text('Error load data'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Text(
              context.l10n.insightTriggerLabel,
              style: AppTextStyles.labelBold.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 16),
            freqAsync.when(
              data: (freq) {
                if (freq.isEmpty) {
                  return Text(context.l10n.insightEmptyData);
                }

                final sorted = freq.entries.toList()
                  ..sort((a, b) => b.value.compareTo(a.value));

                return Column(
                  children: sorted.take(5).map((e) {
                    final isTop = e.key == sorted.first.key;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.warmWhite,
                        borderRadius: BorderRadius.circular(16),
                        border: isTop
                            ? Border.all(color: AppColors.rose, width: 2)
                            : Border.all(color: AppColors.peach),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('#${e.key}', style: AppTextStyles.bodyLarge),
                          Text(
                            context.l10n.insightTimes(e.value),
                            style: AppTextStyles.labelBold,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, __) => const Text('Error load data'),
            ),
            const SizedBox(height: 48),
            Center(
              child: Text(
                context.l10n.insightGraphMessage,
                textAlign: TextAlign.center,
                style: AppTextStyles.caption.copyWith(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
