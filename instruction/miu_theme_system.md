# 🎨 Miu Journal — Theme System Instructions
## Gender-Adaptive Theming: Feminine & Neutral

> **Version:** 1.0  
> **Last Updated:** 2026-03-12  
>
> File ini adalah instruksi **terpisah** khusus untuk implementasi theme system.  
> Baca bersama dengan:
> - `miu_project_instructions.md` — arsitektur utama
> - `miu_agent_guidelines.md` — aturan anti-hallusinasi
> - `miu_agent_workflow.md` — workflow tambah fitur
> - `miu_localization_instructions.md` — i18n (theme & locale bekerja independen)

---

## 1. Konsep & Filosofi

### Satu App, Dua Rasa

Miu adalah journaling app untuk **semua orang** yang mengalami anxiety dan overthinking — bukan hanya satu gender. Theme system memungkinkan user memilih tampilan yang paling nyaman untuk mereka, tanpa mengubah fungsionalitas apapun.

```
Core app (logic, data, fitur)     → SAMA untuk semua tema
                ↕
Theme layer (warna, tone, mascot) → BERBEDA per tema
```

### Dua Tema MVP

| ID | Nama | Target Feel | Status |
|---|---|---|---|
| `feminine` | **Miu** | Warm, soft, playful, cozy | ✅ MVP |
| `neutral` | **Miu°** | Clean, calm, minimal, direct | ✅ MVP |
| `masculine` | *Miu+* | *Bold, structured, grounded* | 🔜 Post-MVP |

> **Naming convention:** Tema tidak pernah disebut sebagai "male/female/gender" di UI.
> Disebut sebagai **"gaya"** atau **"style"** — lebih inklusif dan tidak mengkotak-kotakkan.

---

## 2. Apa yang Berubah Antar Tema

### 2.1 Warna & Palette

**Feminine Theme** — warm, peachy, rosy

```dart
class FeminineColors {
  static const Color background    = Color(0xFFFFF8F3); // warm cream
  static const Color surface       = Color(0xFFFFFCFA); // warm white
  static const Color surfaceAlt    = Color(0xFFFFE8DC); // peach
  static const Color border        = Color(0xFFFFCFBE); // blush
  static const Color primary       = Color(0xFFE8806E); // coral
  static const Color primaryLight  = Color(0xFFF4A99A); // rose
  static const Color primaryDark   = Color(0xFFC95F4E); // warm red
  static const Color accent1       = Color(0xFFFFF3D6); // butter
  static const Color accent2       = Color(0xFFEDE6FF); // lavender
  static const Color accent3       = Color(0xFFD4E8D0); // sage
  static const Color textPrimary   = Color(0xFF3D2B26); // ink
  static const Color textSecondary = Color(0xFF7A5650); // ink soft
  static const Color textMuted     = Color(0xFFB8958E); // ink muted
}
```

**Neutral Theme** — cool, slate, minimal

```dart
class NeutralColors {
  static const Color background    = Color(0xFFF8F9FA); // cool off-white
  static const Color surface       = Color(0xFFFFFFFF); // pure white
  static const Color surfaceAlt    = Color(0xFFEFF1F3); // light grey
  static const Color border        = Color(0xFFDDE1E7); // cool grey
  static const Color primary       = Color(0xFF4A7FA5); // calm blue-slate
  static const Color primaryLight  = Color(0xFF7AAECF); // sky
  static const Color primaryDark   = Color(0xFF2E5F80); // deep slate
  static const Color accent1       = Color(0xFFE8F4F0); // mint tint
  static const Color accent2       = Color(0xFFEAECFF); // periwinkle tint
  static const Color accent3       = Color(0xFFF0EDE8); // warm sand
  static const Color textPrimary   = Color(0xFF1A2332); // near black
  static const Color textSecondary = Color(0xFF4A5568); // slate
  static const Color textMuted     = Color(0xFF8896A7); // muted slate
}
```

### 2.2 Copywriting Tone

Tone berbeda, **isi informasi tetap sama**. Yang berubah hanya cara penyampaian.

