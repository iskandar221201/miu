import 'package:flutter/material.dart';
import 'neutral_colors.dart';
import 'miu_theme.dart';

/// Implementasi MiuTheme untuk tema Neutral — clean, calm, minimal.
class NeutralTheme implements MiuTheme {
  // ── Colors ──────────────────────────────────────────────
  @override
  Color get background => NeutralColors.background;
  @override
  Color get surface => NeutralColors.surface;
  @override
  Color get surfaceAlt => NeutralColors.surfaceAlt;
  @override
  Color get border => NeutralColors.border;
  @override
  Color get primary => NeutralColors.primary;
  @override
  Color get primaryLight => NeutralColors.primaryLight;
  @override
  Color get primaryDark => NeutralColors.primaryDark;
  @override
  Color get accent1 => NeutralColors.accent1;
  @override
  Color get accent2 => NeutralColors.accent2;
  @override
  Color get accent3 => NeutralColors.accent3;
  @override
  Color get textPrimary => NeutralColors.textPrimary;
  @override
  Color get textSecondary => NeutralColors.textSecondary;
  @override
  Color get textMuted => NeutralColors.textMuted;

  // ── Typography ──────────────────────────────────────────
  @override
  TextStyle get displayLarge => TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w800,
    fontSize: 28,
    color: NeutralColors.textPrimary,
    height: 1.2,
  );

  @override
  TextStyle get displayMedium => TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w800,
    fontSize: 22,
    color: NeutralColors.textPrimary,
  );

  @override
  TextStyle get bodyLarge => TextStyle(
    fontFamily: 'Quicksand',
    fontWeight: FontWeight.w500,
    fontSize: 15,
    color: NeutralColors.textSecondary,
    height: 1.75,
  );

  @override
  TextStyle get bodySmall => TextStyle(
    fontFamily: 'Quicksand',
    fontWeight: FontWeight.w400,
    fontSize: 13,
    color: NeutralColors.textSecondary,
    height: 1.7,
  );

  @override
  TextStyle get labelBold => TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w800,
    fontSize: 12,
    color: NeutralColors.textSecondary,
  );

  @override
  TextStyle get caption => TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w700,
    fontSize: 10,
    color: NeutralColors.textMuted,
    letterSpacing: 0.8,
  );

  // ── Assets ──────────────────────────────────────────────
  @override
  String get mascotAsset => 'assets/animations/neutral/mascot.json';
  @override
  String get celebrationAsset => 'assets/animations/neutral/celebrate.json';
  @override
  String get loadingAsset => 'assets/animations/neutral/loading.json';
  @override
  String get breathingAsset => 'assets/animations/neutral/breathing.json';

  // ── Emoji fallback ─────────────────────────────────────
  @override
  String get mascotEmoji => '〇';
}
