import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/theme/app_text_styles.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/features/grounding_bridge/providers/grounding_provider.dart';
import 'package:miu/shared/widgets/miu_button.dart';

/// Completion Screen — Tampil setelah save jurnal dengan micro-poetry.
class CompletionScreen extends ConsumerStatefulWidget {
  const CompletionScreen({super.key});

  @override
  ConsumerState<CompletionScreen> createState() => _CompletionScreenState();
}

class _CompletionScreenState extends ConsumerState<CompletionScreen> {
  @override
  void initState() {
    super.initState();
    // After returning from this screen, we want a clean state next time
    Future.microtask(() {
      ref.read(groundingSessionProvider.notifier).reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.read(groundingSessionProvider);

    return Scaffold(
      backgroundColor: AppColors.rose,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.warmWhite.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text('🌱', style: TextStyle(fontSize: 50)),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  context.l10n.completionTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.displayMedium.copyWith(
                    color: AppColors.warmWhite,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  context.l10n.completionSubtitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.warmWhite.withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 48),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.warmWhite,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Text(
                        context.l10n.completionStreak,
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.rose,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.microPoetry ??
                            'Semua akan baik-baik saja.\nTeruslah melangkah pelan-pelan.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontStyle: FontStyle.italic,
                          color: AppColors.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 48),
                MiuButton(
                  label: context.l10n.completionCta,
                  isSecondary: true,
                  onPressed: () => context.go(AppRoutes.home),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
