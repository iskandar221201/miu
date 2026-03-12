# 🐱 Miu Journal — Project Instructions for AI Coding Agent

> **Version:** 1.0  
> **Stack:** Flutter (Dart) · Local-First · No Backend  
> **Last Updated:** 2026-03-12

---

## 1. Project Overview

**Miu** adalah aplikasi mobile journaling untuk self-grounding yang membantu pengguna membedakan emosi dari fakta. Aplikasi ini berjalan **100% offline**, semua data disimpan secara lokal di perangkat.

### Core Philosophy
- **No AI, No Cloud** — privasi total, data tidak pernah meninggalkan perangkat
- **Local-First** — semua fitur harus bisa berjalan tanpa koneksi internet
- **Clean & Modular** — setiap fitur adalah modul independen yang bisa dikembangkan terpisah

---

## 2. Tech Stack

| Layer | Package | Version (min) |
|---|---|---|
| Framework | Flutter | `>=3.19.0` |
| Language | Dart | `>=3.3.0` |
| Local DB | `hive_flutter` | `^2.0.0` |
| State Management | `flutter_riverpod` | `^2.5.0` |
| Navigation | `go_router` | `^13.0.0` |
| Animations | `lottie` | `^3.0.0` |
| Notifications | `flutter_local_notifications` | `^17.0.0` |
| Code Gen | `build_runner` + `hive_generator` | latest |
| Utils | `intl`, `uuid`, `path_provider` | latest stable |

> ⚠️ **Jangan tambahkan package baru tanpa konfirmasi.** Kalau ada kebutuhan package tambahan, tuliskan sebagai komentar `// TODO: needs package [nama]` dan laporkan.

---

## 3. Folder Structure

Ikuti struktur ini **secara ketat**. Jangan buat folder baru tanpa instruksi eksplisit.

```
lib/
├── main.dart                    # Entry point, Riverpod ProviderScope
├── app.dart                     # MaterialApp + GoRouter setup
│
├── core/
│   ├── theme/
│   │   ├── app_colors.dart      # Semua color constants
│   │   ├── app_text_styles.dart # Semua TextStyle
│   │   └── app_theme.dart       # ThemeData
│   ├── constants/
│   │   └── app_constants.dart   # String keys, durations, dll
│   ├── extensions/
│   │   ├── context_ext.dart     # BuildContext extensions
│   │   └── datetime_ext.dart    # DateTime helpers
│   └── utils/
│       └── date_utils.dart
│
├── data/
│   ├── models/
│   │   ├── journal_entry.dart       # HiveObject
│   │   ├── journal_entry.g.dart     # Generated
│   │   └── mood_type.dart           # Enum
│   └── repositories/
│       ├── journal_repository.dart  # Abstract interface
│       └── hive_journal_repository.dart  # Implementation
│
├── features/
│   ├── home/
│   │   ├── presentation/
│   │   │   ├── home_screen.dart
│   │   │   └── widgets/
│   │   │       ├── greeting_header.dart
│   │   │       ├── grounding_card.dart
│   │   │       ├── mood_calendar_strip.dart
│   │   │       └── recent_entries_list.dart
│   │   └── providers/
│   │       └── home_provider.dart
│   │
│   ├── grounding_bridge/
│   │   ├── presentation/
│   │   │   ├── grounding_bridge_screen.dart
│   │   │   ├── step1_feeling_screen.dart
│   │   │   ├── step2_fact_screen.dart
│   │   │   ├── step3_synthesis_screen.dart
│   │   │   ├── completion_screen.dart
│   │   │   └── widgets/
│   │   │       ├── progress_bar_widget.dart
│   │   │       ├── mood_picker.dart
│   │   │       ├── tag_selector.dart
│   │   │       ├── mirror_view_card.dart
│   │   │       ├── truth_check_widget.dart
│   │   │       └── reframe_input.dart
│   │   ├── providers/
│   │   │   └── grounding_provider.dart
│   │   └── models/
│   │       └── grounding_session.dart  # Temporary state, not persisted
│   │
│   ├── journal/
│   │   ├── presentation/
│   │   │   ├── journal_screen.dart
│   │   │   ├── journal_detail_screen.dart
│   │   │   └── widgets/
│   │   │       ├── entry_card.dart
│   │   │       └── search_bar_widget.dart
│   │   └── providers/
│   │       └── journal_provider.dart
│   │
│   ├── insight/
│   │   ├── presentation/
│   │   │   ├── insight_screen.dart
│   │   │   └── widgets/
│   │   │       ├── streak_card.dart
│   │   │       ├── trigger_bar_chart.dart
│   │   │       └── mood_summary_card.dart
│   │   └── providers/
│   │       └── insight_provider.dart
│   │
│   ├── profile/
│   │   ├── presentation/
│   │   │   ├── profile_screen.dart
│   │   │   └── widgets/
│   │   │       └── profile_menu_item.dart
│   │   └── providers/
│   │       └── profile_provider.dart
│   │
│   └── daily_kind_words/
│       ├── data/
│       │   ├── kind_words_content.dart       # Hardcoded default list (3 kategori)
│       │   └── kind_words_repository.dart    # Abstract interface
│       ├── data_impl/
│       │   └── hive_kind_words_repository.dart  # Simpan custom words + last shown
│       ├── models/
│       │   ├── kind_word.dart                # Model data
│       │   ├── kind_word.g.dart              # Generated
│       │   └── kind_word_category.dart       # Enum: validation, grounding, warmth
│       ├── presentation/
│       │   ├── widgets/
│       │   │   ├── kind_words_card.dart      # Card di home screen
│       │   │   └── kind_words_manage_screen.dart  # CRUD custom words
│       └── providers/
│           └── kind_words_provider.dart
│
└── shared/
    └── widgets/
        ├── miu_bottom_nav.dart      # Bottom navigation bar
        ├── miu_button.dart          # Primary & secondary buttons
        ├── miu_text_field.dart      # Styled textarea/input
        ├── miu_tag_chip.dart        # Tag pill component
        ├── miu_step_badge.dart      # Step indicator badge
        └── back_button_widget.dart
```

