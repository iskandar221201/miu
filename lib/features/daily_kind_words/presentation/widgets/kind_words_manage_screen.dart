import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/features/daily_kind_words/models/kind_word.dart';
import 'package:miu/features/daily_kind_words/models/kind_word_category.dart';
import 'package:miu/features/daily_kind_words/providers/kind_words_provider.dart';
import 'package:miu/shared/widgets/back_button_widget.dart';
import 'package:uuid/uuid.dart';

/// Manage Kind Words
class KindWordsManageScreen extends ConsumerStatefulWidget {
  const KindWordsManageScreen({super.key});

  @override
  ConsumerState<KindWordsManageScreen> createState() =>
      _KindWordsManageScreenState();
}

class _KindWordsManageScreenState extends ConsumerState<KindWordsManageScreen> {
  final _addCtrl = TextEditingController();

  @override
  void dispose() {
    _addCtrl.dispose();
    super.dispose();
  }

  void _addWord() async {
    if (_addCtrl.text.trim().isEmpty) return;

    final newWord = KindWord.create(
      id: const Uuid().v4(),
      text: _addCtrl.text.trim(),
      category: KindWordCategory.validation,
      isDefault: false,
      createdAt: DateTime.now(),
    );

    await ref.read(kindWordsRepositoryProvider).addCustomWord(newWord);
    _addCtrl.clear();
    ref.invalidate(customKindWordsProvider);
  }

  void _deleteWord(String id) async {
    await ref.read(kindWordsRepositoryProvider).deleteCustomWord(id);
    ref.invalidate(customKindWordsProvider);
  }

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);
    final customWordsAsync = ref.watch(customKindWordsProvider);

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        leading: BackButtonWidget(onTap: () => context.pop()),
        leadingWidth: 100,
        title: Text(context.l10n.kindWordsManageTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.kindWordsAddTitle,
              style: theme.labelBold.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _addCtrl,
                    style: theme.bodyLarge,
                    decoration: InputDecoration(
                      hintText: context.l10n.kindWordsAddHint,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  onPressed: _addWord,
                  icon: const Icon(Icons.add_rounded),
                  style: IconButton.styleFrom(
                    backgroundColor: theme.primary,
                    foregroundColor: theme.surface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 48),
            Text(
              context.l10n.kindWordsCustomTitle,
              style: theme.labelBold.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 16),
            customWordsAsync.when(
              data: (words) {
                if (words.isEmpty) {
                  return Text(context.l10n.kindWordsEmptyCustom);
                }
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: words.length,
                  itemBuilder: (context, index) {
                    final word = words[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(word.text, style: theme.bodyLarge),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.delete_outline,
                          color: theme.primaryDark,
                        ),
                        onPressed: () => _deleteWord(word.id),
                      ),
                    );
                  },
                );
              },
              loading: () => const CircularProgressIndicator(),
              error: (err, stack) => const Text('Error'),
            ),
          ],
        ),
      ),
    );
  }
}
