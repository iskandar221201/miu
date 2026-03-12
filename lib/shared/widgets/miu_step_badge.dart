import 'package:flutter/material.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/constants/app_constants.dart';

/// Step indicator badge (e.g., "☁️ Step 1 · Feeling Layer").
class MiuStepBadge extends StatelessWidget {
  const MiuStepBadge({super.key, required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: theme.surfaceAlt,
        border: Border.all(color: theme.border, width: 2),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w800,
              fontSize: 11,
              color: theme.primaryDark,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}