| Konteks | Feminine 🌸 | Neutral ◻️ |
|---|---|---|
| Greeting | *"Haii, Ara 🤍"* | *"Hey, Ara."* |
| Step 1 prompt | *"Ceritain aja dulu, nggak perlu rapi 🤍"* | *"Write what's on your mind. No filter needed."* |
| Save button | *"Tarik napas & simpan 🤍"* | *"Save entry"* |
| Loading | *"Miu lagi dengerin kamu..."* | *"Saving..."* |
| Empty state | *"Belum ada cerita hari ini. Miu tetap di sini 🤍"* | *"No entries yet today."* |
| Completion | *"Kamu udah hebat banget hari ini! 🎉"* | *"Session complete. Good work."* |
| Truth check | *"Kalau dipikir lagi..."* | *"On reflection..."* |

> **Aturan tone Neutral:** Lebih singkat, tidak ada emoji berlebihan, tidak ada kata-kata seperti "nggak apa-apa", "yuk", "ayo". Tetap supportif tapi lebih direct dan tidak patronizing.

### 2.3 Mascot & Icon

| Elemen | Feminine | Neutral |
|---|---|---|
| Mascot utama | 🐱 Kucing (cat face) | 〇 Lingkaran/orb minimalis |
| Onboarding visual | Kucing bloob dengan ekspresi | Orb yang breathing/pulsing |
| Completion anim | Kucing menari, confetti | Checkmark clean, subtle particle |
| Loading anim | Kucing bergerak kecil | Dot pulsing minimalis |
| Breathing guide | Kucing yang membesar-mengecil | Lingkaran yang expand-contract |
| App icon shape | Rounded blob (cat-ish) | Clean squircle |

---

## 3. Arsitektur Theme System

### 3.1 Model

```dart
// lib/core/theme/app_theme_mode.dart

enum AppThemeMode {
  feminine,
  neutral,
  // masculine, // reserved, post-MVP
}

extension AppThemeModeExt on AppThemeMode {
  String get id => name; // 'feminine' | 'neutral'

  /// Label yang ditampilkan di UI (bukan nama gender)
  String displayName(AppLocalizations l10n) {
    switch (this) {
      case AppThemeMode.feminine: return l10n.themeNameFeminine;
      case AppThemeMode.neutral:  return l10n.themeNameNeutral;
    }
  }

  /// Deskripsi singkat untuk onboarding/picker
  String description(AppLocalizations l10n) {
    switch (this) {
      case AppThemeMode.feminine: return l10n.themeDescFeminine;
      case AppThemeMode.neutral:  return l10n.themeDescNeutral;
    }
  }
}
```

### 3.2 MiuTheme — Unified Interface

```dart
// lib/core/theme/miu_theme.dart

/// Satu interface yang mewakili semua kebutuhan tema.
/// Widget TIDAK boleh akses FeminineColors/NeutralColors secara langsung.
/// Selalu akses lewat MiuTheme.
abstract class MiuTheme {
  // Colors
  Color get background;
  Color get surface;
  Color get surfaceAlt;
  Color get border;
  Color get primary;
  Color get primaryLight;
  Color get primaryDark;
  Color get accent1;
  Color get accent2;
  Color get accent3;
  Color get textPrimary;
  Color get textSecondary;
  Color get textMuted;

  // Typography
  TextStyle get displayLarge;
  TextStyle get displayMedium;
  TextStyle get bodyLarge;
  TextStyle get bodySmall;
  TextStyle get labelBold;
  TextStyle get caption;

  // Assets
  String get mascotAsset;          // path ke Lottie/SVG mascot
  String get celebrationAsset;     // path ke Lottie celebration
  String get loadingAsset;         // path ke Lottie loading
  String get breathingAsset;       // path ke Lottie breathing guide

  // Mascot emoji (fallback jika Lottie belum ready)
  String get mascotEmoji;

  // Factory
  static MiuTheme of(BuildContext context) {
    return InheritedMiuTheme.of(context).theme;
  }

  static MiuTheme fromMode(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.feminine: return FeminineTheme();
      case AppThemeMode.neutral:  return NeutralTheme();
    }
  }
}
```

### 3.3 Implementasi per tema