---

## 4. Brand & Design System

### 4.1 Colors — `app_colors.dart`

```dart
class AppColors {
  // Backgrounds
  static const Color cream       = Color(0xFFFFF8F3);
  static const Color warmWhite   = Color(0xFFFFFCFA);
  static const Color peach       = Color(0xFFFFE8DC);
  static const Color blush       = Color(0xFFFFCFBE);

  // Primary Palette
  static const Color rose        = Color(0xFFF4A99A);
  static const Color coral       = Color(0xFFE8806E);
  static const Color warmRed     = Color(0xFFC95F4E);

  // Accent
  static const Color butter      = Color(0xFFFFF3D6);
  static const Color honey       = Color(0xFFFFDC8A);
  static const Color lavender    = Color(0xFFEDE6FF);
  static const Color lavDeep     = Color(0xFFC4B0F0);
  static const Color sage        = Color(0xFFD4E8D0);
  static const Color sageDeep    = Color(0xFF8DBF87);
  static const Color sky         = Color(0xFFD6EEFF);

  // Text
  static const Color ink         = Color(0xFF3D2B26);
  static const Color inkSoft     = Color(0xFF7A5650);
  static const Color inkMuted    = Color(0xFFB8958E);
}
```

### 4.2 Typography — `app_text_styles.dart`

