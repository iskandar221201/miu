import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/grounding_bridge/providers/grounding_provider.dart';
import 'package:miu/shared/widgets/miu_button.dart';
import 'package:miu/shared/widgets/miu_text_field.dart';
import 'package:miu/shared/widgets/miu_step_badge.dart';
import 'package:miu/shared/widgets/back_button_widget.dart';
import 'package:miu/shared/widgets/miu_blob_mascot.dart';

/// Step 3: Synthesis (Truth Check & Reframe)
class Step3SynthesisScreen extends ConsumerStatefulWidget {
  const Step3SynthesisScreen({super.key});

  @override
  ConsumerState<Step3SynthesisScreen> createState() =>
      _Step3SynthesisScreenState();
}

class _Step3SynthesisScreenState extends ConsumerState<Step3SynthesisScreen> {
  final _reframeController = TextEditingController();
  String? _truthAnswer;

  @override
  void initState() {
    super.initState();
    final state = ref.read(groundingSessionProvider);
    _truthAnswer = state.truthCheckAnswer;
    _reframeController.text = state.reframeText ?? '';
  }

  @override
  void dispose() {
    _reframeController.dispose();
    super.dispose();
  }

  void _onSave() async {
    if (_truthAnswer == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.step3EmptyReframeError)),
      );
      return;
    }

    final notifier = ref.read(groundingSessionProvider.notifier);
    notifier.setTruthCheck(_truthAnswer!);
    if (_reframeController.text.trim().isNotEmpty) {
      notifier.setReframe(_reframeController.text.trim());
    }

    final mood = ref.read(groundingSessionProvider).mood;
    final poetry =
        '${context.l10n.poetryLine1}\n'
        '${context.l10n.poetryLine2}\n'
        '${context.l10n.poetryLine3} (${mood?.emoji ?? ''})';
    notifier.setMicroPoetry(poetry);

    await notifier.saveAndComplete();
    if (mounted) context.pushReplacement(AppRoutes.completion);
  }

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);

    return Scaffold(
      backgroundColor: theme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BackButtonWidget(onTap: () => context.pop()),
              const SizedBox(height: 16),
              MiuStepBadge(icon: '⚖️', label: context.l10n.step3Badge),
              const SizedBox(height: 20),
              Text(context.l10n.step3TruthPrompt, style: theme.displayMedium),
              const SizedBox(height: 12),
              if (ref.read(groundingSessionProvider).mood != null)
                Center(
                  child: MiuBlobMascot(
                    emoji: ref.read(groundingSessionProvider).mood!.emoji,
                    size: 60,
                  ),
                ),
              const SizedBox(height: 24),
              _TruthCheckOption(
                label: context.l10n.truthOptionYes,
                isSelected: _truthAnswer == 'Ya',
                onTap: () => setState(() => _truthAnswer = 'Ya'),
              ),
              _TruthCheckOption(
                label: context.l10n.truthOptionNo,
                isSelected: _truthAnswer == 'Tidak',
                onTap: () => setState(() => _truthAnswer = 'Tidak'),
              ),
              _TruthCheckOption(
                label: context.l10n.truthOptionMaybe,
                isSelected: _truthAnswer == 'Mungkin',
                onTap: () => setState(() => _truthAnswer = 'Mungkin'),
              ),
              const SizedBox(height: 32),
              Divider(color: theme.surfaceAlt, thickness: 2),
              const SizedBox(height: 24),
              Text(
                context.l10n.step3Title,
                style: theme.displayMedium.copyWith(fontSize: 18),
              ),
              const SizedBox(height: 8),
              Text(context.l10n.step3Subtitle, style: theme.bodySmall),
              const SizedBox(height: 16),
              MiuTextField(
                controller: _reframeController,
                promptLabel: context.l10n.step3ReframePrompt,
                hintText: context.l10n.step3ReframeHint,
                minLines: 3,
                maxLines: 5,
              ),
              const SizedBox(height: 48),
              MiuButton(
                label: context.l10n.step3CtaPrimary,
                onPressed: _onSave,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _TruthCheckOption extends StatelessWidget {
  const _TruthCheckOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? theme.primaryLight : theme.surface,
          border: Border.all(
            color: isSelected ? theme.primary : theme.surfaceAlt,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: isSelected ? theme.surface : theme.textMuted,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: isSelected ? theme.surface : theme.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
