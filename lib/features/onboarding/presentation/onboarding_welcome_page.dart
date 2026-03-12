import 'package:flutter/material.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/extensions/context_ext.dart';

/// Onboarding page 1 — Selamat datang.
class OnboardingWelcomePage extends StatelessWidget {
  const OnboardingWelcomePage({super.key, required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),
          // Mascot emoji besar
          Text(theme.mascotEmoji, style: const TextStyle(fontSize: 80)),
          const SizedBox(height: 24),
          Text(
            l10n.appName,
            style: theme.displayLarge.copyWith(fontSize: 36),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.onboardingWelcomeSubtitle,
            style: theme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const Spacer(flex: 3),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onNext,
              child: Text(l10n.onboardingNextButton),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