```dart
// lib/core/theme/feminine_theme.dart
class FeminineTheme implements MiuTheme {
  @override Color get background   => FeminineColors.background;
  @override Color get primary      => FeminineColors.primary;
  // ... semua field

  @override TextStyle get displayLarge => TextStyle(
    fontFamily: 'Nunito', fontWeight: FontWeight.w800,
    fontSize: 28, color: FeminineColors.textPrimary, height: 1.2,
  );

  @override String get mascotAsset      => 'assets/animations/feminine/mascot.json';
  @override String get celebrationAsset => 'assets/animations/feminine/celebrate.json';
  @override String get loadingAsset     => 'assets/animations/feminine/loading.json';
  @override String get breathingAsset   => 'assets/animations/feminine/breathing.json';
  @override String get mascotEmoji      => '🐱';
}

// lib/core/theme/neutral_theme.dart
class NeutralTheme implements MiuTheme {
  @override Color get background   => NeutralColors.background;
  @override Color get primary      => NeutralColors.primary;
  // ... semua field

  @override TextStyle get displayLarge => TextStyle(
    fontFamily: 'Nunito', fontWeight: FontWeight.w800,
    fontSize: 28, color: NeutralColors.textPrimary, height: 1.2,
  );

  @override String get mascotAsset      => 'assets/animations/neutral/mascot.json';
  @override String get celebrationAsset => 'assets/animations/neutral/celebrate.json';
  @override String get loadingAsset     => 'assets/animations/neutral/loading.json';
  @override String get breathingAsset   => 'assets/animations/neutral/breathing.json';
  @override String get mascotEmoji      => '〇';
}
```

### 3.4 InheritedWidget untuk distribusi tema

```dart
// lib/core/theme/inherited_miu_theme.dart

class InheritedMiuTheme extends InheritedWidget {
  const InheritedMiuTheme({
    super.key,
    required this.theme,
    required super.child,
  });

  final MiuTheme theme;

  static InheritedMiuTheme of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<InheritedMiuTheme>();
    assert(result != null, 'InheritedMiuTheme not found in widget tree');
    return result!;
  }

  @override
  bool updateShouldNotify(InheritedMiuTheme old) => theme != old.theme;
}
```

### 3.5 Provider

```dart
// lib/core/providers/theme_provider.dart

const String kAppThemeMode = 'app_theme_mode'; // key di Hive 'settings'

@riverpod
class AppThemeModeNotifier extends _$AppThemeModeNotifier {
  @override
  AppThemeMode build() {
    final stored = Hive.box('settings').get(kAppThemeMode) as String?;
    if (stored == null) return AppThemeMode.feminine; // default
    return AppThemeMode.values.firstWhere(
      (e) => e.id == stored,
      orElse: () => AppThemeMode.feminine,
    );
  }

  Future<void> setTheme(AppThemeMode mode) async {
    await Hive.box('settings').put(kAppThemeMode, mode.id);
    state = mode;
  }
}

// Derived provider — MiuTheme object siap pakai
@riverpod
MiuTheme miuTheme(MiuThemeRef ref) {
  final mode = ref.watch(appThemeModeNotifierProvider);
  return MiuTheme.fromMode(mode);
}
```

### 3.6 Integrasi di `app.dart`

```dart
// app.dart — wrap MaterialApp dengan InheritedMiuTheme
class MiuApp extends ConsumerWidget {
  const MiuApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(miuThemeProvider);
    final locale = ref.watch(appLocaleNotifierProvider);

    return InheritedMiuTheme(
      theme: theme,
      child: MaterialApp.router(
        theme: ThemeData(
          scaffoldBackgroundColor: theme.background,
          colorScheme: ColorScheme.light(
            primary: theme.primary,
            surface: theme.surface,
          ),
          fontFamily: 'Nunito',
        ),
        locale: locale,
        // ... localization delegates, router
      ),
    );
  }
}
```

---

## 4. Cara Menggunakan Tema di Widget

```dart
// ✅ BENAR — selalu akses lewat MiuTheme.of(context)
@override
Widget build(BuildContext context) {
  final theme = MiuTheme.of(context);

  return Container(
    color: theme.surface,
    child: Text(
      'Hello',
      style: theme.bodyLarge,
    ),
  );
}

// ❌ SALAH — akses langsung ke FeminineColors/NeutralColors dari widget
Container(color: FeminineColors.surface) // tidak akan berubah saat tema ganti

// ❌ SALAH — akses AppColors lama (deprecated setelah theme system aktif)
Container(color: AppColors.warmWhite)    // tidak ada konsep tema di sini
```

