import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/theme/app_text_styles.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/features/grounding_bridge/providers/grounding_provider.dart';
import 'package:miu/shared/widgets/miu_button.dart';
import 'package:miu/shared/widgets/miu_text_field.dart';
import 'package:miu/shared/widgets/back_button_widget.dart';
import 'package:miu/shared/widgets/miu_tag_chip.dart';

/// Step 2: Fact Layer (Mencari fakta nyata)
class Step2FactScreen extends ConsumerStatefulWidget {
  const Step2FactScreen({super.key});

  @override
  ConsumerState<Step2FactScreen> createState() => _Step2FactScreenState();
}

class _Step2FactScreenState extends ConsumerState<Step2FactScreen> {
  final _controller = TextEditingController();
  final List<String> _selectedTags = [];

  List<String> _getAvailableTags(BuildContext context) {
    return [
      context.l10n.tagWork,
      context.l10n.tagFamily,
      context.l10n.tagFriendship,
      context.l10n.tagHealth,
      context.l10n.tagFinancial,
      context.l10n.tagOverthinking,
      context.l10n.tagBurnout,
      context.l10n.tagRandom,
    ];
  }

  @override
  void initState() {
    super.initState();
    final state = ref.read(groundingSessionProvider);
    _controller.text = state.factText ?? '';
    _selectedTags.addAll(state.tags);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleTag(String tag) {
    setState(() {
      if (_selectedTags.contains(tag)) {
        _selectedTags.remove(tag);
      } else {
        if (_selectedTags.length < 3) {
          _selectedTags.add(tag);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.step2MaxTagError)),
          );
        }
      }
    });
  }

  void _onNext() {
    if (_controller.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.step2EmptyFactError)));
      return;
    }

    ref
        .read(groundingSessionProvider.notifier)
        .setFact(text: _controller.text.trim(), tags: _selectedTags);
    context.push(AppRoutes.step3);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BackButtonWidget(onTap: () => context.pop()),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  context.l10n.step2Badge,
                  style: AppTextStyles.caption.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.coral,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(context.l10n.step2Title, style: AppTextStyles.displayMedium),
              const SizedBox(height: 8),
              Text(context.l10n.step2Subtitle, style: AppTextStyles.bodySmall),
              const SizedBox(height: 24),
              MiuTextField(
                controller: _controller,
                promptLabel: context.l10n.step2InputPrompt,
                hintText: context.l10n.step2InputPlaceholder,
              ),
              const SizedBox(height: 32),
              Text(
                context.l10n.step2TagLabel,
                style: AppTextStyles.labelBold.copyWith(fontSize: 14),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 10,
                children: _getAvailableTags(context).map((tag) {
                  return MiuTagChip(
                    label: '#$tag',
                    isSelected: _selectedTags.contains(tag),
                    onTap: () => _toggleTag(tag),
                  );
                }).toList(),
              ),
              const SizedBox(height: 48),
              MiuButton(label: context.l10n.step2Cta, onPressed: _onNext),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
