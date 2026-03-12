import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Miu Journal'**
  String get appName;

  /// No description provided for @generalSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get generalSave;

  /// No description provided for @generalCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get generalCancel;

  /// No description provided for @generalDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get generalDelete;

  /// No description provided for @generalBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get generalBack;

  /// No description provided for @generalDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get generalDone;

  /// No description provided for @generalLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get generalLoading;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navJournal.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get navJournal;

  /// No description provided for @navInsight.
  ///
  /// In en, this message translates to:
  /// **'Insight'**
  String get navInsight;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// Greeting on home screen with user name
  ///
  /// In en, this message translates to:
  /// **'Hey, {name} 🤍'**
  String homeGreeting(String name);

  /// Current date display on home screen
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String homeDate(String date);

  /// No description provided for @homeGroundingEyebrow.
  ///
  /// In en, this message translates to:
  /// **'✨ clarity bridge'**
  String get homeGroundingEyebrow;

  /// No description provided for @homeGroundingTitle.
  ///
  /// In en, this message translates to:
  /// **'Feeling overwhelmed?\nLet\'s untangle it together.'**
  String get homeGroundingTitle;

  /// No description provided for @homeGroundingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'3 simple steps to help soothe your mind 🌸'**
  String get homeGroundingSubtitle;

  /// No description provided for @homeGroundingCta.
  ///
  /// In en, this message translates to:
  /// **'Start untangling thoughts →'**
  String get homeGroundingCta;

  /// No description provided for @homeMoodWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'this week\'s mood'**
  String get homeMoodWeekTitle;

  /// No description provided for @homeMoodSeeAll.
  ///
  /// In en, this message translates to:
  /// **'see all'**
  String get homeMoodSeeAll;

  /// No description provided for @homeRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'recent entries'**
  String get homeRecentTitle;

  /// No description provided for @homeEmptyState.
  ///
  /// In en, this message translates to:
  /// **'No entries yet today. That\'s okay — Miu is still here 🤍'**
  String get homeEmptyState;

  /// No description provided for @step1Badge.
  ///
  /// In en, this message translates to:
  /// **'☁️ Step 1 · Recognizing Feelings'**
  String get step1Badge;

  /// No description provided for @step1Title.
  ///
  /// In en, this message translates to:
  /// **'What\'s on your mind?'**
  String get step1Title;

  /// No description provided for @step1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Just pour it all out, no need to be tidy 🤍'**
  String get step1Subtitle;

  /// No description provided for @step1MoodLabel.
  ///
  /// In en, this message translates to:
  /// **'🎨 if you could summarize it in one word?'**
  String get step1MoodLabel;

  /// No description provided for @step1InputPrompt.
  ///
  /// In en, this message translates to:
  /// **'✍️ free writing'**
  String get step1InputPrompt;

  /// No description provided for @step1InputPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'I feel... maybe because... and it makes me...'**
  String get step1InputPlaceholder;

  /// No description provided for @step1Cta.
  ///
  /// In en, this message translates to:
  /// **'on to the facts → 🔍'**
  String get step1Cta;

  /// No description provided for @step1EmptyFeelingError.
  ///
  /// In en, this message translates to:
  /// **'Pour out a little bit of your feelings first 🤍'**
  String get step1EmptyFeelingError;

  /// No description provided for @moodAnxious.
  ///
  /// In en, this message translates to:
  /// **'anxious'**
  String get moodAnxious;

  /// No description provided for @moodSad.
  ///
  /// In en, this message translates to:
  /// **'sad'**
  String get moodSad;

  /// No description provided for @moodAngry.
  ///
  /// In en, this message translates to:
  /// **'angry'**
  String get moodAngry;

  /// No description provided for @moodEmpty.
  ///
  /// In en, this message translates to:
  /// **'empty'**
  String get moodEmpty;

  /// No description provided for @moodWorried.
  ///
  /// In en, this message translates to:
  /// **'worried'**
  String get moodWorried;

  /// No description provided for @moodTired.
  ///
  /// In en, this message translates to:
  /// **'tired'**
  String get moodTired;

  /// No description provided for @moodCalm.
  ///
  /// In en, this message translates to:
  /// **'calm'**
  String get moodCalm;

  /// No description provided for @moodHappy.
  ///
  /// In en, this message translates to:
  /// **'happy'**
  String get moodHappy;

  /// No description provided for @step2Badge.
  ///
  /// In en, this message translates to:
  /// **'⚓ Step 2 · Seeing Reality'**
  String get step2Badge;

  /// No description provided for @step2Title.
  ///
  /// In en, this message translates to:
  /// **'Okay, now what are the facts?'**
  String get step2Title;

  /// No description provided for @step2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s look at what actually happened, as it is 🔍'**
  String get step2Subtitle;

  /// No description provided for @step2FeelingRecapLabel.
  ///
  /// In en, this message translates to:
  /// **'☁️ what you felt earlier:'**
  String get step2FeelingRecapLabel;

  /// No description provided for @step2InputPrompt.
  ///
  /// In en, this message translates to:
  /// **'📌 facts that occurred'**
  String get step2InputPrompt;

  /// No description provided for @step2InputPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'What actually happened was...'**
  String get step2InputPlaceholder;

  /// No description provided for @step2TagLabel.
  ///
  /// In en, this message translates to:
  /// **'🏷️ trigger category (pick max. 3)'**
  String get step2TagLabel;

  /// No description provided for @step2Cta.
  ///
  /// In en, this message translates to:
  /// **'See the contrast → ⚖️'**
  String get step2Cta;

  /// No description provided for @step2MaxTagError.
  ///
  /// In en, this message translates to:
  /// **'You can only select up to 3 tags.'**
  String get step2MaxTagError;

  /// No description provided for @step2EmptyFactError.
  ///
  /// In en, this message translates to:
  /// **'Write down the facts first 🤍'**
  String get step2EmptyFactError;

  /// No description provided for @tagWork.
  ///
  /// In en, this message translates to:
  /// **'work'**
  String get tagWork;

  /// No description provided for @tagFamily.
  ///
  /// In en, this message translates to:
  /// **'family'**
  String get tagFamily;

  /// No description provided for @tagFriendship.
  ///
  /// In en, this message translates to:
  /// **'friendship'**
  String get tagFriendship;

  /// No description provided for @tagHealth.
  ///
  /// In en, this message translates to:
  /// **'health'**
  String get tagHealth;

  /// No description provided for @tagFinancial.
  ///
  /// In en, this message translates to:
  /// **'financial'**
  String get tagFinancial;

  /// No description provided for @tagOverthinking.
  ///
  /// In en, this message translates to:
  /// **'overthinking'**
  String get tagOverthinking;

  /// No description provided for @tagBurnout.
  ///
  /// In en, this message translates to:
  /// **'burnout'**
  String get tagBurnout;

  /// No description provided for @tagRandom.
  ///
  /// In en, this message translates to:
  /// **'random'**
  String get tagRandom;

  /// No description provided for @step3Badge.
  ///
  /// In en, this message translates to:
  /// **'⚖️ Step 3 · Clearing the Fog'**
  String get step3Badge;

  /// No description provided for @step3Title.
  ///
  /// In en, this message translates to:
  /// **'Let\'s see both sides 🤍'**
  String get step3Title;

  /// No description provided for @step3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'There is nothing wrong with how you feel. Sometimes our minds exaggerate things—let\'s take a closer look together.'**
  String get step3Subtitle;

  /// No description provided for @step3FeelingLabel.
  ///
  /// In en, this message translates to:
  /// **'☁️ what you felt'**
  String get step3FeelingLabel;

  /// No description provided for @step3FactLabel.
  ///
  /// In en, this message translates to:
  /// **'📌 current reality'**
  String get step3FactLabel;

  /// No description provided for @step3TruthLabel.
  ///
  /// In en, this message translates to:
  /// **'🔮 heart\'s honesty'**
  String get step3TruthLabel;

  /// No description provided for @step3TruthQuestion.
  ///
  /// In en, this message translates to:
  /// **'Looking at the facts, is your anxious thought actually supported by reality?'**
  String get step3TruthQuestion;

  /// No description provided for @step3TruthPrompt.
  ///
  /// In en, this message translates to:
  /// **'after seeing the facts,\nwas that feeling based on real evidence?'**
  String get step3TruthPrompt;

  /// No description provided for @truthOptionYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, there is a real problem to address'**
  String get truthOptionYes;

  /// No description provided for @truthOptionNo.
  ///
  /// In en, this message translates to:
  /// **'No, it\'s just my fear talking'**
  String get truthOptionNo;

  /// No description provided for @truthOptionMaybe.
  ///
  /// In en, this message translates to:
  /// **'Maybe, I don\'t have the full story yet'**
  String get truthOptionMaybe;

  /// No description provided for @step3ReframePrompt.
  ///
  /// In en, this message translates to:
  /// **'A KINDIER PERSPECTIVE'**
  String get step3ReframePrompt;

  /// No description provided for @step3ReframeHint.
  ///
  /// In en, this message translates to:
  /// **'Re-write that thought into something more supportive for yourself...'**
  String get step3ReframeHint;

  /// No description provided for @step3CtaPrimary.
  ///
  /// In en, this message translates to:
  /// **'Take a breath & save your story 🤍'**
  String get step3CtaPrimary;

  /// No description provided for @step3CtaSecondary.
  ///
  /// In en, this message translates to:
  /// **'Create a soothing note for yourself ✍️'**
  String get step3CtaSecondary;

  /// No description provided for @step3EmptyReframeError.
  ///
  /// In en, this message translates to:
  /// **'Write a kind message for yourself first 🤍'**
  String get step3EmptyReframeError;

  /// No description provided for @poetryLine1.
  ///
  /// In en, this message translates to:
  /// **'The gray clouds will slowly drift away,'**
  String get poetryLine1;

  /// No description provided for @poetryLine2.
  ///
  /// In en, this message translates to:
  /// **'Just like how you feel today.'**
  String get poetryLine2;

  /// No description provided for @poetryLine3.
  ///
  /// In en, this message translates to:
  /// **'Breathe.'**
  String get poetryLine3;

  /// No description provided for @completionTitle.
  ///
  /// In en, this message translates to:
  /// **'take a breath.\nyou did great today.'**
  String get completionTitle;

  /// No description provided for @completionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'your story is safely stored.'**
  String get completionSubtitle;

  /// No description provided for @completionStreak.
  ///
  /// In en, this message translates to:
  /// **'a little note for you:'**
  String get completionStreak;

  /// No description provided for @completionCta.
  ///
  /// In en, this message translates to:
  /// **'back to home 🏠'**
  String get completionCta;

  /// No description provided for @journalTitle.
  ///
  /// In en, this message translates to:
  /// **'your journal 📖'**
  String get journalTitle;

  /// No description provided for @journalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'all your stories are safely stored here'**
  String get journalSubtitle;

  /// No description provided for @journalSearchHint.
  ///
  /// In en, this message translates to:
  /// **'search entries...'**
  String get journalSearchHint;

  /// No description provided for @journalEmptyState.
  ///
  /// In en, this message translates to:
  /// **'No entries yet.\nStart your first Grounding Bridge session 🌸'**
  String get journalEmptyState;

  /// No description provided for @insightTitle.
  ///
  /// In en, this message translates to:
  /// **'your insights 📊'**
  String get insightTitle;

  /// No description provided for @insightSubtitle.
  ///
  /// In en, this message translates to:
  /// **'based on data you\'ve entered yourself'**
  String get insightSubtitle;

  /// No description provided for @insightStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'🔥 streak'**
  String get insightStreakLabel;

  /// No description provided for @insightStreakValue.
  ///
  /// In en, this message translates to:
  /// **'{count} days in a row'**
  String insightStreakValue(int count);

  /// No description provided for @insightStreakRecord.
  ///
  /// In en, this message translates to:
  /// **'your best: {count} days 🏆'**
  String insightStreakRecord(int count);

  /// No description provided for @insightTriggerLabel.
  ///
  /// In en, this message translates to:
  /// **'📊 this month\'s emotional triggers'**
  String get insightTriggerLabel;

  /// No description provided for @insightMoodLabel.
  ///
  /// In en, this message translates to:
  /// **'😌 most frequent mood this week'**
  String get insightMoodLabel;

  /// No description provided for @insightEmptyMood.
  ///
  /// In en, this message translates to:
  /// **'No data this week 🤍'**
  String get insightEmptyMood;

  /// No description provided for @insightMoodMessage.
  ///
  /// In en, this message translates to:
  /// **'Don\'t push yourself too hard,\nrest if you\'re tired.'**
  String get insightMoodMessage;

  /// No description provided for @insightEmptyData.
  ///
  /// In en, this message translates to:
  /// **'Not enough data yet.'**
  String get insightEmptyData;

  /// No description provided for @insightTimes.
  ///
  /// In en, this message translates to:
  /// **'{count} times'**
  String insightTimes(int count);

  /// No description provided for @insightGraphMessage.
  ///
  /// In en, this message translates to:
  /// **'Miu intentionally skipped the graphs.\nSo you can focus on feelings, not numbers. 🌸'**
  String get insightGraphMessage;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'profile'**
  String get profileTitle;

  /// No description provided for @profileMemberSince.
  ///
  /// In en, this message translates to:
  /// **'member since {date} · {count} entries'**
  String profileMemberSince(String date, int count);

  /// No description provided for @profileEditProfile.
  ///
  /// In en, this message translates to:
  /// **'edit profile'**
  String get profileEditProfile;

  /// No description provided for @profileEditProfileSub.
  ///
  /// In en, this message translates to:
  /// **'name, photo, preferences'**
  String get profileEditProfileSub;

  /// No description provided for @profilePrivacy.
  ///
  /// In en, this message translates to:
  /// **'privacy & security'**
  String get profilePrivacy;

  /// No description provided for @profilePrivacySub.
  ///
  /// In en, this message translates to:
  /// **'PIN, backup, delete data'**
  String get profilePrivacySub;

  /// No description provided for @profileReminder.
  ///
  /// In en, this message translates to:
  /// **'daily reminder'**
  String get profileReminder;

  /// No description provided for @profileReminderSub.
  ///
  /// In en, this message translates to:
  /// **'set journal notification'**
  String get profileReminderSub;

  /// No description provided for @profileKindWords.
  ///
  /// In en, this message translates to:
  /// **'manage kind words'**
  String get profileKindWords;

  /// No description provided for @profileKindWordsSub.
  ///
  /// In en, this message translates to:
  /// **'edit your daily affirmations'**
  String get profileKindWordsSub;

  /// No description provided for @profileTheme.
  ///
  /// In en, this message translates to:
  /// **'theme & display'**
  String get profileTheme;

  /// No description provided for @profileThemeSub.
  ///
  /// In en, this message translates to:
  /// **'colors, font, icons'**
  String get profileThemeSub;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'language'**
  String get profileLanguage;

  /// No description provided for @profileLanguageSub.
  ///
  /// In en, this message translates to:
  /// **'English / Indonesian'**
  String get profileLanguageSub;

  /// No description provided for @profileCallMe.
  ///
  /// In en, this message translates to:
  /// **'Call me:'**
  String get profileCallMe;

  /// No description provided for @profileNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your nickname...'**
  String get profileNameHint;

  /// No description provided for @profileSaveName.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profileSaveName;

  /// No description provided for @profileNameSaved.
  ///
  /// In en, this message translates to:
  /// **'Name saved successfully! 🤍'**
  String get profileNameSaved;

  /// No description provided for @profileSettingsSection.
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get profileSettingsSection;

  /// No description provided for @languageScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageScreenTitle;

  /// No description provided for @languageOptionEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageOptionEn;

  /// No description provided for @languageOptionId.
  ///
  /// In en, this message translates to:
  /// **'Indonesian'**
  String get languageOptionId;

  /// No description provided for @languageSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'Follow device language'**
  String get languageSystemDefault;

  /// No description provided for @kindWordsCategoryValidation.
  ///
  /// In en, this message translates to:
  /// **'✨ Validation & Calm'**
  String get kindWordsCategoryValidation;

  /// No description provided for @kindWordsCategoryGrounding.
  ///
  /// In en, this message translates to:
  /// **'⚓ Grounding (Reality)'**
  String get kindWordsCategoryGrounding;

  /// No description provided for @kindWordsCategoryWarmth.
  ///
  /// In en, this message translates to:
  /// **'🐱 Warm Greetings'**
  String get kindWordsCategoryWarmth;

  /// No description provided for @kindWordsDefaultBadge.
  ///
  /// In en, this message translates to:
  /// **'default'**
  String get kindWordsDefaultBadge;

  /// No description provided for @kindWordsAddButton.
  ///
  /// In en, this message translates to:
  /// **'+ add your own'**
  String get kindWordsAddButton;

  /// No description provided for @kindWordsAddTitle.
  ///
  /// In en, this message translates to:
  /// **'New Kind Word'**
  String get kindWordsAddTitle;

  /// No description provided for @kindWordsAddHint.
  ///
  /// In en, this message translates to:
  /// **'Write something kind for yourself...'**
  String get kindWordsAddHint;

  /// No description provided for @kindWordsAddCta.
  ///
  /// In en, this message translates to:
  /// **'save this ✨'**
  String get kindWordsAddCta;

  /// No description provided for @kindWordsDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this kind word?'**
  String get kindWordsDeleteConfirm;

  /// No description provided for @kindWordsEmptyCustom.
  ///
  /// In en, this message translates to:
  /// **'No custom kind words yet.\nTap + to add your first one 🌸'**
  String get kindWordsEmptyCustom;

  /// No description provided for @notifKindWordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Miu has something for you 🤍'**
  String get notifKindWordsTitle;

  /// No description provided for @loadingDefault.
  ///
  /// In en, this message translates to:
  /// **'Miu is listening, hang on...'**
  String get loadingDefault;

  /// No description provided for @errorDefault.
  ///
  /// In en, this message translates to:
  /// **'Oops, something went wrong. Please try again.'**
  String get errorDefault;

  /// No description provided for @emptyDefault.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet.'**
  String get emptyDefault;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
