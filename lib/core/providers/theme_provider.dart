import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/core/theme/app_theme_mode.dart';
import 'package:miu/core/theme/miu_theme.dart';

/// Notifier untuk tema aktif. Persists ke Hive 'settings' box.
final appThemeModeNotifierProvider =
    NotifierProvider<AppThemeModeNotifier, AppThemeMode>(
      () => AppThemeModeNotifier(),
    );

class AppThemeModeNotifier extends Notifier<AppThemeMode> {
  @override
  AppThemeMode build() {
    final stored =
        Hive.box(HiveBoxes.settings).get(SettingsKeys.appThemeMode) as String?;
    if (stored == null) return AppThemeMode.feminine; // default
    return AppThemeMode.values.firstWhere(
      (e) => e.id == stored,
      orElse: () => AppThemeMode.feminine,
    );
  }

  Future<void> setTheme(AppThemeMode mode) async {
    await Hive.box(HiveBoxes.settings).put(SettingsKeys.appThemeMode, mode.id);
    state = mode;
  }
}

/// Derived provider — MiuTheme object siap pakai.
final miuThemeProvider = Provider<MiuTheme>((ref) {
  final mode = ref.watch(appThemeModeNotifierProvider);
  return MiuTheme.fromMode(mode);
});