> 🔴 **KRITIS:** Setelah theme system diimplementasi, `AppColors` dan `AppTextStyles`
> yang lama **tidak boleh digunakan lagi** di widget baru.
> File lama boleh dibiarkan sementara untuk backward compatibility,
> tapi semua widget baru wajib pakai `MiuTheme.of(context)`.

---

## 5. Copywriting per Tema — String System

Tone berbeda dihandle lewat **ARB file terpisah per kombinasi locale + tema**,
atau lewat **satu ARB dengan key suffix**.

### Pendekatan yang dipakai: Key Suffix

Lebih sederhana dan tidak menggandakan jumlah file ARB.

```
Format key: [konteks][KeyName]_[themeId]
Contoh    : step1SubtitleFeminine, step1SubtitleNeutral
```

**Tambahan di `app_en.arb`:**
```json
{
  "step1SubtitleFeminine": "Just pour it out — no need to be neat 🤍",
  "step1SubtitleNeutral": "Write what's on your mind. No filter needed.",

  "step3CtaPrimaryFeminine": "Take a breath & save 🤍",
  "step3CtaPrimaryNeutral": "Save entry",

  "completionSubtitleFeminine": "You did something small but meaningful today 🤍",
  "completionSubtitleNeutral": "Session complete. Good work.",

  "loadingDefaultFeminine": "Miu is listening, hang on...",
  "loadingDefaultNeutral": "Saving...",

  "homeEmptyStateFeminine": "No entries today. That's okay — Miu is still here 🤍",
  "homeEmptyStateNeutral": "No entries today.",

  "themeNameFeminine": "Warm & Soft",
  "themeNameNeutral": "Clean & Calm",
  "themeDescFeminine": "Cozy, playful, full of warmth 🌸",
  "themeDescNeutral": "Minimal, focused, no fuss."
}
```

**Tambahan di `app_id.arb`:**
```json
{
  "step1SubtitleFeminine": "Ceritain aja dulu, nggak perlu rapi 🤍",
  "step1SubtitleNeutral": "Tulis apa yang ada di pikiranmu. Bebas.",

  "step3CtaPrimaryFeminine": "Tarik napas & simpan 🤍",
  "step3CtaPrimaryNeutral": "Simpan entri",

  "completionSubtitleFeminine": "Kamu udah ngelakuin sesuatu yang berarti hari ini 🤍",
  "completionSubtitleNeutral": "Sesi selesai. Kerja bagus.",

  "loadingDefaultFeminine": "Miu lagi dengerin kamu, tunggu sebentar ya...",
  "loadingDefaultNeutral": "Menyimpan...",

  "homeEmptyStateFeminine": "Belum ada cerita hari ini. Miu tetap di sini 🤍",
  "homeEmptyStateNeutral": "Belum ada entri hari ini.",

  "themeNameFeminine": "Hangat & Lembut",
  "themeNameNeutral": "Bersih & Tenang",
  "themeDescFeminine": "Cozy, playful, penuh kehangatan 🌸",
  "themeDescNeutral": "Minimalis, fokus, tanpa lebay."
}
```

### Helper extension untuk akses string bertema

```dart
// lib/core/extensions/l10n_theme_ext.dart

extension ThemedL10n on AppLocalizations {
  /// Ambil string yang sesuai tema aktif
  String themed(String feminine, String neutral, AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.feminine: return feminine;
      case AppThemeMode.neutral:  return neutral;
    }
  }
}

// Penggunaan di widget (dengan ref):
final mode = ref.watch(appThemeModeNotifierProvider);
final l10n = context.l10n;

Text(l10n.themed(
  l10n.step1SubtitleFeminine,
  l10n.step1SubtitleNeutral,
  mode,
))
```

---

## 6. Asset Structure per Tema

```
assets/
├── animations/
│   ├── feminine/
│   │   ├── mascot.json         # Kucing bloob animasi
│   │   ├── celebrate.json      # Kucing menari + confetti
│   │   ├── loading.json        # Kucing bergerak kecil
│   │   └── breathing.json      # Kucing membesar-mengecil
│   └── neutral/
│       ├── mascot.json         # Orb pulsing minimalis
│       ├── celebrate.json      # Checkmark + subtle particle
│       ├── loading.json        # Dot pulsing
│       └── breathing.json      # Lingkaran expand-contract
└── icons/
    ├── feminine/
    │   ├── nav_home.svg
    │   ├── nav_journal.svg
    │   ├── nav_insight.svg
    │   └── nav_profile.svg
    └── neutral/
        ├── nav_home.svg        # Same shape, stroke style (bukan filled)
        ├── nav_journal.svg
        ├── nav_insight.svg
        └── nav_profile.svg
```

