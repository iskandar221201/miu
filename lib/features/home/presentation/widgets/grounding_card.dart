import 'package:flutter/material.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/core/theme/miu_theme.dart';

/// Grounding Bridge card — tap untuk mulai flow.
class GroundingCard extends StatelessWidget {
  const GroundingCard({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [theme.surfaceAlt, theme.border],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: theme.border, width: 2.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.homeGroundingEyebrow,
              style: theme.caption.copyWith(
                color: theme.primaryDark,
                letterSpacing: 2,
                fontSize: 10,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.homeGroundingTitle,
              style: theme.displayMedium.copyWith(fontSize: 19),
            ),
            const SizedBox(height: 6),
            Text(
              context.l10n.homeGroundingSubtitle,
              style: theme.bodySmall.copyWith(fontSize: 12),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 11),
              decoration: BoxDecoration(
                color: theme.primary,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                context.l10n.homeGroundingCta,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  color: theme.surface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
