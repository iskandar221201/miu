import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/theme/app_text_styles.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/grounding_bridge/providers/grounding_provider.dart';
import 'package:miu/shared/widgets/miu_button.dart';
import 'package:miu/shared/widgets/miu_text_field.dart';
import 'package:miu/shared/widgets/miu_step_badge.dart';

/// Step 1: Feeling Layer (Apa yang dirasa)
class Step1FeelingScreen extends ConsumerStatefulWidget {
  const Step1FeelingScreen({super.key});

  @override
  ConsumerState<Step1FeelingScreen> createState() => _Step1FeelingScreenState();
}

class _Step1FeelingScreenState extends ConsumerState<Step1FeelingScreen> {
  final _controller = TextEditingController();
  MoodType? _selectedMood;

  @override
  void initState() {
    super.initState();
    final state = ref.read(groundingSessionProvider);
    _controller.text = state.feelingText ?? '';
    _selectedMood = state.mood;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_controller.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.step1EmptyFeelingError)),
      );
      return;
    }

    ref
        .read(groundingSessionProvider.notifier)
        .setFeeling(text: _controller.text.trim(), mood: _selectedMood!);
    context.push(AppRoutes.step2);
  }

  void _onCancel() {
    ref.read(groundingSessionProvider.notifier).reset();
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: _onCancel,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MiuStepBadge(icon: '☁️', label: context.l10n.step1Badge),
              const SizedBox(height: 20),
              Text(context.l10n.step1Title, style: AppTextStyles.displayMedium),
              const SizedBox(height: 8),
              Text(context.l10n.step1Subtitle, style: AppTextStyles.bodySmall),
              const SizedBox(height: 24),
              MiuTextField(
                controller: _controller,
                promptLabel: context.l10n.step1InputPrompt,
                hintText: context.l10n.step1InputPlaceholder,
              ),
              const SizedBox(height: 32),
              Text(
                context.l10n.step1MoodLabel,
                style: AppTextStyles.labelBold.copyWith(fontSize: 14),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: MoodType.values.map((mood) {
                  final isSelected = _selectedMood == mood;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedMood = mood),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Color(mood.colorValue)
                            : AppColors.warmWhite,
                        border: Border.all(
                          color: isSelected ? AppColors.coral : AppColors.peach,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            mood.emoji,
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            mood.toLocalizedString(context),
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              color: isSelected
                                  ? AppColors.ink
                                  : AppColors.inkSoft,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 48),
              MiuButton(label: context.l10n.step1Cta, onPressed: _onNext),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
