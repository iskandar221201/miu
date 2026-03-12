import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/theme/app_text_styles.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/journal/providers/journal_provider.dart';
import 'package:miu/core/extensions/datetime_ext.dart';
import 'package:miu/shared/widgets/back_button_widget.dart';

/// Journal Detail Screen
class JournalDetailScreen extends ConsumerWidget {
  const JournalDetailScreen({super.key, required this.entryId});

  final String entryId;

  void _confirmDelete(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.warmWhite,
        title: const Text('Hapus Catatan?', style: AppTextStyles.displayMedium),
        content: const Text(
          'Catatan ini akan hilang permanen dari hp-mu. Mau dilanjut?',
          style: AppTextStyles.bodyLarge,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'batal',
              style: TextStyle(
                color: AppColors.inkSoft,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              ref.read(journalRepositoryProvider).deleteEntry(entryId).then((
                _,
              ) {
                ref.invalidate(journalListProvider);
                if (context.mounted) {
                  Navigator.pop(ctx);
                  context.pop();
                }
              });
            },
            child: const Text(
              'hapus',
              style: TextStyle(
                color: AppColors.warmRed,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entryAsync = ref.watch(journalDetailProvider(entryId));

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: entryAsync.when(
          data: (entry) {
            if (entry == null) {
              return const Center(child: Text('Entry tidak ditemukan'));
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      BackButtonWidget(onTap: () => context.pop()),
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: AppColors.inkMuted,
                        ),
                        onPressed: () => _confirmDelete(context, ref),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        entry.createdAt.formattedFull,
                        style: AppTextStyles.displayMedium.copyWith(
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        entry.createdAt.formattedShort.split('·')[1].trim(),
                        style: AppTextStyles.caption.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  _DetailSection(
                    title: 'Feeling Layer',
                    content: entry.feelingText,
                    icon: '☁️',
                    mood: entry.mood,
                  ),
                  const SizedBox(height: 24),
                  _DetailSection(
                    title: 'Fact Layer',
                    content: entry.factText,
                    icon: '⚓',
                    tags: entry.tags,
                  ),
                  if (entry.reframeText != null &&
                      entry.reframeText!.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    _DetailSection(
                      title: 'Synthesis',
                      content: entry.reframeText!,
                      icon: '⚖️',
                      truthAnswer: entry.truthCheckAnswer,
                    ),
                  ],
                  if (entry.microPoetry != null) ...[
                    const SizedBox(height: 32),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.peach,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Center(
                        child: Text(
                          entry.microPoetry!,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodyLarge.copyWith(
                            fontStyle: FontStyle.italic,
                            color: AppColors.inkSoft,
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 48),
                ],
              ),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, __) => Center(child: Text('Error: $err')),
        ),
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({
    required this.title,
    required this.content,
    required this.icon,
    this.mood,
    this.tags,
    this.truthAnswer,
  });

  final String title;
  final String content;
  final String icon;
  final MoodType? mood;
  final List<String>? tags;
  final String? truthAnswer;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.warmWhite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.peach, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(icon, style: const TextStyle(fontSize: 18)),
              const SizedBox(width: 10),
              Text(
                title,
                style: AppTextStyles.labelBold.copyWith(
                  fontSize: 14,
                  color: AppColors.ink,
                ),
              ),
              const Spacer(),
              if (mood != null)
                Text(mood!.emoji, style: const TextStyle(fontSize: 18)),
              if (truthAnswer != null)
                Text(
                  'Ans: $truthAnswer',
                  style: AppTextStyles.caption.copyWith(color: AppColors.coral),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: AppTextStyles.bodyLarge.copyWith(color: AppColors.inkSoft),
          ),
          if (tags != null && tags!.isNotEmpty) ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tags!.map((tag) {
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
    );
  }
}
