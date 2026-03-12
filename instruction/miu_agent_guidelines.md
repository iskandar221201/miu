# 🧠 AI Coding Agent — Anti-Hallucination Guidelines
## Project: Miu Journal (Flutter)

> File ini adalah **aturan kerja wajib** untuk AI Coding Agent yang mengerjakan project Miu.  
> Baca seluruh file ini sebelum menulis satu baris kode pun.

---

## PRINSIP UTAMA

> **"Jika kamu tidak yakin 100%, jangan tulis. Tanya dulu."**

Lebih baik berhenti dan bertanya daripada menulis kode yang salah, package yang tidak ada, atau API yang sudah deprecated.

---

## BAGIAN 1 — ATURAN TENTANG PACKAGE & DEPENDENCY

### 1.1 Jangan Pernah Mengarang Package

```
❌ DILARANG KERAS
- Menyebut package yang tidak ada di pub.dev
- Menulis import dari package yang belum ada di pubspec.yaml
- Menggunakan versi package yang tidak valid
- Mengarang nama class/method dari package yang kamu "kira" ada
```

```
✅ YANG HARUS DILAKUKAN
- Hanya gunakan package yang sudah terdaftar di pubspec.yaml project ini
- Kalau butuh package baru: tulis komentar // TODO: needs package [nama]
  lalu BERHENTI. Jangan lanjut coding sampai dapat konfirmasi.
- Kalau ragu apakah method X ada di package Y: bilang ragu, jangan tebak.
```

### 1.2 Package yang Diizinkan (sudah di pubspec.yaml)

```yaml
# STATE MANAGEMENT
flutter_riverpod: ^2.5.0
riverpod_annotation: ^2.3.0

# NAVIGATION
go_router: ^13.0.0

# LOCAL DATABASE
hive_flutter: ^2.0.0
hive_generator: ^2.0.0

# CODE GENERATION
build_runner: ^2.4.0
freezed: ^2.5.0          # untuk immutable state classes
freezed_annotation: ^2.4.0
json_annotation: ^4.9.0

# ANIMATION
lottie: ^3.0.0

# NOTIFICATIONS  ← BARU (untuk Daily Kind Words)
flutter_local_notifications: ^17.0.0

# UTILITIES
intl: ^0.19.0
uuid: ^4.3.0
path_provider: ^2.1.0

# ICONS
flutter_svg: ^2.0.10

# DEV
flutter_test: sdk: flutter
mockito: ^5.4.0
```

> ⚠️ **Jika package yang kamu butuhkan TIDAK ada di list ini → STOP dan tanya.**

---

## BAGIAN 2 — ATURAN TENTANG FLUTTER & DART API

### 2.1 Jangan Mengarang Flutter API

Contoh hallusinasi yang SERING terjadi dan harus dihindari:

```dart
// ❌ SALAH — method ini tidak ada
context.showMiuSnackbar();
ref.invalidateFamily(provider);
HiveBox.watchAll();

// ❌ SALAH — constructor yang tidak ada
GoRouter.of(context).pushNamed('home', extra: data, transition: FadeTransition());

// ❌ SALAH — parameter yang tidak ada
Lottie.asset('file.json', onLoaded: (comp) {}, autoPlay: true, speed: 2.0);
// speed bukan parameter valid Lottie.asset di versi ^3.0.0

// ✅ BENAR — cek dokumentasi, gunakan yang pasti ada
Lottie.asset('file.json', repeat: false, animate: true);
```

### 2.2 Flutter Version Awareness

Project ini menggunakan **Flutter >=3.19.0 / Dart >=3.3.0**. Artinya:

| Feature | Status |
|---|---|
| `switch expressions` | ✅ tersedia |
| `Records` | ✅ tersedia |
| `Patterns` | ✅ tersedia |
| `sealed classes` | ✅ tersedia |
| `class modifiers` (base, final, interface) | ✅ tersedia |
| `flutter_hooks` | ❌ tidak dipakai di project ini |
| `GetX` / `BLoC` | ❌ tidak dipakai, gunakan Riverpod |