```dart
// Font families
// - Display/Heading: 'Nunito' weight 800
// - Body: 'Quicksand' weight 400–600
// - UI Labels: 'Nunito' weight 700

class AppTextStyles {
  static const TextStyle displayLarge = TextStyle(
    fontFamily: 'Nunito', fontWeight: FontWeight.w800,
    fontSize: 28, color: AppColors.ink, height: 1.2,
  );
  static const TextStyle displayMedium = TextStyle(
    fontFamily: 'Nunito', fontWeight: FontWeight.w800,
    fontSize: 22, color: AppColors.ink,
  );
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: 'Quicksand', fontWeight: FontWeight.w500,
    fontSize: 15, color: AppColors.inkSoft, height: 1.75,
  );
  static const TextStyle bodySmall = TextStyle(
    fontFamily: 'Quicksand', fontWeight: FontWeight.w400,
    fontSize: 13, color: AppColors.inkSoft, height: 1.7,
  );
  static const TextStyle labelBold = TextStyle(
    fontFamily: 'Nunito', fontWeight: FontWeight.w800,
    fontSize: 12, color: AppColors.inkSoft,
  );
  static const TextStyle caption = TextStyle(
    fontFamily: 'Nunito', fontWeight: FontWeight.w700,
    fontSize: 10, color: AppColors.inkMuted, letterSpacing: 0.8,
  );
}
```

### 4.3 Spacing & Radius

```dart
class AppSpacing {
  static const double xs  = 4;
  static const double sm  = 8;
  static const double md  = 16;
  static const double lg  = 20;
  static const double xl  = 28;
  static const double xxl = 40;
}

class AppRadius {
  static const double pill  = 999;
  static const double card  = 24;
  static const double chip  = 16;
  static const double small = 12;
}
```

---

## 5. Data Model

### 5.1 JournalEntry (Hive Model)

```dart
@HiveType(typeId: 0)
class JournalEntry extends HiveObject {
  @HiveField(0) late String id;               // UUID v4
  @HiveField(1) late DateTime createdAt;
  @HiveField(2) late String feelingText;       // Step 1
  @HiveField(3) late String factText;          // Step 2
  @HiveField(4) String? reframeText;           // Step 3
  @HiveField(5) late MoodType mood;            // Enum
  @HiveField(6) late List<String> tags;        // max 3 items
  @HiveField(7) String? truthCheckAnswer;      // 'yes' | 'partly' | 'no'
  @HiveField(8) String? microPoetry;           // Optional
  @HiveField(9) late bool isComplete;
}
```

### 5.2 MoodType Enum

```dart
@HiveType(typeId: 1)
enum MoodType {
  @HiveField(0) anxious,
  @HiveField(1) sad,
  @HiveField(2) angry,
  @HiveField(3) empty,
  @HiveField(4) worried,
  @HiveField(5) tired,
  @HiveField(6) calm,
  @HiveField(7) happy,
}
```

### 5.3 KindWord (Hive Model)

```dart
@HiveType(typeId: 2)
class KindWord extends HiveObject {
  @HiveField(0) late String id;                  // UUID v4
  @HiveField(1) late String text;                // Isi kata-kata
  @HiveField(2) late KindWordCategory category;  // Enum
  @HiveField(3) late bool isDefault;             // true = bawaan app, false = buatan user
  @HiveField(4) late DateTime createdAt;
}

@HiveType(typeId: 3)
enum KindWordCategory {
  @HiveField(0) validation,   // ✨ Validasi & Ketenangan
  @HiveField(1) grounding,    // ⚓ Grounding (Realita)
  @HiveField(2) warmth,       // 🐱 Sapaan Hangat
}
```

**Daily State** — disimpan di Hive box `settings` sebagai plain key-value:

```dart
// Key constants (di app_constants.dart)
const String kLastShownWordId   = 'last_shown_word_id';
const String kLastShownDate     = 'last_shown_date';      // format: yyyy-MM-dd
const String kKindWordsNotifOn  = 'kind_words_notif_on';
const String kKindWordsNotifHour = 'kind_words_notif_hour'; // int, default: 8
```

**Rotation Logic:**
- Saat app dibuka, cek `kLastShownDate` vs tanggal hari ini
- Jika beda hari → pilih kata baru secara random dari seluruh list (default + custom)
- Jika sama hari → tampilkan kata yang sama (`kLastShownWordId`)
- Penggantian tidak terjadi real-time tengah malam, tapi saat **pertama kali app dibuka** di hari baru

### 5.4 Repository Interface

