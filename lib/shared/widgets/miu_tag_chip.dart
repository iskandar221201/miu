import 'package:flutter/material.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/constants/app_constants.dart';

/// Toggle tag pill component.
class MiuTagChip extends StatelessWidget {
  const MiuTagChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.coral : AppColors.peach,
          border: Border.all(
            color: isSelected ? AppColors.warmRed : AppColors.blush,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w700,
            fontSize: 12,
            color: isSelected ? AppColors.warmWhite : AppColors.warmRed,
          ),
        ),
      ),
    );
  }
}
