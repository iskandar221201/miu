import 'package:flutter/material.dart';
import 'app_theme_mode.dart';
import 'feminine_theme.dart';
import 'neutral_theme.dart';
import 'inherited_miu_theme.dart';

/// Unified interface untuk semua kebutuhan tema Miu.
///
/// Widget TIDAK boleh akses FeminineColors/NeutralColors langsung.
/// Selalu akses lewat `MiuTheme.of(context)`.
abstract class MiuTheme {
  // ── Colors ──────────────────────────────────────────────
  Color get background;
  Color get surface;
  Color get surfaceAlt;
  Color get border;
  Color get primary;
  Color get primaryLight;
  Color get primaryDark;
  Color get accent1;
  Color get accent2;
  Color get accent3;
  Color get textPrimary;
  Color get textSecondary;
  Color get textMuted;

  // ── Typography ──────────────────────────────────────────
  TextStyle get displayLarge;
  TextStyle get displayMedium;
  TextStyle get bodyLarge;
  TextStyle get bodySmall;
  TextStyle get labelBold;
  TextStyle get caption;

  // ── Assets ──────────────────────────────────────────────
  String get mascotAsset; // path ke Lottie/SVG mascot
  String get celebrationAsset; // path ke Lottie celebration
  String get loadingAsset; // path ke Lottie loading
  String get breathingAsset; // path ke Lottie breathing guide

  // ── Mascot emoji (fallback jika Lottie belum ready) ────
  String get mascotEmoji;

  // ── Factory ─────────────────────────────────────────────
  static MiuTheme of(BuildContext context) {
    return InheritedMiuTheme.of(context).theme;
  }

  static MiuTheme fromMode(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.feminine:
        return FeminineTheme();
      case AppThemeMode.neutral:
        return NeutralTheme();
    }
  }
}
