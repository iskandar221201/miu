// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Miu Journal';

  @override
  String get generalSave => 'Save';

  @override
  String get generalCancel => 'Cancel';

  @override
  String get generalDelete => 'Delete';

  @override
  String get generalBack => 'Back';

  @override
  String get generalDone => 'Done';

  @override
  String get generalLoading => 'Loading...';

  @override
  String get navHome => 'Home';

  @override
  String get navJournal => 'Journal';

  @override
  String get navInsight => 'Insight';

  @override
  String get navProfile => 'Profile';

  @override
  String homeGreeting(String name) {
    return 'Hey, $name 🤍';
  }

  @override
  String homeDate(String date) {
    return '$date';
  }

  @override
  String get homeGroundingEyebrow => '✨ clarity bridge';

  @override
  String get homeGroundingTitle =>
      'Feeling overwhelmed?\nLet\'s untangle it together.';

  @override
  String get homeGroundingSubtitle =>
      '3 simple steps to help soothe your mind 🌸';

  @override
  String get homeGroundingCta => 'Start untangling thoughts →';

  @override
  String get homeMoodWeekTitle => 'this week\'s mood';

  @override
  String get homeMoodSeeAll => 'see all';

  @override
  String get homeRecentTitle => 'recent entries';

  @override
  String get homeEmptyState =>
      'No entries yet today. That\'s okay — Miu is still here 🤍';

  @override
  String get step1Badge => '☁️ Step 1 · Recognizing Feelings';

  @override
  String get step1Title => 'What\'s on your mind?';

  @override
  String get step1Subtitle => 'Just pour it all out, no need to be tidy 🤍';

  @override
  String get step1MoodLabel => '🎨 if you could summarize it in one word?';

  @override
  String get step1InputPrompt => '✍️ free writing';

  @override
  String get step1InputPlaceholder =>
      'I feel... maybe because... and it makes me...';

  @override
  String get step1Cta => 'on to the facts → 🔍';

  @override
  String get step1EmptyFeelingError =>
      'Pour out a little bit of your feelings first 🤍';

  @override
  String get moodAnxious => 'anxious';

  @override
  String get moodSad => 'sad';

  @override
  String get moodAngry => 'angry';

  @override
  String get moodEmpty => 'empty';

  @override
  String get moodWorried => 'worried';

  @override
  String get moodTired => 'tired';

  @override
  String get moodCalm => 'calm';

  @override
  String get moodHappy => 'happy';

  @override
  String get step2Badge => '⚓ Step 2 · Seeing Reality';

  @override
  String get step2Title => 'Okay, now what are the facts?';

  @override
  String get step2Subtitle =>
      'Let\'s look at what actually happened, as it is 🔍';

  @override
  String get step2FeelingRecapLabel => '☁️ what you felt earlier:';

  @override
  String get step2InputPrompt => '📌 facts that occurred';

  @override
  String get step2InputPlaceholder => 'What actually happened was...';

  @override
  String get step2TagLabel => '🏷️ trigger category (pick max. 3)';

  @override
  String get step2Cta => 'See the contrast → ⚖️';

  @override
  String get step2MaxTagError => 'You can only select up to 3 tags.';

  @override
  String get step2EmptyFactError => 'Write down the facts first 🤍';

  @override
  String get tagWork => 'work';

  @override
  String get tagFamily => 'family';

  @override
  String get tagFriendship => 'friendship';

  @override
  String get tagHealth => 'health';

  @override
  String get tagFinancial => 'financial';

  @override
  String get tagOverthinking => 'overthinking';

  @override
  String get tagBurnout => 'burnout';

  @override
  String get tagRandom => 'random';

  @override
  String get step3Badge => '⚖️ Step 3 · Clearing the Fog';

  @override
  String get step3Title => 'Let\'s see both sides 🤍';

  @override
  String get step3Subtitle =>
      'There is nothing wrong with how you feel. Sometimes our minds exaggerate things—let\'s take a closer look together.';

  @override
  String get step3FeelingLabel => '☁️ what you felt';

  @override
  String get step3FactLabel => '📌 current reality';

  @override
  String get step3TruthLabel => '🔮 heart\'s honesty';

  @override
  String get step3TruthQuestion =>
      'Looking at the facts, is your anxious thought actually supported by reality?';

  @override
  String get step3TruthPrompt =>
      'after seeing the facts,\nwas that feeling based on real evidence?';

  @override
  String get truthOptionYes => 'Yes, there is a real problem to address';

  @override
  String get truthOptionNo => 'No, it\'s just my fear talking';

  @override
  String get truthOptionMaybe => 'Maybe, I don\'t have the full story yet';

  @override
  String get step3ReframePrompt => 'A KINDIER PERSPECTIVE';

  @override
  String get step3ReframeHint =>
      'Re-write that thought into something more supportive for yourself...';

  @override
  String get step3CtaPrimary => 'Take a breath & save your story 🤍';

  @override
  String get step3CtaSecondary => 'Create a soothing note for yourself ✍️';

  @override
  String get step3EmptyReframeError =>
      'Write a kind message for yourself first 🤍';

  @override
  String get poetryLine1 => 'The gray clouds will slowly drift away,';

  @override
  String get poetryLine2 => 'Just like how you feel today.';

  @override
  String get poetryLine3 => 'Breathe.';

  @override
  String get completionTitle => 'take a breath.\nyou did great today.';

  @override
  String get completionSubtitle => 'your story is safely stored.';

  @override
  String get completionStreak => 'a little note for you:';

  @override
  String get completionCta => 'back to home 🏠';

  @override
  String get journalTitle => 'your journal 📖';

  @override
  String get journalSubtitle => 'all your stories are safely stored here';

  @override
  String get journalSearchHint => 'search entries...';

  @override
  String get journalEmptyState =>
      'It\'s quiet here.\nLet\'s write your first story today 🌸';

  @override
  String get insightTitle => 'your insights 📊';

  @override
  String get insightSubtitle => 'based on data you\'ve entered yourself';

  @override
  String get insightStreakLabel => '🔥 streak';

  @override
  String insightStreakValue(int count) {
    return '$count days in a row';
  }

  @override
  String insightStreakRecord(int count) {
    return 'your best: $count days 🏆';
  }

  @override
  String get insightTriggerLabel => '📊 this month\'s emotional triggers';

  @override
  String get insightMoodLabel => '😌 most frequent mood this week';

  @override
  String get insightEmptyMood => 'No data this week 🤍';

  @override
  String get insightMoodMessage =>
      'Don\'t push yourself too hard,\nrest if you\'re tired.';

  @override
  String get insightEmptyData => 'Not enough data yet.';

  @override
  String insightTimes(int count) {
    return '$count times';
  }

  @override
  String get insightGraphMessage =>
      'Miu intentionally skipped the graphs.\nSo you can focus on feelings, not numbers. 🌸';

  @override
  String get profileTitle => 'profile';

  @override
  String profileMemberSince(String date, int count) {
    return 'member since $date · $count entries';
  }

  @override
  String get profileEditProfile => 'edit profile';

  @override
  String get profileEditProfileSub => 'name, photo, preferences';

  @override
  String get profilePrivacy => 'privacy & security';

  @override
  String get profilePrivacySub => 'PIN, backup, delete data';

  @override
  String get profileReminder => 'daily reminder';

  @override
  String get profileReminderSub => 'set journal notification';

  @override
  String get profileKindWords => 'manage kind words';

  @override
  String get profileKindWordsSub => 'edit your daily affirmations';

  @override
  String get profileTheme => 'theme & display';

  @override
  String get profileThemeSub => 'colors, font, icons';

  @override
  String get profileLanguage => 'language';

  @override
  String get profileLanguageSub => 'English / Indonesian';

  @override
  String get profileCallMe => 'Call me:';

  @override
  String get profileNameHint => 'Your nickname...';

  @override
  String get profileSaveName => 'Save';

  @override
  String get profileNameSaved => 'Name saved successfully! 🤍';

  @override
  String get profileSettingsSection => 'SETTINGS';

  @override
  String get languageScreenTitle => 'Language';

  @override
  String get languageOptionEn => 'English';

  @override
  String get languageOptionId => 'Indonesian';

  @override
  String get languageSystemDefault => 'Follow device language';

  @override
  String get kindWordsCategoryValidation => '✨ Validation & Calm';

  @override
  String get kindWordsCategoryGrounding => '⚓ Grounding (Reality)';

  @override
  String get kindWordsCategoryWarmth => '🐱 Warm Greetings';

  @override
  String get kindWordsDefaultBadge => 'default';

  @override
  String get kindWordsAddButton => '+ add your own';

  @override
  String get kindWordsAddTitle => 'Add New Word';

  @override
  String get kindWordsAddHint => 'Add your own affirmation...';

  @override
  String get kindWordsAddCta => 'save this ✨';

  @override
  String get kindWordsDeleteConfirm => 'Delete this kind word?';

  @override
  String get kindWordsEmptyCustom =>
      'No custom words yet. Miu will use defaults.';

  @override
  String get notifKindWordsTitle => 'Miu has something for you 🤍';

  @override
  String get loadingDefault => 'Miu is listening, hang on...';

  @override
  String get errorDefault => 'Oops, something went wrong. Please try again.';

  @override
  String get emptyDefault => 'Nothing here yet.';

  @override
  String get themeNameFeminine => 'Warm & Soft';

  @override
  String get themeNameNeutral => 'Clean & Calm';

  @override
  String get themeDescFeminine => 'Cozy, playful, full of warmth 🌸';

  @override
  String get themeDescNeutral => 'Minimal, focused, no fuss.';

  @override
  String get step1SubtitleFeminine =>
      'Just pour it all out, no need to be tidy 🤍';

  @override
  String get step1SubtitleNeutral =>
      'Write what\'s on your mind. No filter needed.';

  @override
  String get step3CtaPrimaryFeminine => 'Take a breath & save 🤍';

  @override
  String get step3CtaPrimaryNeutral => 'Save entry';

  @override
  String get completionSubtitleFeminine =>
      'You did something small but meaningful today 🤍';

  @override
  String get completionSubtitleNeutral => 'Session complete. Good work.';

  @override
  String get loadingDefaultFeminine => 'Miu is listening, hang on...';

  @override
  String get loadingDefaultNeutral => 'Saving...';

  @override
  String get homeEmptyStateFeminine =>
      'No entries today. That\'s okay — Miu is still here 🤍';

  @override
  String get homeEmptyStateNeutral => 'No entries today.';

  @override
  String get onboardingWelcomeSubtitle => 'A safe space for your busy mind 🤍';

  @override
  String get onboardingNextButton => 'Continue →';

  @override
  String get onboardingThemeTitle => 'Choose your style';

  @override
  String get onboardingThemeSubtitle =>
      'Pick the vibe that feels right for you. You can change it anytime.';

  @override
  String get onboardingNameTitle => 'What should we call you?';

  @override
  String get onboardingNameSubtitle => 'Just a nickname, keep it simple.';

  @override
  String get onboardingFinishButton => 'Let\'s go! ✨';

  @override
  String get kindWordsCustomTitle => 'Your Words';

  @override
  String get kindWordsManageTitle => 'Kind Words';

  @override
  String homeGreetingTitle(String name) {
    return 'hi, $name 🤍';
  }

  @override
  String get homeGreetingQuestion => 'how was your day?';

  @override
  String get kw_v_01 =>
      'It\'s okay if all you did today was survive. That\'s enough. 🤍';

  @override
  String get kw_v_02 =>
      'Your feelings are valid. Don\'t rush to feel \"okay\" again.';

  @override
  String get kw_v_03 =>
      'Miu is here to listen. You don\'t have to be perfect to share.';

  @override
  String get kw_v_04 => 'Take a deep breath. The world can wait for you.';

  @override
  String get kw_v_05 =>
      'If today feels heavy, remember — Miu will never judge you.';

  @override
  String get kw_g_01 =>
      'One small step today is still progress. So proud of you!';

  @override
  String get kw_g_02 =>
      'Whatever you\'re thinking, remember you are bigger than your thoughts.';

  @override
  String get kw_g_03 =>
      'Feel the ground beneath your feet right now... you are safe here.';

  @override
  String get kw_g_04 =>
      'Not everything you think is a fact. Let\'s untangle it slowly.';

  @override
  String get kw_g_05 => 'Try to say one softer word to yourself today.';

  @override
  String get kw_w_01 => 'Hiii! So happy to be with you again today. 🌸';

  @override
  String get kw_w_02 =>
      'Miu is always here whenever you need space to be yourself.';

  @override
  String get kw_w_03 =>
      'Don\'t forget to drink water. Your body needs care too. ✨';

  @override
  String get kw_w_04 => 'Taking a break won\'t leave you behind, promise.';

  @override
  String get kw_w_05 => 'You did great today, thank you for holding on. 🤍';

  @override
  String get featureComingSoon => 'This feature is coming soon! ✨';
}