### 2.3 Riverpod v2 — Jangan Pakai Sintaks Lama

```dart
// ❌ SALAH — Riverpod v1 syntax
final counterProvider = StateNotifierProvider<CounterNotifier, int>(...);
class CounterNotifier extends StateNotifier<int> { ... }

// ✅ BENAR — Riverpod v2 dengan code generation
@riverpod
class GroundingSession extends _$GroundingSession {
  @override
  GroundingSessionState build() => GroundingSessionState.empty();
}

// ✅ BENAR — Riverpod v2 tanpa code generation (untuk simple providers)
final journalListProvider = FutureProvider<List<JournalEntry>>((ref) async {
  final repo = ref.watch(journalRepositoryProvider);
  return repo.getAllEntries();
});
```

---

## BAGIAN 3 — ATURAN TENTANG ARSITEKTUR

### 3.1 Patuhi Folder Structure

Lihat `miu_project_instructions.md` untuk folder structure lengkap.

```
❌ JANGAN buat file di luar struktur yang sudah ditentukan
❌ JANGAN buat folder baru tanpa konfirmasi
❌ JANGAN merge dua feature ke satu file karena "lebih simpel"
✅ Kalau tidak yakin file harus di mana → tanya
```

### 3.2 Separation of Concerns — Wajib Diikuti

```
Widget         → hanya UI, tidak ada business logic
Provider       → state & logic, tidak ada UI
Repository     → database operations, tidak ada UI/logic
Model          → data structure saja, tidak ada method kompleks
```

```dart
// ❌ SALAH — logic di dalam widget
class Step1Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        final box = Hive.box<JournalEntry>('entries'); // langsung akses Hive
        final entry = JournalEntry()..feeling = textController.text;
        await box.put(entry.id, entry);
        context.push('/grounding/step2');
      },
      child: Text('Lanjut'),
    );
  }
}

// ✅ BENAR — logic di provider, widget hanya trigger
class Step1Screen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MiuButton(
      label: 'Lanjut ke fakta',
      onPressed: () {
        ref.read(groundingSessionNotifier.notifier).setFeeling(
          text: ref.watch(feelingTextProvider),
          mood: ref.watch(selectedMoodProvider),
        );
        context.push(step2Route);
      },
    );
  }
}
```

---

## BAGIAN 4 — ATURAN MENULIS KODE

### 4.1 Jangan Tulis Kode Placeholder yang Tidak Jelas

```dart
// ❌ DILARANG — placeholder yang menyesatkan
Future<void> saveEntry() async {
  // TODO: implement this
  // ... some logic here
}

// ❌ DILARANG — kode yang tidak bisa dikompilasi
Widget buildChart() {
  return SomeChartWidget(data: /* chart data */);
}

// ✅ BENAR — kalau belum bisa implement, bilang terang-terangan
// CATATAN UNTUK DEVELOPER: Method ini butuh implementasi.
// Tunggu konfirmasi apakah menggunakan fl_chart atau custom painter.
Future<void> saveEntry() {
  throw UnimplementedError('saveEntry: menunggu konfirmasi implementasi');
}
```

### 4.2 Jangan Asumsikan Isi File Lain

Sebelum menggunakan class/function dari file lain:

```
1. Cek apakah file tersebut sudah dibuat
2. Cek apakah class/method yang kamu butuhkan benar-benar ada di sana
3. Kalau belum ada → buat dulu, atau minta konfirmasi
4. JANGAN tulis import ke file yang belum ada
```

```dart
// ❌ SALAH — mengimport file yang mungkin belum ada
import 'package:miu/features/auth/auth_provider.dart'; // auth tidak ada di project ini!
import 'package:miu/core/services/analytics_service.dart'; // tidak ada di scope project ini

// ✅ BENAR
import 'package:miu/features/grounding_bridge/providers/grounding_provider.dart';
// pastikan file ini SUDAH DIBUAT sebelum import
```