**Update `pubspec.yaml`:**
```yaml
flutter:
  assets:
    - assets/animations/feminine/
    - assets/animations/neutral/
    - assets/icons/feminine/
    - assets/icons/neutral/
```

---

## 7. Onboarding — Theme Picker

### 7.1 Flow

```
App install pertama kali
        ↓
Onboarding Screen 1: Selamat datang (generic, belum ada tema)
        ↓
Onboarding Screen 2: PILIH GAYA (theme picker)
        ↓
Onboarding Screen 3: Input nama
        ↓
Home screen (dengan tema yang dipilih)
```

### 7.2 Spesifikasi Theme Picker Screen

- Dua kartu besar side by side (atau scroll horizontal)
- Setiap kartu menampilkan:
  - Preview warna (gradient background kartu)
  - Mascot/icon preview
  - Nama tema (`themeNameFeminine` / `themeNameNeutral`)
  - Deskripsi singkat (`themeDescFeminine` / `themeDescNeutral`)
- Tap kartu → kartu terpilih (ada border highlight warna primary tema itu)
- Tombol lanjut di bawah
- **Tidak ada label "untuk perempuan/laki-laki" di UI — hanya nama & deskripsi feel**

### 7.3 File baru

```
lib/features/onboarding/
├── presentation/
│   ├── onboarding_screen.dart          # Shell onboarding (PageView)
│   ├── onboarding_welcome_page.dart    # Page 1: welcome
│   ├── onboarding_theme_picker.dart    # Page 2: pilih gaya
│   └── onboarding_name_input.dart      # Page 3: input nama
└── providers/
    └── onboarding_provider.dart
```

**Route:**
```dart
const String onboardingRoute = '/onboarding';
// Hanya ditampilkan jika kAppOnboardingDone belum ada di Hive 'settings'
```

**Key Hive baru:**
```dart
const String kAppOnboardingDone = 'onboarding_done'; // bool
const String kAppThemeMode      = 'app_theme_mode';  // 'feminine' | 'neutral'
```

---

## 8. Profile — Theme Switcher

User bisa ganti tema kapan saja dari Profile → "Gaya & Tampilan".

```dart
// Di profile_screen.dart — update menu item yang sudah ada
// "tema & tampilan" → sekarang buka theme_picker_screen.dart

const String profileThemeRoute = '/profile/theme';
```

**Theme picker di profil** menggunakan widget yang sama dengan onboarding,
tapi wrapped dalam `Scaffold` dengan app bar "Gaya & Tampilan".

> ✅ Reuse `onboarding_theme_picker.dart` sebagai widget,
> wrap di screen berbeda tergantung konteks (onboarding vs profil).

---

## 9. Kind Words per Tema

Tone kind words juga ikut tema:

