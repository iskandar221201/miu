import 'package:flutter/material.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/constants/app_constants.dart';

/// Tombol utama Miu — primary & secondary.
class MiuButton extends StatelessWidget {
  const MiuButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isSecondary = false,
    this.leadingIcon,
  });

  final String label;
  final VoidCallback onPressed;
  final bool isSecondary;
  final Widget? leadingIcon;

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isSecondary ? theme.surface : theme.primary,
          foregroundColor: isSecondary ? theme.primary : theme.surface,
          padding: const EdgeInsets.symmetric(vertical: 17),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            side: isSecondary
                ? BorderSide(color: theme.border, width: 2.5)
                : BorderSide.none,
          ),
          elevation: isSecondary ? 0 : 4,
          shadowColor: theme.primary.withValues(alpha: 0.3),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leadingIcon != null) ...[
              leadingIcon!,
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: theme.labelBold.copyWith(
                color: isSecondary ? theme.primary : theme.surface,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
