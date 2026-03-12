import 'package:flutter/material.dart';
import 'package:miu/core/theme/miu_theme.dart';

/// Back button widget — "← kembali".
class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 14,
              color: theme.textMuted,
            ),
            const SizedBox(width: 6),
            Text(
              'kembali',
              style: TextStyle(
                fontFamily: 'Nunito',
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: theme.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
