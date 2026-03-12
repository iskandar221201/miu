import 'package:flutter/material.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/constants/app_constants.dart';

/// Step indicator badge (e.g., "☁️ Step 1 · Feeling Layer").
class MiuStepBadge extends StatelessWidget {
  const MiuStepBadge({super.key, required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.peach,
        border: Border.all(color: AppColors.blush, width: 2),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w800,
              fontSize: 11,
              color: AppColors.warmRed,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}
