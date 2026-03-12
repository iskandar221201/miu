/// Spacing constants Miu.
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 28;
  static const double xxl = 40;
}

/// Border radius constants Miu.
class AppRadius {
  AppRadius._();

  static const double pill = 999;
  static const double card = 24;
  static const double chip = 16;
  static const double small = 12;
}

/// Hive box names & key constants.
class HiveBoxes {
  HiveBoxes._();

  static const String entries = 'entries';
  static const String kindWords = 'kind_words';
  static const String settings = 'settings';
}

/// Settings key constants.
class SettingsKeys {
  SettingsKeys._();

  static const String lastShownWordId = 'last_shown_word_id';
  static const String lastShownDate = 'last_shown_date';
  static const String kindWordsNotifOn = 'kind_words_notif_on';
  static const String kindWordsNotifHour = 'kind_words_notif_hour';
  static const String userName = 'user_name';
  static const String appTheme = 'app_theme';
  static const String userAvatar = 'user_avatar';
  static const String dailyReminderTime = 'daily_reminder_time';

  /// Key untuk preferensi tema aplikasi (legacy).
  static const String themeMode = 'theme_mode';

  /// Key untuk preferensi bahasa aplikasi (en/id).
  static const String appLocale = 'app_locale';

  /// Key untuk theme mode baru ('feminine' | 'neutral').
  static const String appThemeMode = 'app_theme_mode';

  /// Key untuk status onboarding (bool).
  static const String onboardingDone = 'onboarding_done';
}

/// Notification constants.
class NotifConstants {
  NotifConstants._();

  static const int kindWordsNotifId = 1001;
  static const String kindWordsChannelId = 'kind_words_channel';
  static const String kindWordsChannelName = 'Daily Kind Words';
  static const String kindWordsChannelDesc = 'Kata-kata harian dari Miu';
  static const int defaultNotifHour = 8;
}

/// Route path constants.
class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String grounding = '/grounding';
  static const String step1 = '/grounding/step1';
  static const String step2 = '/grounding/step2';
  static const String step3 = '/grounding/step3';
  static const String completion = '/grounding/done';
  static const String journal = '/journal';
  static const String journalDetail = '/journal/:id';
  static const String insight = '/insight';
  static const String profile = '/profile';
  static const String profileLanguage = '/profile/language';
  static const String profileTheme = '/profile/theme';
  static const String kindWordsManage = '/profile/kind-words';
  static const String onboarding = '/onboarding';
}
