# 🌍 Miu Journal — Localization Instructions
## i18n Feature: English + Indonesian

> **Version:** 1.0  
> **Stack:** `flutter_localizations` (Flutter SDK built-in) + ARB files  
> **Last Updated:** 2026-03-12  
>
> File ini adalah instruksi **terpisah** khusus untuk implementasi localization.  
> Baca bersama dengan:
> - `miu_project_instructions.md` — arsitektur utama
> - `miu_agent_guidelines.md` — aturan anti-hallusinasi
> - `miu_agent_workflow.md` — workflow tambah fitur

---

## 1. Overview & Keputusan Teknis

### Mengapa `flutter_localizations` + ARB?
- **Built-in Flutter SDK** — zero external dependency, tidak perlu package tambahan
- **Paling stabil** — didukung langsung oleh Flutter team, tidak akan abandoned
- **Code generation** — string diakses lewat generated class `AppLocalizations`, type-safe
- **Standard industri** — mudah dipahami developer baru yang join project

### Bahasa yang Didukung (MVP)
| Kode | Bahasa | Status | File ARB |
|---|---|---|---|
| `en` | English | ✅ MVP — **fallback default** | `app_en.arb` |
| `id` | Indonesian | ✅ MVP | `app_id.arb` |
| *lainnya* | *menyusul* | 🔜 post-MVP | *belum dibuat* |

### Logika Deteksi Bahasa
```
App dibuka pertama kali
    ↓
Baca device locale (sistem HP)
    ↓
Apakah locale didukung? (en / id)
    ├── Ya → gunakan locale tersebut
    └── Tidak → fallback ke English (en)
         ↓
User bisa override di Profil → Bahasa
    ↓
Pilihan disimpan di Hive box 'settings' dengan key kAppLocale
    ↓
Override berlaku sampai user reset / ganti lagi
```

---

## 2. Perubahan pubspec.yaml

### 2.1 Dependencies — TIDAK ada package baru

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:      # ← tambahkan ini
    sdk: flutter
  intl: ^0.19.0               # sudah ada, pastikan versi ini

# ... package lain tidak berubah
```

### 2.2 Flutter config — tambahkan `generate: true`

```yaml
flutter:
  generate: true              # ← WAJIB untuk code generation ARB
  uses-material-design: true

  assets:
    - assets/animations/
    - assets/icons/

  fonts:
    # ... tidak berubah
```

> ⚠️ `generate: true` ini yang memicu Flutter untuk auto-generate
> `lib/l10n/app_localizations.dart` dari file ARB. Tanpa ini, build akan gagal.

---

## 3. File Baru yang Harus Dibuat

### 3.1 Struktur folder l10n

```
lib/
└── l10n/
    ├── app_en.arb          # Source of truth — English (lengkap, semua key ada di sini)
    └── app_id.arb          # Indonesian translation

