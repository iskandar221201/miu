import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/providers/locale_provider.dart';

class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = MiuTheme.of(context);
    final currentLocale = ref.watch(appLocaleNotifierProvider);

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(title: Text(context.l10n.languageScreenTitle)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _LanguageTile(
            title: context.l10n.languageOptionEn,
            localeCode: 'en',
            currentLocale: currentLocale,
            onTap: () {
              ref
                  .read(appLocaleNotifierProvider.notifier)
                  .setLocale(const Locale('en'));
            },
          ),
          const SizedBox(height: 12),
          _LanguageTile(
            title: context.l10n.languageOptionId,
            localeCode: 'id',
            currentLocale: currentLocale,
            onTap: () {
              ref
                  .read(appLocaleNotifierProvider.notifier)
                  .setLocale(const Locale('id'));
            },
          ),
        ],
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.title,
    required this.localeCode,
    required this.onTap,
    this.currentLocale,
  });

  final String title;
  final String localeCode;
  final Locale? currentLocale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);
    final isSelected = currentLocale?.languageCode == localeCode;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(16),
          border: isSelected
              ? Border.all(color: theme.primary, width: 2)
              : Border.all(color: theme.surfaceAlt),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: theme.bodyLarge.copyWith(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle_rounded, color: theme.primary),
          ],
        ),
      ),
    );
  }
}
