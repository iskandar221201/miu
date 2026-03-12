import 'package:flutter/material.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/extensions/context_ext.dart';

/// Onboarding page 3 — Input nama pengguna.
class OnboardingNameInput extends StatefulWidget {
  const OnboardingNameInput({
    super.key,
    required this.onBack,
    required this.onFinish,
  });

  final VoidCallback onBack;
  final void Function(String name) onFinish;

  @override
  State<OnboardingNameInput> createState() => _OnboardingNameInputState();
}

class _OnboardingNameInputState extends State<OnboardingNameInput> {
  final _nameCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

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
          Text(theme.mascotEmoji, style: const TextStyle(fontSize: 64)),
          const SizedBox(height: 20),
          Text(
            l10n.onboardingNameTitle,
            style: theme.displayMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.onboardingNameSubtitle,
            style: theme.bodySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          TextField(
            controller: _nameCtrl,
            style: theme.bodyLarge,
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: l10n.profileNameHint,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 16,
              ),
            ),
            onSubmitted: (v) {
              if (v.trim().isNotEmpty) widget.onFinish(v);
            },
          ),
          const Spacer(flex: 3),
          Row(
            children: [
              TextButton(
                onPressed: widget.onBack,
                child: Text(
                  l10n.generalBack,
                  style: TextStyle(color: theme.textMuted),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  final name = _nameCtrl.text.trim();
                  if (name.isNotEmpty) {
                    widget.onFinish(name);
                  }
                },
                child: Text(l10n.onboardingFinishButton),
              ),
            ],
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
