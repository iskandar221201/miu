import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/journal/providers/journal_provider.dart';
import 'package:miu/core/extensions/datetime_ext.dart';
import 'package:miu/shared/widgets/back_button_widget.dart';
import 'package:miu/shared/widgets/miu_blob_mascot.dart';

/// Journal Detail Screen
class JournalDetailScreen extends ConsumerWidget {
  const JournalDetailScreen({super.key, required this.entryId});

  final String entryId;

  void _confirmDelete(BuildContext context, WidgetRef ref) {
    final theme = MiuTheme.of(context);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: theme.surface,
        title: Text('Hapus Catatan?', style: theme.displayMedium),
        content: Text(
          'Catatan ini akan hilang permanen dari hp-mu. Mau dilanjut?',
          style: theme.bodyLarge,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'batal',
              style: TextStyle(
                color: theme.textSecondary,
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
            child: Text(
              'hapus',
              style: TextStyle(
                color: theme.primaryDark,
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
    final theme = MiuTheme.of(context);
    final entryAsync = ref.watch(journalDetailProvider(entryId));

    return Scaffold(
      backgroundColor: theme.background,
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
                        icon: Icon(
                          Icons.delete_outline_rounded,
                          color: theme.textMuted,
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
                        style: theme.displayMedium.copyWith(fontSize: 20),
                      ),
                      Text(
                        entry.createdAt.formattedShort.split('·')[1].trim(),
                        style: theme.caption.copyWith(fontSize: 12),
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
                        color: theme.surfaceAlt,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Center(
                        child: Text(
                          entry.microPoetry!,
                          textAlign: TextAlign.center,
                          style: theme.bodyLarge.copyWith(
                            fontStyle: FontStyle.italic,
                            color: theme.textSecondary,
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
          error: (err, stack) => Center(child: Text('Error: $err')),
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
    final theme = MiuTheme.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.surfaceAlt, width: 2),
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
                style: theme.labelBold.copyWith(
                  fontSize: 14,
                  color: theme.textPrimary,
                ),
              ),
              const Spacer(),
              if (mood != null) MiuBlobMascot(emoji: mood!.emoji, size: 24),
              if (truthAnswer != null)
                Text(
                  'Ans: $truthAnswer',
                  style: theme.caption.copyWith(color: theme.primary),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: theme.bodyLarge.copyWith(color: theme.textSecondary),
          ),
          if (tags != null && tags!.isNotEmpty) ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tags!.map((tag) {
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
    );
  }
}
