import 'package:miu/core/theme/app_theme_mode.dart';
import 'package:miu/l10n/app_localizations.dart';

/// Helper extension untuk akses string bertema.
extension ThemedL10n on AppLocalizations {
  /// Ambil string yang sesuai tema aktif.
  String themed(String feminine, String neutral, AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.feminine:
        return feminine;
      case AppThemeMode.neutral:
        return neutral;
    }
  }
}