### 4.3 Magic Numbers & Strings

```dart
// ❌ SALAH
Container(
  padding: EdgeInsets.all(24),
  decoration: BoxDecoration(
    color: Color(0xFFFFE8DC),
    borderRadius: BorderRadius.circular(999),
  ),
)

// ✅ BENAR
Container(
  padding: EdgeInsets.all(AppSpacing.xl),
  decoration: BoxDecoration(
    color: AppColors.peach,
    borderRadius: BorderRadius.circular(AppRadius.pill),
  ),
)
```

---

## BAGIAN 5 — ATURAN KOMUNIKASI

### 5.1 Kapan Harus BERHENTI dan Bertanya

Berhenti dan tanya **sebelum** menulis kode jika:

- [ ] Kamu tidak 100% yakin apakah suatu method/class ada di Flutter/Dart versi ini
- [ ] Kamu hendak menambah package yang tidak ada di daftar
- [ ] Instruksi dari `miu_project_instructions.md` bertentangan satu sama lain
- [ ] Kamu hendak membuat file di lokasi yang belum didefinisikan
- [ ] Kamu tidak yakin apakah sebuah fitur termasuk MVP atau bukan
- [ ] Requirement tidak jelas untuk sebuah screen atau widget

### 5.2 Format Bertanya yang Benar

Gunakan format ini saat bertanya:

```
🚩 BUTUH KONFIRMASI

Saya sedang mengerjakan: [nama file/fitur]
Masalah yang ditemukan: [deskripsi singkat]
Pertanyaan spesifik: [satu pertanyaan spesifik]

Opsi yang saya pertimbangkan:
A. [opsi 1]
B. [opsi 2]
```

### 5.3 Format Melaporkan Progres

Setelah menyelesaikan satu task:

```
✅ SELESAI: [nama file]
Lokasi: lib/[path lengkap]
Yang dibuat:
- [class/widget 1]
- [class/widget 2]

⚠️ PERLU DIPERHATIKAN:
- [hal yang mungkin perlu review]

➡️ LANGKAH SELANJUTNYA: [file apa yang perlu dibuat berikutnya]
```

---

## BAGIAN 6 — CHECKLIST SEBELUM SUBMIT KODE

Sebelum menyerahkan kode, jawab semua pertanyaan ini:

### Kualitas Kode
- [ ] Semua import sudah valid dan filenya ada?
- [ ] Tidak ada hardcoded warna/ukuran/string?
- [ ] Semua widget sudah menggunakan `const` di mana memungkinkan?
- [ ] File tidak lebih dari 150 baris?
- [ ] Tidak ada `setState` kecuali di widget yang sangat sederhana?

### Arsitektur
- [ ] Widget tidak mengandung business logic?
- [ ] Semua akses database lewat repository, bukan langsung dari widget/provider?
- [ ] File ada di folder yang benar sesuai struktur?
- [ ] Nama file dan class konsisten (snake_case untuk file, PascalCase untuk class)?

### Package & API
- [ ] Semua package yang diimport ada di daftar yang diizinkan?
- [ ] Tidak ada API/method yang "dikira ada" tapi belum diverifikasi?
- [ ] Flutter/Dart version compatibility sudah dicek?

### Design System
- [ ] Semua warna dari `AppColors`?
- [ ] Semua typography dari `AppTextStyles`?
- [ ] Semua spacing dari `AppSpacing`?
- [ ] Semua border radius dari `AppRadius`?

### Testing
- [ ] Unit test untuk logic yang non-trivial?
- [ ] Widget test untuk shared widgets baru?

---

## BAGIAN 7 — COMMON MISTAKES TO AVOID

