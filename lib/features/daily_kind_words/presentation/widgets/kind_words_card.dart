import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/features/daily_kind_words/providers/kind_words_provider.dart';
import 'package:miu/features/daily_kind_words/models/kind_word_category.dart';

/// Daily kind words card — tampil di home screen.
class KindWordsCard extends ConsumerWidget {
  const KindWordsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = MiuTheme.of(context);
    final wordAsync = ref.watch(todayKindWordProvider(context));

    return wordAsync.when(
      data: (word) {
        return Container(
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [theme.primaryLight, theme.surfaceAlt],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: theme.border, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(word.category.emoji, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 10),
              Text(
                word.text,
                style: theme.bodyLarge.copyWith(
                  fontStyle: FontStyle.italic,
                  color: theme.textPrimary,
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const SizedBox(height: 80),
      error: (err, stack) => const SizedBox(height: 80),
    );
  }
}