l10n.yaml                   # Config file di root project (sejajar pubspec.yaml)
```

> **Catatan:** Folder `lib/l10n/generated/` akan otomatis dibuat oleh Flutter saat build.
> Jangan commit folder generated ini ke git — tambahkan ke `.gitignore`.

### 3.2 `l10n.yaml` — di root project

```yaml
arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
output-class: AppLocalizations
nullable-getter: false
```

---

## 4. Format ARB File

### 4.1 Aturan penamaan key

```
Format   : camelCase, deskriptif, diawali nama screen/konteks
Contoh   : homeGreeting, step1FeelingPrompt, profileLanguageLabel
Dilarang : key terlalu pendek (title, text, msg)
Dilarang : key dengan nama screen saja tanpa konteks (home, step1)
```

### 4.2 `app_en.arb` — English (template, harus lengkap)

```json
{
  "@@locale": "en",

  "@@last_modified": "2026-03-12",

  "appName": "Miu Journal",

  "generalSave": "Save",
  "generalCancel": "Cancel",
  "generalDelete": "Delete",
  "generalBack": "Back",
  "generalDone": "Done",
  "generalLoading": "Loading...",

  "navHome": "Home",
  "navJournal": "Journal",
  "navInsight": "Insight",
  "navProfile": "Profile",

  "homeGreeting": "Hey, {name} 🤍",
  "@homeGreeting": {
    "description": "Greeting on home screen with user name",
    "placeholders": {
      "name": { "type": "String", "example": "Ara" }
    }
  },

  "homeDate": "{date}",
  "@homeDate": {
    "description": "Current date display on home screen",
    "placeholders": {
      "date": { "type": "String" }
    }
  },

  "homeGroundingEyebrow": "✨ grounding bridge",
  "homeGroundingTitle": "Mind feeling full?\nLet's untangle it slowly.",
  "homeGroundingSubtitle": "3 simple steps to separate feelings from facts 🌸",
  "homeGroundingCta": "Start now →",

  "homeMoodWeekTitle": "this week's mood",
  "homeMoodSeeAll": "see all",
  "homeRecentTitle": "recent entries",

  "homeEmptyState": "No entries yet today. That's okay — Miu is still here 🤍",

  "step1Badge": "☁️ Step 1 · Feeling Layer",
  "step1Title": "What are you feeling?",
  "step1Subtitle": "Just pour it out — no need to be neat 🤍",
  "step1MoodLabel": "🎨 pick your mood right now",
  "step1InputPrompt": "✍️ free write",
  "step1InputPlaceholder": "I feel... maybe because... and it makes me...",
  "step1Cta": "on to the facts → 🔍",

  "moodAnxious": "anxious",
  "moodSad": "sad",
  "moodAngry": "angry",
  "moodEmpty": "empty",
  "moodWorried": "worried",
  "moodTired": "tired",
  "moodCalm": "calm",
  "moodHappy": "happy",

  "step2Badge": "⚓ Step 2 · Fact Bridge",
  "step2Title": "Okay, what actually happened?",
  "step2Subtitle": "The no-garnish version please 🔍",
  "step2FeelingRecapLabel": "☁️ what you felt earlier",
  "step2InputPrompt": "📌 objective facts",
  "step2InputPlaceholder": "What actually happened was...",
  "step2TagLabel": "🏷️ trigger category (max 3)",
  "step2Cta": "see the contrast → ⚖️",

  "tagWork": "🏢 Work",
  "tagPartner": "💕 Partner",
  "tagFamily": "👨‍👩‍👧 Family",
  "tagHealth": "🌿 Health",
  "tagSelf": "🧠 Self",
  "tagOther": "✨ Other",

  "step3Badge": "⚖️ Step 3 · Clarity Synthesis",
  "step3Title": "Let's see both sides 🤍",
  "step3Subtitle": "Nothing is wrong here",
  "step3FeelingLabel": "☁️ what you felt",
  "step3FactLabel": "📌 what actually happened",
  "step3TruthLabel": "🔮 truth check",
  "step3TruthQuestion": "Looking at this, does your feeling match the facts you wrote?",
  "step3TruthYes": "yes, totally",
  "step3TruthPartly": "partly",
  "step3TruthNo": "not really",
  "step3ReframeLabel": "✨ a kinder thought",
  "step3ReframePlaceholder": "A fairer version of this thought for yourself is...",
  "step3CtaPrimary": "take a breath & save 🤍",
  "step3CtaSecondary": "add micro-poetry first ✍️",

  "completionTitle": "You've finished sharing,\n{name}!",
  "@completionTitle": {
    "description": "Completion screen title with user name",
    "placeholders": {
      "name": { "type": "String", "example": "Ara" }
    }
  },
  "completionSubtitle": "You did something small but meaningful for yourself today 🤍",
  "completionStreak": "🔥 {count} days in a row!",
  "@completionStreak": {
    "description": "Streak count on completion screen",
    "placeholders": {
      "count": { "type": "int", "example": "3" }
    }
  },
  "completionCta": "back to home 🏠",

  "journalTitle": "your journal 📖",
  "journalSubtitle": "all your stories are safely stored here",
  "journalSearchHint": "search entries...",
  "journalEmptyState": "No entries yet.\nStart your first Grounding Bridge session 🌸",

  "insightTitle": "your insights 📊",
  "insightSubtitle": "based on data you've entered yourself",
  "insightStreakLabel": "🔥 streak",
  "insightStreakValue": "{count} days in a row",
  "@insightStreakValue": {
    "placeholders": {
      "count": { "type": "int" }
    }
  },
  "insightStreakRecord": "your best: {count} days 🏆",
  "@insightStreakRecord": {
    "placeholders": {
      "count": { "type": "int" }
    }
  },
  "insightTriggerLabel": "📊 this month's emotional triggers",
  "insightMoodLabel": "😌 most frequent mood this week",

  "profileTitle": "profile",
  "profileMemberSince": "member since {date} · {count} entries",
  "@profileMemberSince": {
    "placeholders": {
      "date": { "type": "String" },
      "count": { "type": "int" }
    }
  },
  "profileEditProfile": "edit profile",
  "profileEditProfileSub": "name, photo, preferences",
  "profilePrivacy": "privacy & security",
  "profilePrivacySub": "PIN, backup, delete data",
  "profileReminder": "daily reminder",
  "profileReminderSub": "set journal notification",
  "profileKindWords": "manage kind words",
  "profileKindWordsSub": "edit your daily affirmations",
  "profileTheme": "theme & display",
  "profileThemeSub": "colors, font, icons",
  "profileLanguage": "language",
  "profileLanguageSub": "English / Indonesian",

  "languageScreenTitle": "Language",
  "languageOptionEn": "English",
  "languageOptionId": "Indonesian",
  "languageSystemDefault": "Follow device language",

  "kindWordsCategoryValidation": "✨ Validation & Calm",
  "kindWordsCategoryGrounding": "⚓ Grounding (Reality)",
  "kindWordsCategoryWarmth": "🐱 Warm Greetings",
  "kindWordsDefaultBadge": "default",
  "kindWordsAddButton": "+ add your own",
  "kindWordsAddTitle": "New Kind Word",
  "kindWordsAddHint": "Write something kind for yourself...",
  "kindWordsAddCta": "save this ✨",
  "kindWordsDeleteConfirm": "Delete this kind word?",
  "kindWordsEmptyCustom": "No custom kind words yet.\nTap + to add your first one 🌸",

  "notifKindWordsTitle": "Miu has something for you 🤍",

  "loadingDefault": "Miu is listening, hang on...",
  "errorDefault": "Oops, something went wrong. Please try again.",
  "emptyDefault": "Nothing here yet."
}
```

### 4.3 `app_id.arb` — Indonesian

```json
{
  "@@locale": "id",

  "@@last_modified": "2026-03-12",

  "appName": "Miu Journal",

  "generalSave": "Simpan",
  "generalCancel": "Batal",
  "generalDelete": "Hapus",
  "generalBack": "Kembali",
  "generalDone": "Selesai",
  "generalLoading": "Memuat...",

  "navHome": "Home",
  "navJournal": "Jurnal",
  "navInsight": "Insight",
  "navProfile": "Profil",

  "homeGreeting": "Haii, {name} 🤍",
  "homeDate": "{date}",
  "homeGroundingEyebrow": "✨ grounding bridge",
  "homeGroundingTitle": "Lagi penuh pikiran?\nYuk kita urai pelan-pelan.",
  "homeGroundingSubtitle": "3 langkah sederhana buat bedain perasaan dari fakta 🌸",
  "homeGroundingCta": "Mulai sekarang →",

  "homeMoodWeekTitle": "mood minggu ini",
  "homeMoodSeeAll": "lihat semua",
  "homeRecentTitle": "entri terakhir",

  "homeEmptyState": "Belum ada cerita hari ini. Nggak apa-apa — Miu tetap di sini 🤍",

  "step1Badge": "☁️ Step 1 · Feeling Layer",
  "step1Title": "Lagi ngerasain apa?",
  "step1Subtitle": "Ceritain aja dulu, nggak perlu rapi 🤍",
  "step1MoodLabel": "🎨 pilih mood kamu sekarang",
  "step1InputPrompt": "✍️ curhat bebas",
  "step1InputPlaceholder": "Aku ngerasa... kayaknya gara-gara... dan itu bikin aku...",
  "step1Cta": "Lanjut ke fakta → 🔍",

  "moodAnxious": "cemas",
  "moodSad": "sedih",
  "moodAngry": "kesal",
  "moodEmpty": "kosong",
  "moodWorried": "khawatir",
  "moodTired": "lelah",
  "moodCalm": "tenang",
  "moodHappy": "senang",

  "step2Badge": "⚓ Step 2 · Fact Bridge",
  "step2Title": "Oke, sekarang faktanya gimana?",
  "step2Subtitle": "Versi no-bumbu ya 🔍",
  "step2FeelingRecapLabel": "☁️ perasaanmu tadi",
  "step2InputPrompt": "📌 fakta objektif",
  "step2InputPlaceholder": "Yang beneran terjadi adalah...",
  "step2TagLabel": "🏷️ kategori pemicu (max 3)",
  "step2Cta": "Lihat kontrasnya → ⚖️",

  "tagWork": "🏢 Work",
  "tagPartner": "💕 Partner",
  "tagFamily": "👨‍👩‍👧 Family",
  "tagHealth": "🌿 Health",
  "tagSelf": "🧠 Self",
  "tagOther": "✨ Other",

  "step3Badge": "⚖️ Step 3 · Clarity Synthesis",
  "step3Title": "Lihat dua sisi kamu yuk 🤍",
  "step3Subtitle": "Nggak ada yang salah di sini",
  "step3FeelingLabel": "☁️ yang kamu rasakan",
  "step3FactLabel": "📌 yang beneran terjadi",
  "step3TruthLabel": "🔮 truth check",
  "step3TruthQuestion": "Kalau dipikir lagi, perasaan kamu tadi didukung sama fakta yang kamu tulis?",
  "step3TruthYes": "ya, banget",
  "step3TruthPartly": "sebagian",
  "step3TruthNo": "nggak terlalu",
  "step3ReframeLabel": "✨ kalimat yang lebih baik hati",
  "step3ReframePlaceholder": "Versi pikiran yang lebih adil untuk dirimu sendiri adalah...",
  "step3CtaPrimary": "Tarik napas & simpan 🤍",
  "step3CtaSecondary": "Tambah micro-poetry dulu ✍️",

  "completionTitle": "Selesai bercerita,\n{name}!",
  "completionSubtitle": "Kamu udah ngelakuin sesuatu yang kecil tapi berarti buat dirimu sendiri hari ini 🤍",
  "completionStreak": "🔥 {count} hari berturut-turut!",
  "completionCta": "Kembali ke home 🏠",

  "journalTitle": "jurnal kamu 📖",
  "journalSubtitle": "semua ceritamu tersimpan aman di sini",
  "journalSearchHint": "cari entri...",
  "journalEmptyState": "Belum ada entri.\nMulai sesi Grounding Bridge pertamamu 🌸",

  "insightTitle": "insight kamu 📊",
  "insightSubtitle": "berdasarkan data yang kamu input sendiri",
  "insightStreakLabel": "🔥 streak",
  "insightStreakValue": "{count} hari berturut-turut",
  "insightStreakRecord": "rekord terbaikmu: {count} hari 🏆",
  "insightTriggerLabel": "📊 pemicu emosi bulan ini",
  "insightMoodLabel": "😌 mood terbanyak minggu ini",

  "profileTitle": "profil",
  "profileMemberSince": "member sejak {date} · {count} entri",
  "profileEditProfile": "edit profil",
  "profileEditProfileSub": "nama, foto, preferensi",
  "profilePrivacy": "privasi & keamanan",
  "profilePrivacySub": "PIN, backup, hapus data",
  "profileReminder": "pengingat harian",
  "profileReminderSub": "atur notifikasi jurnal",
  "profileKindWords": "kelola kind words",
  "profileKindWordsSub": "edit afirmasi harianmu",
  "profileTheme": "tema & tampilan",
  "profileThemeSub": "warna, font, ikon",
  "profileLanguage": "bahasa",
  "profileLanguageSub": "Inggris / Indonesia",

  "languageScreenTitle": "Bahasa",
  "languageOptionEn": "English",
  "languageOptionId": "Bahasa Indonesia",
  "languageSystemDefault": "Ikuti bahasa perangkat",

  "kindWordsCategoryValidation": "✨ Validasi & Ketenangan",
  "kindWordsCategoryGrounding": "⚓ Grounding (Realita)",
  "kindWordsCategoryWarmth": "🐱 Sapaan Hangat",
  "kindWordsDefaultBadge": "bawaan",
  "kindWordsAddButton": "+ tambah sendiri",
  "kindWordsAddTitle": "Kind Word Baru",
  "kindWordsAddHint": "Tulis sesuatu yang baik hati untuk dirimu...",
  "kindWordsAddCta": "simpan ✨",
  "kindWordsDeleteConfirm": "Hapus kind word ini?",
  "kindWordsEmptyCustom": "Belum ada kind word custom.\nTap + untuk tambah yang pertama 🌸",

  "notifKindWordsTitle": "Miu punya sesuatu buat kamu 🤍",

  "loadingDefault": "Miu lagi dengerin kamu, tunggu sebentar ya...",
  "errorDefault": "Aduh, ada yang salah. Coba lagi ya.",
  "emptyDefault": "Belum ada apa-apa di sini."
}
```

---

## 5. Cara Menggunakan di Kode

### 5.1 Setup di `app.dart`

```dart
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// Di MaterialApp:
MaterialApp.router(
  // ...
  locale: ref.watch(appLocaleProvider),   // dari provider, nullable = ikut device
  supportedLocales: const [
    Locale('en'),
    Locale('id'),
  ],
  localizationsDelegates: const [
    AppLocalizations.delegate,              // generated dari ARB
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  localeResolutionCallback: (locale, supportedLocales) {
    // Jika device locale didukung → pakai
    for (final supported in supportedLocales) {
      if (locale?.languageCode == supported.languageCode) return supported;
    }
    // Fallback ke English
    return const Locale('en');
  },
)
```

### 5.2 Mengakses string di widget

```dart
// Import sekali di atas file
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// Di dalam build method
@override
Widget build(BuildContext context) {
  final l10n = AppLocalizations.of(context);

  return Text(l10n.homeGreeting(userName));
}

// ✅ BENAR — selalu pakai l10n, tidak hardcode string
Text(l10n.step1Title)
Text(l10n.step1Cta)

// ❌ SALAH — hardcode string langsung di widget
Text('Lagi ngerasain apa?')
Text('What are you feeling?')
```

### 5.3 Shortcut extension (opsional tapi direkomendasikan)

Tambahkan ke `lib/core/extensions/context_ext.dart`:

```dart
extension LocalizationExt on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

// Penggunaan di widget jadi lebih ringkas:
Text(context.l10n.homeGreeting(userName))
```

---

## 6. State Management untuk Locale

### 6.1 Model & key

```dart
// Di app_constants.dart — tambahkan key baru
const String kAppLocale = 'app_locale';  // value: 'en', 'id', atau null (= system)
```

### 6.2 Provider

```dart
// lib/core/providers/locale_provider.dart

@riverpod
class AppLocaleNotifier extends _$AppLocaleNotifier {
  @override
  Locale? build() {
    // Baca dari Hive settings saat startup
    final stored = Hive.box('settings').get(kAppLocale) as String?;
    if (stored == null) return null; // null = ikut device
    return Locale(stored);
  }

  /// Set bahasa secara manual (dari profil)
  Future<void> setLocale(Locale? locale) async {
    final box = Hive.box('settings');
    if (locale == null) {
      await box.delete(kAppLocale);   // hapus override → kembali ke device
    } else {
      await box.put(kAppLocale, locale.languageCode);
    }
    state = locale;
  }

  /// Reset ke device language
  Future<void> resetToSystem() => setLocale(null);
}
```

### 6.3 Integrasi ke `app.dart`

```dart
// Di dalam ConsumerWidget atau ConsumerStatefulWidget
final locale = ref.watch(appLocaleNotifierProvider);

MaterialApp.router(
  locale: locale,   // null = ikut device, Locale('en'/'id') = override
  // ...
)
```

---

## 7. Language Picker di Profile Screen

### 7.1 UI Spec

- Diakses dari Profile → "Language / Bahasa"
- Route: `/profile/language`
- Tiga opsi:
  1. **Follow device language** — `setLocale(null)`
  2. **English** — `setLocale(Locale('en'))`
  3. **Indonesian / Bahasa Indonesia** — `setLocale(Locale('id'))`
- Opsi yang sedang aktif diberi checkmark `✓`
- Perubahan langsung berlaku (tidak perlu restart app)

### 7.2 File baru yang perlu dibuat

```
lib/features/profile/presentation/language_screen.dart
```

Tambahkan route di `app_constants.dart`:
```dart
const String profileLanguageRoute = '/profile/language';
```

---

## 8. Daily Kind Words — Lokalisasi Konten

Karena `kind_words_content.dart` berisi string hardcoded, kontennya perlu dipisah per bahasa:

```dart
// lib/features/daily_kind_words/data/kind_words_content.dart

/// Ambil daftar kind words berdasarkan locale saat ini
List<({String id, KindWordCategory category, String text})>
    getDefaultKindWords(Locale locale) {
  switch (locale.languageCode) {
    case 'id':
      return _defaultKindWordsId;
    case 'en':
    default:
      return _defaultKindWordsEn;
  }
}

// English content
const List<({String id, KindWordCategory category, String text})>
    _defaultKindWordsEn = [
  (id: 'default_v_01', category: KindWordCategory.validation,
   text: "It's okay if today you could only survive. That's already enough. 🤍"),
  (id: 'default_v_02', category: KindWordCategory.validation,
   text: "Your feelings are valid. No need to rush to feel 'okay' again."),
  (id: 'default_v_03', category: KindWordCategory.validation,
   text: "Miu is here to listen. No need to have it all figured out."),
  (id: 'default_v_04', category: KindWordCategory.validation,
   text: "Take a breath first — the world can wait for you."),
  (id: 'default_v_05', category: KindWordCategory.validation,
   text: "If today feels heavy, remember — Miu will never judge you."),

  (id: 'default_g_01', category: KindWordCategory.grounding,
   text: "One small step today is still progress. Proud of you!"),
  (id: 'default_g_02', category: KindWordCategory.grounding,
   text: "Whatever you're thinking, remember — you are bigger than your thoughts."),
  (id: 'default_g_03', category: KindWordCategory.grounding,
   text: "Feel your feet on the ground right now... you are safe here."),
  (id: 'default_g_04', category: KindWordCategory.grounding,
   text: "Not everything you think is a fact. Let's untangle it slowly."),
  (id: 'default_g_05', category: KindWordCategory.grounding,
   text: "Write one sentence that is kinder to yourself today."),

  (id: 'default_w_01', category: KindWordCategory.warmth,
   text: "Hey! So happy to be here with you again today. 🌸"),
  (id: 'default_w_02', category: KindWordCategory.warmth,
   text: "Miu is always here, whenever you need a place to be honest with yourself."),
  (id: 'default_w_03', category: KindWordCategory.warmth,
   text: "Don't forget to drink water — your body needs care just like your mind. ✨"),
  (id: 'default_w_04', category: KindWordCategory.warmth,
   text: "Taking a short rest won't make you fall behind, promise."),
  (id: 'default_w_05', category: KindWordCategory.warmth,
   text: "You've been amazing today. Thank you for holding on. 🤍"),
];

// Indonesian content (sama seperti sebelumnya di project_instructions.md)
const List<({String id, KindWordCategory category, String text})>
    _defaultKindWordsId = [
  (id: 'default_v_01', category: KindWordCategory.validation,
   text: 'Nggak apa-apa kalau hari ini kamu cuma bisa bertahan. Itu udah cukup kok. 🤍'),
  // ... dst, sama seperti di miu_project_instructions.md
];
```

> ⚠️ **ID tetap sama** di kedua bahasa (`default_v_01`, dll).
> Ini penting agar `kLastShownWordId` di Hive tetap valid terlepas dari bahasa yang aktif.

---

## 9. Checklist Implementasi

### Fase 1 — Setup (lakukan sekali)
```
[ ] Tambah flutter_localizations ke pubspec.yaml dependencies
[ ] Tambah generate: true ke flutter section di pubspec.yaml
[ ] Buat l10n.yaml di root project
[ ] Buat folder lib/l10n/
[ ] Buat app_en.arb (isi lengkap sesuai section 4.2)
[ ] Buat app_id.arb (isi lengkap sesuai section 4.3)
[ ] Jalankan flutter gen-l10n untuk generate kode
[ ] Verifikasi lib/flutter_gen/gen_l10n/app_localizations.dart terbuat
[ ] Tambah lib/flutter_gen/ ke .gitignore
```

### Fase 2 — Integrasi
```
[ ] Update app.dart — tambah localizationsDelegates & supportedLocales
[ ] Buat locale_provider.dart
[ ] Tambah kAppLocale ke app_constants.dart
[ ] Tambah appLocaleNotifierProvider ke app.dart
[ ] Buat context_ext.dart dengan extension l10n shortcut
```

### Fase 3 — Migrasi String
```
[ ] home_screen.dart & semua widgets di home/
[ ] step1, step2, step3, completion screens
[ ] journal_screen.dart
[ ] insight_screen.dart
[ ] profile_screen.dart
[ ] daily_kind_words widgets
[ ] shared/widgets/ (MiuButton label, dll — pastikan label dikirim dari parent, bukan hardcode di widget)
```

### Fase 4 — Fitur Language Picker
```
[ ] Buat language_screen.dart
[ ] Tambah profileLanguageRoute ke app_constants.dart & app.dart
[ ] Tambah entry "Language" ke profile_screen.dart menu
[ ] Test: ganti bahasa → semua string langsung berubah tanpa restart
```

### Fase 5 — Kind Words Bilingual
```
[ ] Update kind_words_content.dart dengan fungsi getDefaultKindWords(locale)
[ ] Update HiveKindWordsRepository.getTodayWord() — pass locale dari provider
[ ] Test: ganti bahasa → kind words card di home berubah sesuai bahasa
```

---

## 10. Aturan Wajib untuk Agent

```
🔴 KRITIS — Jangan pernah hardcode string di widget.
   Semua user-facing text WAJIB dari AppLocalizations.
   Tidak ada pengecualian, termasuk placeholder dan error message.

🔴 KRITIS — app_en.arb adalah source of truth.
   Setiap key HARUS ada di app_en.arb terlebih dahulu.
   Baru kemudian ditambahkan ke app_id.arb.
   Jangan tambah key di app_id.arb yang tidak ada di app_en.arb.

🔴 KRITIS — Jangan ubah ID kind words default.
   ID 'default_v_01' dst harus sama di semua bahasa
   karena dipakai sebagai key di Hive settings.

🟡 FLEXIBLE — Urutan migrasi string di Fase 3 bisa disesuaikan,
   tapi Fase 1 & 2 harus selesai dulu sebelum Fase 3 dimulai.

🟡 FLEXIBLE — Extension context.l10n opsional,
   tapi jika dipakai harus konsisten di seluruh codebase
   (jangan mix antara AppLocalizations.of(context) dan context.l10n).
```

---

## 11. Cara Tambah Bahasa Baru (Post-MVP)

Jika suatu saat ingin menambah bahasa ketiga (misal: Japanese 🇯🇵):

```
1. Buat lib/l10n/app_ja.arb — copy dari app_en.arb, translate semua value
2. Tambah Locale('ja') ke supportedLocales di app.dart
3. Tambah opsi Japanese ke language_screen.dart
4. Tambah konten kind words bahasa Jepang ke kind_words_content.dart
5. Jalankan flutter gen-l10n
6. Test semua screen dengan locale ja
```

Tidak ada perubahan lain yang diperlukan — arsitektur sudah siap untuk ini.

---

*Miu Journal · Localization Instructions v1.0 · 2026*
*"One codebase, every language — no hardcoded strings, ever."*