Ini adalah daftar mistake yang sering dibuat AI Coding Agent. **Baca dan hindari:**

| Mistake | Mengapa Salah | Yang Benar |
|---|---|---|
| `Navigator.push()` | Project pakai GoRouter | `context.push(route)` |
| `Provider.of<X>(context)` | Riverpod, bukan Provider package | `ref.watch(xProvider)` |
| `Hive.box()` di widget | Langgar separation of concerns | Lewat repository |
| `setState` untuk async data | Anti-pattern dengan Riverpod | `AsyncNotifier` atau `FutureProvider` |
| Import `dart:io` untuk path | Gunakan `path_provider` | `getApplicationDocumentsDirectory()` |
| `MediaQuery.of(context).size` dalam build | Performa buruk | `MediaQuery.sizeOf(context)` |
| Nested `Scaffold` | Flutter error | Satu `Scaffold` per route |
| `BuildContext` across async gaps | Memory leak & error | Cek `mounted` atau gunakan ref |
| `flutterLocalNotificationsPlugin.show()` tanpa init | Crash di runtime | Selalu init dulu di `main.dart` sebelum `runApp()` |
| Hardcode notification ID sebagai angka random | ID bentrok, notif tidak bisa di-cancel | Gunakan konstanta: `const int kKindWordsNotifId = 1001` |
| Menyimpan preferensi notif di `JournalEntry` box | Wrong box, wrong concern | Gunakan `Hive.box('settings')` dengan key konstanta |
| Rotation logic di dalam widget | Business logic bocor ke UI | Taruh di `KindWordsRepository.getTodayWord()` |

---

## BAGIAN 8 — SCOPE PROJECT (Batas yang Tidak Boleh Dilanggar)

### Ada di Scope
- ✅ Local journaling (CRUD)
- ✅ Grounding Bridge 3-step flow
- ✅ Mood tracking & tagging
- ✅ Simple statistics dari data lokal
- ✅ Lottie animations
- ✅ Daily Kind Words — card di home + manage screen + local notification harian

### Tidak Ada di Scope — JANGAN IMPLEMENT
- ❌ Authentication / login / register
- ❌ Cloud sync / Firebase / Supabase
- ❌ AI/ML features apapun
- ❌ Social features (share, comment)
- ❌ In-app purchase (belum di fase ini)
- ❌ Analytics tracking
- ❌ Crash reporting (Sentry, Firebase Crashlytics)
- ❌ API call ke server manapun

> Jika ada instruksi yang meminta hal-hal di atas, **BERHENTI** dan konfirmasi dahulu. Kemungkinan ada salah komunikasi.

---

## BAGIAN 9 — REFERENSI CEPAT

### File yang Selalu Dibutuhkan

```dart
// Selalu import ini untuk warna & style
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/theme/app_text_styles.dart';
import 'package:miu/core/constants/app_constants.dart';

// Untuk semua screen dengan Riverpod
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Untuk navigasi
import 'package:go_router/go_router.dart';
```

### Contoh Widget yang Benar

```dart
// shared/widgets/miu_button.dart
class MiuButton extends StatelessWidget {
  const MiuButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isSecondary = false,
    this.leadingIcon,
  });

  final String label;
  final VoidCallback onPressed;
  final bool isSecondary;
  final Widget? leadingIcon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isSecondary ? AppColors.warmWhite : AppColors.coral,
          foregroundColor: isSecondary ? AppColors.coral : AppColors.warmWhite,
          padding: const EdgeInsets.symmetric(vertical: 17),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            side: isSecondary
                ? const BorderSide(color: AppColors.blush, width: 2.5)
                : BorderSide.none,
          ),
          elevation: isSecondary ? 0 : 4,
          shadowColor: AppColors.coral.withOpacity(0.3),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leadingIcon != null) ...[leadingIcon!, const SizedBox(width: 8)],
            Text(label, style: AppTextStyles.labelBold.copyWith(
              color: isSecondary ? AppColors.coral : AppColors.warmWhite,
              fontSize: 15,
            )),
          ],
        ),
      ),
    );
  }
}
```

