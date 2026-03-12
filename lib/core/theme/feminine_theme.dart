import 'package:flutter/material.dart';
import 'feminine_colors.dart';
import 'miu_theme.dart';

/// Implementasi MiuTheme untuk tema Feminine — warm, soft, playful.
class FeminineTheme implements MiuTheme {
  // ── Colors ──────────────────────────────────────────────
  @override
  Color get background => FeminineColors.background;
  @override
  Color get surface => FeminineColors.surface;
  @override
  Color get surfaceAlt => FeminineColors.surfaceAlt;
  @override
  Color get border => FeminineColors.border;
  @override
  Color get primary => FeminineColors.primary;
  @override
  Color get primaryLight => FeminineColors.primaryLight;
  @override
  Color get primaryDark => FeminineColors.primaryDark;
  @override
  Color get accent1 => FeminineColors.accent1;
  @override
  Color get accent2 => FeminineColors.accent2;
  @override
  Color get accent3 => FeminineColors.accent3;
  @override
  Color get textPrimary => FeminineColors.textPrimary;
  @override
  Color get textSecondary => FeminineColors.textSecondary;
  @override
  Color get textMuted => FeminineColors.textMuted;

  // ── Typography ──────────────────────────────────────────
  @override
  TextStyle get displayLarge => TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w800,
    fontSize: 28,
    color: FeminineColors.textPrimary,
    height: 1.2,
  );

  @override
  TextStyle get displayMedium => TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w800,
    fontSize: 22,
    color: FeminineColors.textPrimary,
  );

  @override
  TextStyle get bodyLarge => TextStyle(
    fontFamily: 'Quicksand',
    fontWeight: FontWeight.w500,
    fontSize: 15,
    color: FeminineColors.textSecondary,
    height: 1.75,
  );

  @override
  TextStyle get bodySmall => TextStyle(
    fontFamily: 'Quicksand',
    fontWeight: FontWeight.w400,
    fontSize: 13,
    color: FeminineColors.textSecondary,
    height: 1.7,
  );

  @override
  TextStyle get labelBold => TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w800,
    fontSize: 12,
    color: FeminineColors.textSecondary,
  );

  @override
  TextStyle get caption => TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w700,
    fontSize: 10,
    color: FeminineColors.textMuted,
    letterSpacing: 0.8,
  );

  // ── Assets ──────────────────────────────────────────────
  @override
  String get mascotAsset => 'assets/animations/feminine/mascot.json';
  @override
  String get celebrationAsset => 'assets/animations/feminine/celebrate.json';
  @override
  String get loadingAsset => 'assets/animations/feminine/loading.json';
  @override
  String get breathingAsset => 'assets/animations/feminine/breathing.json';

  // ── Emoji fallback ─────────────────────────────────────
  @override
  String get mascotEmoji => '🐱';
}