```dart
abstract class JournalRepository {
  Future<List<JournalEntry>> getAllEntries();
  Future<JournalEntry?> getEntryById(String id);
  Future<void> saveEntry(JournalEntry entry);
  Future<void> deleteEntry(String id);
  Stream<List<JournalEntry>> watchAllEntries();
}

abstract class KindWordsRepository {
  /// Ambil kata untuk hari ini (cek cache, ganti jika hari baru)
  Future<KindWord> getTodayWord();

  /// Semua kata custom buatan user
  Future<List<KindWord>> getCustomWords();

  /// Tambah kata custom baru
  Future<void> addCustomWord(KindWord word);

  /// Hapus kata custom (hanya boleh hapus isDefault == false)
  Future<void> deleteCustomWord(String id);

  /// Simpan preferensi notifikasi
  Future<void> saveNotifPreference({required bool isOn, required int hour});

  /// Baca preferensi notifikasi
  Future<({bool isOn, int hour})> getNotifPreference();
}
```

---

## 6. State Management (Riverpod)

### Konvensi Naming Provider

| Tipe | Suffix | Contoh |
|---|---|---|
| Data list | `ListProvider` | `journalListProvider` |
| Single item | `DetailProvider` | `journalDetailProvider` |
| Form/session state | `NotifierProvider` | `groundingSessionNotifier` |
| Computed/derived | `Provider` | `streakCountProvider` |

### Grounding Session (contoh)

```dart
// grounding_provider.dart
@riverpod
class GroundingSession extends _$GroundingSession {
  @override
  GroundingSessionState build() => GroundingSessionState.empty();

  void setFeeling(String text, MoodType mood) => ...
  void setFact(String text, List<String> tags) => ...
  void setTruthCheck(String answer) => ...
  void setReframe(String text) => ...
  Future<void> saveAndComplete() => ...
  void reset() => state = GroundingSessionState.empty();
}
```

**Daily Kind Words Provider:**

