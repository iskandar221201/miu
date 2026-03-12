import 'package:miu/l10n/app_localizations.dart';

/// Tema visual yang tersedia di Miu.
/// Tidak pernah disebut sebagai gender — hanya "gaya" / "style".
enum AppThemeMode {
  feminine,
  neutral,
  // masculine, // reserved, post-MVP
}

extension AppThemeModeExt on AppThemeMode {
  String get id => name; // 'feminine' | 'neutral'

  /// Label yang ditampilkan di UI (bukan nama gender).
  String displayName(AppLocalizations l10n) {
    switch (this) {
      case AppThemeMode.feminine:
        return l10n.themeNameFeminine;
      case AppThemeMode.neutral:
        return l10n.themeNameNeutral;
    }
  }

  /// Deskripsi singkat untuk onboarding/picker.
  String description(AppLocalizations l10n) {
    switch (this) {
      case AppThemeMode.feminine:
        return l10n.themeDescFeminine;
      case AppThemeMode.neutral:
        return l10n.themeDescNeutral;
    }
  }
}