```dart
// kind_words_content.dart — tambah versi neutral

List<({String id, KindWordCategory category, String text})>
    getDefaultKindWords(Locale locale, AppThemeMode theme) {
  if (theme == AppThemeMode.neutral) {
    return locale.languageCode == 'id'
        ? _defaultKindWordsNeutralId
        : _defaultKindWordsNeutralEn;
  }
  // feminine (default)
  return locale.languageCode == 'id'
      ? _defaultKindWordsId
      : _defaultKindWordsEn;
}

// Neutral EN — lebih direct, tetap supportif
const _defaultKindWordsNeutralEn = [
  (id: 'default_v_01', category: KindWordCategory.validation,
   text: "Getting through today is enough. You don't need to do more."),
  (id: 'default_v_02', category: KindWordCategory.validation,
   text: "What you're feeling is real. Take the time you need."),
  (id: 'default_v_03', category: KindWordCategory.validation,
   text: "You don't have to figure everything out right now."),
  (id: 'default_v_04', category: KindWordCategory.validation,
   text: "Pause. Breathe. The world can wait."),
  (id: 'default_v_05', category: KindWordCategory.validation,
   text: "No judgment here. Write what's real."),

  (id: 'default_g_01', category: KindWordCategory.grounding,
   text: "One small step still counts as progress."),
  (id: 'default_g_02', category: KindWordCategory.grounding,
   text: "Your thoughts are not facts. Let's look at what's actually true."),
  (id: 'default_g_03', category: KindWordCategory.grounding,
   text: "Feel the ground beneath you. You're here. You're okay."),
  (id: 'default_g_04', category: KindWordCategory.grounding,
   text: "Not every thought deserves your full attention."),
  (id: 'default_g_05', category: KindWordCategory.grounding,
   text: "Write one thought that is fair to yourself."),

  (id: 'default_w_01', category: KindWordCategory.warmth,
   text: "Good to have you here today."),
  (id: 'default_w_02', category: KindWordCategory.warmth,
   text: "This space is yours. No performance needed."),
  (id: 'default_w_03', category: KindWordCategory.warmth,
   text: "Drink some water. Small things matter too."),
  (id: 'default_w_04', category: KindWordCategory.warmth,
   text: "Rest is not falling behind."),
  (id: 'default_w_05', category: KindWordCategory.warmth,
   text: "You showed up today. That matters."),
];

// Neutral ID
const _defaultKindWordsNeutralId = [
  (id: 'default_v_01', category: KindWordCategory.validation,
   text: "Bertahan hari ini sudah cukup. Nggak perlu lebih."),
  (id: 'default_v_02', category: KindWordCategory.validation,
   text: "Perasaan kamu nyata. Ambil waktu yang kamu butuhkan."),
  (id: 'default_v_03', category: KindWordCategory.validation,
   text: "Kamu nggak harus punya semua jawaban sekarang."),
  (id: 'default_v_04', category: KindWordCategory.validation,
   text: "Berhenti sebentar. Tarik napas. Dunia bisa menunggu."),
  (id: 'default_v_05', category: KindWordCategory.validation,
   text: "Tidak ada penghakiman di sini. Tulis apa yang jujur."),

  (id: 'default_g_01', category: KindWordCategory.grounding,
   text: "Satu langkah kecil tetap dihitung sebagai kemajuan."),
  (id: 'default_g_02', category: KindWordCategory.grounding,
   text: "Pikiranmu bukan fakta. Mari lihat apa yang sebenarnya terjadi."),
  (id: 'default_g_03', category: KindWordCategory.grounding,
   text: "Rasakan pijakan kakimu. Kamu ada di sini. Kamu aman."),
  (id: 'default_g_04', category: KindWordCategory.grounding,
   text: "Tidak semua pikiran perlu perhatian penuhmu."),
  (id: 'default_g_05', category: KindWordCategory.grounding,
   text: "Tulis satu pikiran yang adil untuk dirimu sendiri."),

  (id: 'default_w_01', category: KindWordCategory.warmth,
   text: "Senang kamu ada di sini hari ini."),
  (id: 'default_w_02', category: KindWordCategory.warmth,
   text: "Ruang ini milikmu. Tidak perlu berpura-pura."),
  (id: 'default_w_03', category: KindWordCategory.warmth,
   text: "Minum air dulu. Hal kecil juga penting."),
  (id: 'default_w_04', category: KindWordCategory.warmth,
   text: "Istirahat bukan berarti tertinggal."),
  (id: 'default_w_05', category: KindWordCategory.warmth,
   text: "Kamu muncul hari ini. Itu berarti."),
];
```

---

## 10. Hive Registry Update

### Type ID (tidak ada yang baru)

| typeId | Class | Keterangan |
|---|---|---|
| 0 | `JournalEntry` | tidak berubah |
| 1 | `MoodType` | tidak berubah |
| 2 | `KindWord` | tidak berubah |
| 3 | `KindWordCategory` | tidak berubah |

### Settings Key Registry (update)

| Constant | Value | Kegunaan |
|---|---|---|
| `kAppThemeMode` | `'app_theme_mode'` | `'feminine'` atau `'neutral'` |
| `kAppOnboardingDone` | `'onboarding_done'` | `bool` — sudah lewat onboarding? |
| `kAppLocale` | `'app_locale'` | sudah ada |
| `kLastShownWordId` | `'last_shown_word_id'` | sudah ada |
| `kLastShownDate` | `'last_shown_date'` | sudah ada |

---