```dart
// kind_words_provider.dart

// Provider untuk kata hari ini
@riverpod
Future<KindWord> todayKindWord(TodayKindWordRef ref) async {
  final repo = ref.watch(kindWordsRepositoryProvider);
  return repo.getTodayWord();
}

// Provider untuk semua kata custom user
@riverpod
Future<List<KindWord>> customKindWords(CustomKindWordsRef ref) async {
  final repo = ref.watch(kindWordsRepositoryProvider);
  return repo.getCustomWords();
}

// Notifier untuk CRUD custom words + notif prefs
@riverpod
class KindWordsManager extends _$KindWordsManager {
  @override
  Future<KindWordsManagerState> build() async { ... }

  Future<void> addWord(String text, KindWordCategory category) => ...
  Future<void> deleteWord(String id) => ...
  Future<void> toggleNotification(bool isOn) => ...
  Future<void> setNotificationHour(int hour) => ...
}
```
```

---

## 7. Navigation (GoRouter)

```dart
// Routes
const String homeRoute        = '/';
const String groundingRoute   = '/grounding';
const String step1Route       = '/grounding/step1';
const String step2Route       = '/grounding/step2';
const String step3Route       = '/grounding/step3';
const String completionRoute  = '/grounding/done';
const String journalRoute     = '/journal';
const String journalDetail    = '/journal/:id';
const String insightRoute     = '/insight';
const String profileRoute     = '/profile';
const String kindWordsManageRoute = '/profile/kind-words'; // sub-route dari profile
```

- Bottom nav tabs (home, journal, insight, profile) menggunakan `ShellRoute`
- Grounding flow (step1→2→3→done) adalah sub-route di luar shell
- Gunakan `context.push()` untuk forward, `context.pop()` untuk back
- Grounding session **di-reset** saat user keluar dari flow

---

## 8. Screen-by-Screen Specifications

### 8.1 Home Screen
- Greeting header dengan nama user + tanggal
- **Daily Kind Words card** — posisi tepat di bawah greeting, sebelum Grounding card
- Grounding Bridge card (tap → navigasi ke `/grounding/step1`)
- Mood calendar strip (7 hari) — baca dari `journalListProvider`
- Recent entries list (maks 3 item terbaru)

### 8.2 Step 1 — Feeling Layer
- Progress bar (3 dots, dot 1 active)
- Mood picker horizontal scroll (6 opsi)
- Free-text area untuk curhat
- CTA button → navigasi ke step 2

### 8.3 Step 2 — Fact Bridge
- Progress bar (dot 1 done, dot 2 active)
- Readonly recap kartu feeling dari step 1
- Text area untuk fakta objektif
- Tag selector (max 3, toggle)
- CTA button → navigasi ke step 3

### 8.4 Step 3 — Clarity Synthesis
- Progress bar (dot 1-2 done, dot 3 active)
- Mirror View: feeling vs fact side-by-side card
- Truth Check: 3 opsi pill (ya banget / sebagian / nggak terlalu)
- Reframe text input
- Primary CTA: simpan → completion screen
- Secondary CTA: tambah micro-poetry (optional input muncul di bawah)

### 8.5 Completion Screen
- Full-screen gradient background (peach → lavender)
- Celebration animation (Lottie atau AnimatedScale widget)
- Pesan selamat + nama user
- Streak pill
- Tombol kembali ke home

### 8.6 Journal Screen
- Search bar (filter by text)
- List semua entry, dikelompokkan per bulan
- Tap entry → detail screen

### 8.7 Insight Screen
- Streak card
- Bar chart pemicu (berdasarkan tag frequency)
- Mood summary card (mood terbanyak minggu ini)
- **Semua data dihitung dari local entries — tidak ada API call**

### 8.8 Profile Screen
- Avatar + nama + stats
- Menu: edit profil, privasi & keamanan, pengingat harian, **kelola kind words**, tema

### 8.9 Daily Kind Words — Spesifikasi Lengkap

**Card di Home Screen (`kind_words_card.dart`)**
- Background: gradient `butter → lavender` (warm & soft)
- Badge kategori kecil di pojok kiri atas (✨ / ⚓ / 🐱) sesuai `KindWordCategory`
- Teks kata-kata ditampilkan dengan `AppTextStyles.bodyLarge` italic
- Tidak ada tombol — card bersifat read-only
- Tap card → tidak melakukan apa-apa (cukup display)
- Sumber data: `ref.watch(todayKindWordProvider)`

**Kelola Kind Words Screen (`kind_words_manage_screen.dart`)**
- Diakses dari Profile → "Kelola Kind Words"
- Tiga tab: ✨ Validasi / ⚓ Grounding / 🐱 Sapaan
- Setiap tab menampilkan list kata (default tidak bisa dihapus, ditandai badge "bawaan")
- Tombol `+` di bawah untuk tambah kata baru (dialog/bottom sheet sederhana)
- Kata custom bisa diswipe untuk dihapus (`Dismissible`)

**Notifikasi Harian**
- Diaktifkan dari Profile → "Pengingat Harian"
- Gunakan package `flutter_local_notifications` — **perlu ditambahkan ke pubspec.yaml**
- Notif berisi kata random dari list (bukan harus sama dengan yang di home)
- Default: **off**, jam default jika diaktifkan: **08:00**
- Simpan preferensi ke Hive box `settings` dengan key `kKindWordsNotifOn` dan `kKindWordsNotifHour`

**Konten Default (`kind_words_content.dart`)**

```dart
// Ini adalah source of truth untuk kata-kata bawaan.
// Format: (id, category, text)
// ID menggunakan prefix tetap agar tidak bentrok dengan UUID custom words.
// Prefix: 'default_v_' untuk validation, 'default_g_' untuk grounding, 'default_w_' untuk warmth

