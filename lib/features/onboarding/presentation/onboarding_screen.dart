import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive/hive.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/core/providers/theme_provider.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/features/onboarding/providers/onboarding_provider.dart';
import 'package:miu/features/onboarding/presentation/onboarding_welcome_page.dart';
import 'package:miu/features/onboarding/presentation/onboarding_theme_picker.dart';
import 'package:miu/features/onboarding/presentation/onboarding_name_input.dart';

/// Shell onboarding — PageView dengan 3 halaman.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late PageController _pageCtrl;

  @override
  void initState() {
    super.initState();
    _pageCtrl = PageController();
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  void _nextPage() {
    final current = ref.read(onboardingPageProvider);
    if (current < 2) {
      _pageCtrl.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
      ref.read(onboardingPageProvider.notifier).setPage(current + 1);
    }
  }

  void _prevPage() {
    final current = ref.read(onboardingPageProvider);
    if (current > 0) {
      _pageCtrl.previousPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
      ref.read(onboardingPageProvider.notifier).setPage(current - 1);
    }
  }

  Future<void> _finishOnboarding(String name) async {
    final selectedTheme = ref.read(onboardingSelectedThemeProvider);
    final box = Hive.box(HiveBoxes.settings);

    // Simpan nama
    await box.put(SettingsKeys.userName, name.trim());

    // Simpan tema
    await ref
        .read(appThemeModeNotifierProvider.notifier)
        .setTheme(selectedTheme);

    // Tandai onboarding selesai
    await box.put(SettingsKeys.onboardingDone, true);

    if (!mounted) return;
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);
    final currentPage = ref.watch(onboardingPageProvider);

    return Scaffold(
      backgroundColor: theme.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Page dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (i) {
                final isActive = i == currentPage;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: isActive ? 28 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: isActive ? theme.primary : theme.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: PageView(
                controller: _pageCtrl,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) {
                  ref.read(onboardingPageProvider.notifier).setPage(i);
                },
                children: [
                  OnboardingWelcomePage(onNext: _nextPage),
                  OnboardingThemePicker(onNext: _nextPage, onBack: _prevPage),
                  OnboardingNameInput(
                    onBack: _prevPage,
                    onFinish: _finishOnboarding,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
