import 'package:flutter/material.dart';
import 'package:miu/l10n/app_localizations.dart';

/// Ekstensi untuk mempermudah akses properti [BuildContext].
extension ContextExt on BuildContext {
  /// Ukuran layar tanpa rebuild berlebihan.
  Size get screenSize => MediaQuery.sizeOf(this);

  double get screenWidth => screenSize.width;
  double get screenHeight => screenSize.height;

  /// Mengambil viewInsets (misalnya untuk mendeteksi keyboard).
  EdgeInsets get viewInsets => MediaQuery.of(this).viewInsets;

  /// Theme shortcut.
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
}

/// Ekstensi untuk mempermudah akses file localization
extension LocalizationExt on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