const List<({String id, KindWordCategory category, String text})> kDefaultKindWords = [
  // ✨ VALIDASI & KETENANGAN
  (id: 'default_v_01', category: KindWordCategory.validation,
   text: 'Nggak apa-apa kalau hari ini kamu cuma bisa bertahan. Itu udah cukup kok. 🤍'),
  (id: 'default_v_02', category: KindWordCategory.validation,
   text: 'Perasaan kamu valid, nggak perlu buru-buru buat ngerasa "oke" lagi.'),
  (id: 'default_v_03', category: KindWordCategory.validation,
   text: 'Miu di sini buat dengerin, nggak usah rapi-rapi kalau mau cerita ya.'),
  (id: 'default_v_04', category: KindWordCategory.validation,
   text: 'Napas dulu sebentar yuk, dunia bisa nunggu kamu kok.'),
  (id: 'default_v_05', category: KindWordCategory.validation,
   text: 'Kalau hari ini terasa berat, inget ya — Miu nggak bakal nge-judge kamu.'),

  // ⚓ GROUNDING (REALITA)
  (id: 'default_g_01', category: KindWordCategory.grounding,
   text: 'Satu langkah kecil hari ini tetaplah sebuah kemajuan. Bangga sama kamu!'),
  (id: 'default_g_02', category: KindWordCategory.grounding,
   text: 'Apapun yang kamu pikirkan, ingat kalau kamu lebih besar dari pikiranmu sendiri.'),
  (id: 'default_g_03', category: KindWordCategory.grounding,
   text: 'Coba rasain pijakan kaki kamu sekarang... kamu aman di sini.'),
  (id: 'default_g_04', category: KindWordCategory.grounding,
   text: 'Nggak semua yang kamu pikirkan itu fakta. Yuk, kita urai pelan-pelan.'),
  (id: 'default_g_05', category: KindWordCategory.grounding,
   text: 'Tulis satu kalimat yang lebih baik hati ke dirimu sendiri hari ini.'),

  // 🐱 SAPAAN HANGAT
  (id: 'default_w_01', category: KindWordCategory.warmth,
   text: 'Haii! Seneng banget bisa nemenin kamu lagi hari ini. 🌸'),
  (id: 'default_w_02', category: KindWordCategory.warmth,
   text: 'Miu selalu di sini, kapanpun kamu butuh tempat buat jujur sama diri sendiri.'),
  (id: 'default_w_03', category: KindWordCategory.warmth,
   text: 'Jangan lupa minum ya, tubuh kamu juga butuh perhatian kayak pikiran kamu. ✨'),
  (id: 'default_w_04', category: KindWordCategory.warmth,
   text: 'Istirahat sejenak nggak bakal bikin kamu tertinggal kok, janji deh.'),
  (id: 'default_w_05', category: KindWordCategory.warmth,
   text: 'Kamu udah hebat banget hari ini, terima kasih ya udah bertahan. 🤍'),
];
```

---

## 9. Coding Standards

### 9.1 General Rules

```dart
// ✅ BENAR — widget kecil, single responsibility
class MoodPickerChip extends StatelessWidget {
  const MoodPickerChip({
    super.key,
    required this.mood,
    required this.isSelected,
    required this.onTap,
  });
  ...
}

// ❌ SALAH — semua logika dalam satu widget besar
class Step1Screen extends StatefulWidget {
  // 400 baris dengan mood picker, text field, navigation logic semua di sini
}
```

### 9.2 Widget Rules

- **Maksimal 150 baris per file widget.** Lebih dari itu, extract ke sub-widget.
- Semua widget yang dipakai >1x harus masuk ke `shared/widgets/`
- Gunakan `const` constructor di mana pun memungkinkan
- Jangan taruh business logic di dalam widget — gunakan provider/notifier

### 9.3 Async & Error Handling

```dart
// ✅ Selalu handle loading dan error state
final entriesAsync = ref.watch(journalListProvider);
return entriesAsync.when(
  data: (entries) => EntriesList(entries: entries),
  loading: () => const MiuLoadingIndicator(),
  error: (e, _) => const MiuErrorWidget(),
);
```

### 9.4 Hive Best Practices

- Selalu `await Hive.openBox()` di `main.dart` sebelum `runApp()`
- Gunakan typed box: `Hive.box<JournalEntry>('entries')`
- Jangan akses Hive langsung dari widget — wajib lewat repository

### 9.5 Lottie Animation

```dart
// Gunakan untuk: completion screen, loading state, breathing guide
Lottie.asset(
  'assets/animations/celebrate.json',
  width: 120, height: 120,
  repeat: false,  // untuk one-shot animations
)
```

---

## 10. Assets

```
assets/
├── fonts/
│   ├── Nunito-ExtraBold.ttf
│   ├── Nunito-Bold.ttf
│   ├── Nunito-Regular.ttf
│   ├── Quicksand-Medium.ttf
│   └── Quicksand-Regular.ttf
├── animations/
│   ├── celebrate.json      # Completion screen
│   ├── loading.json        # Loading state
│   └── breathing.json      # Breathing guide
└── icons/
    ├── nav_home.svg
    ├── nav_journal.svg
    ├── nav_insight.svg
    └── nav_profile.svg
