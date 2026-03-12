import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/providers/theme_provider.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/features/onboarding/providers/onboarding_provider.dart';
import 'package:miu/features/onboarding/presentation/onboarding_theme_picker.dart';

/// Profile screen — Theme & Display switcher.
/// Reuses OnboardingThemePicker widget.
class ThemeScreen extends ConsumerWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = MiuTheme.of(context);
    final l10n = context.l10n;
    final currentMode = ref.watch(appThemeModeNotifierProvider);

    // Sync the onboarding picker state with the actual theme.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(onboardingSelectedThemeProvider.notifier).setTheme(currentMode);
    });

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(title: Text(l10n.profileTheme)),
      body: Column(
        children: [
          Expanded(child: OnboardingThemePicker(isStandalone: true)),
          Padding(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final selected = ref.read(onboardingSelectedThemeProvider);
                  ref
                      .read(appThemeModeNotifierProvider.notifier)
                      .setTheme(selected);
                  Navigator.of(context).pop();
                },
                child: Text(l10n.generalSave),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