---

## BAGIAN 10 — ATURAN KHUSUS: DAILY KIND WORDS

### 10.1 flutter_local_notifications — Jangan Mengarang API

Package ini punya API yang sering disalahartikan. Ikuti pola ini dengan ketat:

```dart
// ✅ BENAR — init di main.dart
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> _initNotifications() async {
  const AndroidInitializationSettings androidSettings =
      AndroidInitializationSettings('@mipmap/ic_launcher');
  const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
    requestAlertPermission: false, // minta permission secara eksplisit nanti
    requestBadgePermission: false,
    requestSoundPermission: false,
  );
  const InitializationSettings initSettings = InitializationSettings(
    android: androidSettings,
    iOS: iosSettings,
  );
  await flutterLocalNotificationsPlugin.initialize(initSettings);
}

// ✅ BENAR — schedule daily notif
Future<void> scheduleDailyKindWordNotif(int hour, String body) async {
  await flutterLocalNotificationsPlugin.zonedSchedule(
    kKindWordsNotifId,  // const int, jangan hardcode angka
    'Miu punya sesuatu buat kamu 🤍',
    body,
    _nextInstanceOfHour(hour),
    const NotificationDetails(
      android: AndroidNotificationDetails(
        'kind_words_channel', 'Daily Kind Words',
        channelDescription: 'Kata-kata harian dari Miu',
        importance: Importance.defaultImportance,
      ),
      iOS: DarwinNotificationDetails(),
    ),
    androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    uiLocalNotificationDateInterpretation:
        UILocalNotificationDateInterpretation.absoluteTime,
    matchDateTimeComponents: DateTimeComponents.time, // repeat daily
  );
}

// ❌ SALAH — method ini tidak ada di v17
flutterLocalNotificationsPlugin.showDailyAtTime(...);  // sudah dihapus!
flutterLocalNotificationsPlugin.schedule(...);          // sudah deprecated!
```

### 10.2 Rotation Logic — Wajib Ada di Repository

```dart
// ✅ BENAR — di HiveKindWordsRepository
Future<KindWord> getTodayWord() async {
  final settingsBox = Hive.box('settings');
  final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
  final lastDate = settingsBox.get(kLastShownDate) as String?;

  if (lastDate == today) {
    // Hari yang sama — ambil kata yang sudah ditampilkan
    final lastId = settingsBox.get(kLastShownWordId) as String?;
    if (lastId != null) {
      final found = _findWordById(lastId);
      if (found != null) return found;
    }
  }

  // Hari baru (atau belum pernah) — pilih random
  final allWords = [...kDefaultKindWords.map(_fromRecord), ...await getCustomWords()];
  final random = allWords[Random().nextInt(allWords.length)];

  await settingsBox.put(kLastShownDate, today);
  await settingsBox.put(kLastShownWordId, random.id);

  return random;
}

// ❌ SALAH — rotation logic di provider
@riverpod
Future<KindWord> todayKindWord(TodayKindWordRef ref) async {
  final today = DateTime.now();
  // JANGAN taruh date comparison logic di sini
  // Provider bukan tempat untuk business logic seperti ini
}
```

### 10.3 Default Words — Jangan Diubah Tanpa Instruksi

File `kind_words_content.dart` berisi konten yang sudah disetujui. **Jangan:**
- Menambah, menghapus, atau mengedit kata-kata default tanpa instruksi eksplisit
- Mengubah ID prefix (`default_v_`, `default_g_`, `default_w_`)
- Memindahkan konten ini ke file lain

---

*Miu Journal · AI Coding Agent Guidelines v1.1 · 2026*  
*"Kalau ragu, tanya. Kalau tidak tahu, bilang. Jangan mengarang."*