```

Daftarkan di `pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/animations/
    - assets/icons/
  fonts:
    - family: Nunito
      fonts:
        - asset: assets/fonts/Nunito-ExtraBold.ttf
          weight: 800
        - asset: assets/fonts/Nunito-Bold.ttf
          weight: 700
        - asset: assets/fonts/Nunito-Regular.ttf
          weight: 400
    - family: Quicksand
      fonts:
        - asset: assets/fonts/Quicksand-Medium.ttf
          weight: 500
        - asset: assets/fonts/Quicksand-Regular.ttf
          weight: 400
```

---

## 11. Hive Initialization (main.dart)

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final appDocDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocDir.path);

  Hive.registerAdapter(JournalEntryAdapter());
  Hive.registerAdapter(MoodTypeAdapter());
  Hive.registerAdapter(KindWordAdapter());
  Hive.registerAdapter(KindWordCategoryAdapter());

  await Hive.openBox<JournalEntry>('entries');
  await Hive.openBox<KindWord>('kind_words');
  await Hive.openBox('settings');  // generic box untuk key-value prefs

  runApp(const ProviderScope(child: MiuApp()));
}
```

---

## 12. Testing Expectations

Setiap fitur **wajib** disertai:

| Tipe | Target Coverage |
|---|---|
| Unit test (repository) | semua method |
| Unit test (provider/notifier) | semua state transitions |
| Widget test | semua shared widgets |
| Integration test | grounding flow end-to-end |

File test mengikuti mirror structure:
```
test/
├── data/repositories/hive_journal_repository_test.dart
├── features/grounding_bridge/providers/grounding_provider_test.dart
└── shared/widgets/miu_button_test.dart
```

---

## 13. Do's and Don'ts

### ✅ DO
- Buat widget sekecil dan se-focused mungkin
- Gunakan `const` di mana pun bisa
- Semua magic string/number → constants
- Semua warna → `AppColors`
- Semua TextStyle → `AppTextStyles`
- Tulis komentar untuk logic yang tidak obvious

### ❌ DON'T
- Jangan buat API call ke mana pun — ini aplikasi offline
- Jangan gunakan `setState` di luar widget sederhana — gunakan Riverpod
- Jangan hardcode warna hex di dalam widget
- Jangan buat file >150 baris tanpa alasan kuat
- Jangan import package yang tidak ada di `pubspec.yaml`
- Jangan skip `const` constructor
- Jangan taruh lebih dari 1 class per file (kecuali tiny helper class)

---

## 14. Feature Build Order (Prioritas MVP)

Build dalam urutan ini:

1. `core/theme/` — design system dulu sebelum UI apapun
2. `data/models/` + `data/repositories/` — data layer (termasuk KindWord model)
3. `shared/widgets/` — komponen reusable
4. `features/home/` — shell & bottom nav
5. `features/grounding_bridge/` — **core feature, paling penting**
6. `features/daily_kind_words/` — kind words card, manage screen, notif
7. `features/journal/` — list & detail
8. `features/insight/` — statistik
9. `features/profile/` — settings + entry point ke kind words manage

---

*Miu Journal · Flutter Project Instructions v1.1 · 2026*
