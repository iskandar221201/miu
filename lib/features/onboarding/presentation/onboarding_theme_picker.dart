import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/core/theme/app_theme_mode.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/theme/feminine_colors.dart';
import 'package:miu/core/theme/neutral_colors.dart';
import 'package:miu/core/theme/feminine_theme.dart';
import 'package:miu/core/theme/neutral_theme.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/features/onboarding/providers/onboarding_provider.dart';

/// Onboarding page 2 / Profile reuse — Theme picker.
///
/// Dua kartu besar memilih "gaya" (bukan gender).
/// Widget ini bisa di-reuse di profil theme screen.
class OnboardingThemePicker extends ConsumerWidget {
  const OnboardingThemePicker({
    super.key,
    this.onNext,
    this.onBack,
    this.isStandalone = false,
  });

  /// Callback jika dipakai di onboarding.
  final VoidCallback? onNext;
  final VoidCallback? onBack;

  /// True jika dipakai di profil (pakai theme provider langsung).
  final bool isStandalone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = MiuTheme.of(context);
    final l10n = context.l10n;
    final selected = ref.watch(onboardingSelectedThemeProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          Text(l10n.onboardingThemeTitle, style: theme.displayMedium),
          const SizedBox(height: 8),
          Text(l10n.onboardingThemeSubtitle, style: theme.bodySmall),
          const SizedBox(height: 28),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: _ThemeCard(
                    mode: AppThemeMode.feminine,
                    isSelected: selected == AppThemeMode.feminine,
                    previewTheme: FeminineTheme(),
                    previewColors: (
                      bg: FeminineColors.background,
                      primary: FeminineColors.primary,
                      accent: FeminineColors.surfaceAlt,
                    ),
                    emoji: '🐱',
                    onTap: () {
                      ref
                          .read(onboardingSelectedThemeProvider.notifier)
                          .setTheme(AppThemeMode.feminine);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ThemeCard(
                    mode: AppThemeMode.neutral,
                    isSelected: selected == AppThemeMode.neutral,
                    previewTheme: NeutralTheme(),
                    previewColors: (
                      bg: NeutralColors.background,
                      primary: NeutralColors.primary,
                      accent: NeutralColors.surfaceAlt,
                    ),
                    emoji: '〇',
                    onTap: () {
                      ref
                          .read(onboardingSelectedThemeProvider.notifier)
                          .setTheme(AppThemeMode.neutral);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              if (onBack != null)
                TextButton(
                  onPressed: onBack,
                  child: Text(
                    l10n.generalBack,
                    style: TextStyle(color: theme.textMuted),
                  ),
                ),
              const Spacer(),
              if (onNext != null)
                ElevatedButton(
                  onPressed: onNext,
                  child: Text(l10n.onboardingNextButton),
                ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _ThemeCard extends StatelessWidget {
  const _ThemeCard({
    required this.mode,
    required this.isSelected,
    required this.previewTheme,
    required this.previewColors,
    required this.emoji,
    required this.onTap,
  });

  final AppThemeMode mode;
  final bool isSelected;
  final MiuTheme previewTheme;
  final ({Color bg, Color primary, Color accent}) previewColors;
  final String emoji;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [previewColors.bg, previewColors.accent],
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? previewColors.primary : previewColors.accent,
            width: isSelected ? 3 : 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: previewColors.primary.withValues(alpha: 0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 48)),
            const SizedBox(height: 16),
            Text(
              mode.displayName(l10n),
              style: previewTheme.labelBold.copyWith(fontSize: 15),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              mode.description(l10n),
              style: previewTheme.caption.copyWith(fontSize: 11),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (isSelected) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: previewColors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '✓',
                  style: TextStyle(
                    color: previewColors.bg,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
