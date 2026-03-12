import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/core/theme/app_theme_mode.dart';

class OnboardingPageNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void setPage(int page) => state = page;
}

/// Provider for onboarding page state.
final onboardingPageProvider = NotifierProvider<OnboardingPageNotifier, int>(
  OnboardingPageNotifier.new,
);

class OnboardingThemeNotifier extends Notifier<AppThemeMode> {
  @override
  AppThemeMode build() => AppThemeMode.feminine;

  void setTheme(AppThemeMode theme) => state = theme;
}

/// Provider for selected theme during onboarding (before persisted).
final onboardingSelectedThemeProvider =
    NotifierProvider<OnboardingThemeNotifier, AppThemeMode>(
      OnboardingThemeNotifier.new,
    );