## 11. Checklist Implementasi

### Fase 1 — Theme Architecture
```
[ ] Buat app_theme_mode.dart (enum + extension)
[ ] Buat feminine_colors.dart
[ ] Buat neutral_colors.dart
[ ] Buat miu_theme.dart (abstract interface)
[ ] Buat feminine_theme.dart (implementasi)
[ ] Buat neutral_theme.dart (implementasi)
[ ] Buat inherited_miu_theme.dart
[ ] Buat theme_provider.dart
[ ] Update app.dart — wrap dengan InheritedMiuTheme
[ ] Tambah kAppThemeMode ke app_constants.dart
```

### Fase 2 — Migrate Existing Widgets
```
[ ] Ganti semua AppColors → MiuTheme.of(context).[color]
[ ] Ganti semua AppTextStyles → MiuTheme.of(context).[style]
[ ] Ganti semua Lottie.asset(hardcoded) → Lottie.asset(theme.xxxAsset)
[ ] Update mascot emoji di semua widget → theme.mascotEmoji
```

### Fase 3 — ARB Updates
```
[ ] Tambah themed string keys ke app_en.arb
[ ] Tambah themed string keys ke app_id.arb
[ ] Buat l10n_theme_ext.dart (helper extension)
[ ] Update semua string yang tone-nya perlu berbeda per tema
```

### Fase 4 — Onboarding
```
[ ] Buat onboarding_screen.dart (PageView shell)
[ ] Buat onboarding_welcome_page.dart
[ ] Buat onboarding_theme_picker.dart
[ ] Buat onboarding_name_input.dart
[ ] Buat onboarding_provider.dart
[ ] Tambah onboardingRoute ke app_constants.dart & app.dart
[ ] Logic redirect: jika kAppOnboardingDone == false → /onboarding
```

### Fase 5 — Profile Theme Switcher
```
[ ] Buat profile_theme_screen.dart (reuse onboarding_theme_picker)
[ ] Tambah profileThemeRoute ke app_constants.dart & app.dart
[ ] Update profile_screen.dart menu item
```

### Fase 6 — Kind Words Bilingual × Theme
```
[ ] Update getDefaultKindWords() → tambah parameter AppThemeMode
[ ] Tambah _defaultKindWordsNeutralEn dan _defaultKindWordsNeutralId
[ ] Update HiveKindWordsRepository.getTodayWord() → pass theme dari provider
```

---

## 12. Aturan Wajib untuk Agent

```
🔴 KRITIS — Widget tidak boleh akses FeminineColors/NeutralColors langsung.
   Semua akses warna harus lewat MiuTheme.of(context).

🔴 KRITIS — Jangan label tema dengan gender di UI.
   Gunakan nama feel: "Hangat & Lembut" / "Bersih & Tenang"
   JANGAN: "Mode Perempuan" / "Mode Laki-laki"

🔴 KRITIS — ID kind words harus sama di semua kombinasi locale & tema.
   'default_v_01' di feminine EN = 'default_v_01' di neutral ID.
   Yang berbeda hanya teks kontennya.

🟡 FLEXIBLE — Urutan migrasi widget di Fase 2 bisa disesuaikan,
   tapi Fase 1 harus selesai 100% sebelum Fase 2 dimulai.

🟡 FLEXIBLE — themed() helper extension opsional.
   Boleh akses l10n.step1SubtitleFeminine langsung kalau lebih jelas,
   tapi harus konsisten dalam satu file.
```

---

## 13. Cara Tambah Tema Baru (Post-MVP: Masculine)

Jika suatu saat ingin tambah tema ketiga:

```
1. Tambah AppThemeMode.masculine ke enum
2. Buat masculine_colors.dart
3. Buat masculine_theme.dart (implements MiuTheme)
4. Tambah case masculine ke MiuTheme.fromMode()
5. Buat assets/animations/masculine/ dan assets/icons/masculine/
6. Tambah ARB keys baru: step1SubtitleMasculine, dll
7. Tambah _defaultKindWordsMasculineEn dan Id
8. Update theme picker UI (onboarding + profil) — tambah kartu ketiga
9. Tidak ada perubahan di widget atau logic — arsitektur sudah siap
```

---

*Miu Journal · Theme System Instructions v1.0 · 2026*
*"Same app, different feel — built for everyone."*
