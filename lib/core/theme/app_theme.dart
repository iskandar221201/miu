import 'package:flutter/material.dart';
import 'package:miu/core/theme/app_theme_mode.dart';
import 'miu_theme.dart';

/// Builds a MaterialApp ThemeData from the active MiuTheme.
class AppTheme {
  AppTheme._();

  /// Buat ThemeData dinamis berdasarkan MiuTheme aktif.
  static ThemeData fromMiuTheme(MiuTheme theme) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Quicksand',
      scaffoldBackgroundColor: theme.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: theme.primary,
        surface: theme.background,
        onSurface: theme.textPrimary,
        primary: theme.primary,
        onPrimary: theme.surface,
        secondary: theme.primaryLight,
        onSecondary: theme.surface,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: 'Nunito',
          fontWeight: FontWeight.w800,
          fontSize: 18,
          color: theme.textPrimary,
        ),
        iconTheme: IconThemeData(color: theme.textSecondary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.primary,
          foregroundColor: theme.surface,
          elevation: 4,
          shadowColor: theme.primary.withValues(alpha: 0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 24),
          textStyle: const TextStyle(
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w800,
            fontSize: 15,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: theme.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: theme.surfaceAlt, width: 2.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: theme.surfaceAlt, width: 2.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: theme.primaryLight, width: 2.5),
        ),
        hintStyle: TextStyle(
          fontFamily: 'Quicksand',
          fontWeight: FontWeight.w500,
          fontSize: 14,
          color: theme.textMuted,
          fontStyle: FontStyle.italic,
        ),
        contentPadding: const EdgeInsets.all(18),
      ),
    );
  }

  /// Legacy — tetap tersedia untuk backward compat.
  static ThemeData get light =>
      fromMiuTheme(MiuTheme.fromMode(AppThemeMode.feminine));
}
