import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:miu/core/constants/app_constants.dart';

final appLocaleNotifierProvider = NotifierProvider<AppLocaleNotifier, Locale?>(
  () {
    return AppLocaleNotifier();
  },
);

class AppLocaleNotifier extends Notifier<Locale?> {
  @override
  Locale? build() {
    // Baca dari Hive settings saat startup
    final stored =
        Hive.box(HiveBoxes.settings).get(SettingsKeys.appLocale) as String?;
    if (stored == null) return null; // null = ikut device
    return Locale(stored);
  }

  /// Set bahasa secara manual (dari profil)
  Future<void> setLocale(Locale? locale) async {
    final box = Hive.box(HiveBoxes.settings);
    if (locale == null) {
      await box.delete(
        SettingsKeys.appLocale,
      ); // hapus override → kembali ke device
    } else {
      await box.put(SettingsKeys.appLocale, locale.languageCode);
    }
    state = locale;
  }

  /// Reset ke device language
  Future<void> resetToSystem() => setLocale(null);
}
