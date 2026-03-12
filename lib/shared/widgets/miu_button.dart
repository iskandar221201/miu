import 'package:flutter/material.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/theme/app_text_styles.dart';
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
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isSecondary ? AppColors.warmWhite : AppColors.coral,
          foregroundColor: isSecondary ? AppColors.coral : AppColors.warmWhite,
          padding: const EdgeInsets.symmetric(vertical: 17),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            side: isSecondary
                ? const BorderSide(color: AppColors.blush, width: 2.5)
                : BorderSide.none,
          ),
          elevation: isSecondary ? 0 : 4,
          shadowColor: AppColors.coral.withValues(alpha: 0.3),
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
              style: AppTextStyles.labelBold.copyWith(
                color: isSecondary ? AppColors.coral : AppColors.warmWhite,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
