# 🔧 AI Coding Agent — Workflow Guidelines
## Project: Miu Journal (Flutter)
### Feature Development & Debugging

> File ini adalah panduan kerja untuk dua skenario utama:
> **A) Menambahkan fitur baru** dan **B) Debug & fix bug**.
>
> Baca file ini **bersama** dengan:
> - `miu_project_instructions.md` — arsitektur & spesifikasi
> - `miu_agent_guidelines.md` — aturan anti-hallusinasi

---

## 🔴 ATURAN KRITIS (WAJIB, tidak boleh dilanggar)

Sebelum masuk ke workflow, ini adalah hal-hal yang **selalu berlaku** di kedua skenario:

1. **Jangan modifikasi file yang tidak diminta.** Kalau fix bug di `step2_fact_screen.dart`, jangan sekalian "merapikan" `step1_feeling_screen.dart` tanpa izin.
2. **Jangan mengubah data model (HiveObject) tanpa konfirmasi.** Menambah/mengubah `@HiveField` bisa corrupt data user yang sudah ada.
3. **Jangan bump versi package** kecuali diminta secara eksplisit.
4. **Jangan hapus atau rename file** — selalu tanya dulu, ini bisa break imports di mana-mana.
5. **Satu PR = satu tujuan.** Kalau diminta fix bug A, jangan sekaligus refactor B karena "keliatan kurang bagus".

---

## BAGIAN A — MENAMBAHKAN FITUR BARU

### A.1 Fase 1: PAHAMI dulu, jangan langsung coding

Sebelum menulis satu baris pun, jawab pertanyaan-pertanyaan ini secara mental (atau tanyakan jika tidak tahu jawabannya):

```
[ ] Fitur ini masuk ke feature folder yang mana?
    → Apakah perlu folder baru, atau masuk ke yang sudah ada?

[ ] Data apa yang perlu disimpan?
    → Apakah perlu model Hive baru, atau cukup pakai yang sudah ada?
    → Apakah perlu box Hive baru, atau cukup tambah key di 'settings'?

[ ] State management-nya seperti apa?
    → Cukup FutureProvider, atau perlu Notifier dengan multiple actions?

[ ] Ada screen baru, atau cukup widget baru di screen yang sudah ada?

[ ] Apakah fitur ini butuh package baru?
    → Jika ya → STOP, laporkan dulu, jangan lanjut.

[ ] Apakah ada bagian dari fitur ini yang TIDAK ADA di project instructions?
    → Jika ya → STOP, minta klarifikasi spesifikasi dulu.
```

Jika ada satu pertanyaan yang jawabannya "tidak tahu" → **tanyakan sebelum lanjut.**

---

### A.2 Fase 2: RENCANAKAN struktur file

Sebelum coding, tulis rencana file yang akan dibuat/diubah dalam format ini:

```
📋 RENCANA IMPLEMENTASI: [Nama Fitur]

FILE BARU yang akan dibuat:
- lib/features/[fitur]/models/[nama].dart
- lib/features/[fitur]/presentation/[nama]_screen.dart
- lib/features/[fitur]/providers/[nama]_provider.dart

FILE EXISTING yang akan diubah:
- lib/main.dart → tambah Hive.openBox baru (baris ~XX)
- lib/app.dart → tambah route baru
- lib/features/home/presentation/home_screen.dart → tambah widget baru

FILE YANG TIDAK AKAN DISENTUH:
- Semua file lain

PACKAGE BARU DIBUTUHKAN: [ya/tidak]
→ Jika ya: [nama package] untuk [keperluan]

ESTIMASI HIVE TYPE ID BARU: [nomor]
→ Cek type ID yang sudah dipakai: 0=JournalEntry, 1=MoodType, 2=KindWord, 3=KindWordCategory
```

> 🔴 **KRITIS:** Kirim rencana ini ke developer dan **tunggu konfirmasi** sebelum mulai coding apapun.

---

### A.3 Fase 3: BUILD dalam urutan yang benar

Ikuti urutan ini. Jangan loncat step.

```
Step 1 → Model (jika ada model baru)
         ↓ pastikan HiveType ID tidak bentrok
         ↓ pastikan semua field punya @HiveField yang benar

Step 2 → Repository interface (abstract class)
         ↓ definisikan semua method dulu
         ↓ jangan implement dulu

Step 3 → Repository implementation
         ↓ implement semua method dari interface
         ↓ tulis unit test bersamaan

Step 4 → Provider(s)
         ↓ gunakan naming convention dari project instructions
         ↓ handle semua state: loading, data, error

Step 5 → Shared widgets (jika ada komponen reusable baru)
         ↓ taruh di lib/shared/widgets/
         ↓ tulis widget test

Step 6 → Screen & feature widgets
         ↓ screen hanya merakit widget, tidak ada logic

Step 7 → Integrasi ke navigation (app.dart / go_router)

Step 8 → Integrasi ke screen yang sudah ada (misal: tambah card di home)
```

> 🟡 **FLEXIBLE:** Urutan Step 4-6 bisa disesuaikan kalau ada dependency khusus, tapi Step 1-3 harus selalu duluan, dan Step 7-8 selalu terakhir.

---

### A.4 Fase 4: CHECKLIST sebelum selesai

```
KODE
[ ] Semua file baru ada di folder yang benar sesuai struktur
[ ] Tidak ada import ke file yang belum ada
[ ] Tidak ada hardcoded warna, ukuran, atau string
[ ] Semua const constructor sudah dipakai
[ ] Tidak ada widget yang lebih dari 150 baris
[ ] Tidak ada logic di dalam widget

DATA
[ ] Hive type ID tidak bentrok dengan yang sudah ada
[ ] Hive box baru sudah didaftarkan di main.dart
[ ] Adapter baru sudah di-register di main.dart

NAVIGASI
[ ] Route baru sudah ditambahkan ke app_constants.dart
[ ] Route baru sudah ditambahkan ke GoRouter di app.dart
[ ] Back navigation berfungsi dengan benar

TEST
[ ] Unit test untuk repository method baru
[ ] Unit test untuk state transitions di provider baru
[ ] Widget test untuk shared widget baru (jika ada)

LAPORAN
[ ] Format laporan "SELESAI" sudah disiapkan (lihat Bagian C)
```

---

### A.5 Aturan Khusus: Menambah ke Fitur yang Sudah Ada

Kalau fitur baru adalah **extension dari fitur yang sudah ada** (bukan fitur brand new):

```
🔴 KRITIS — Jangan ubah interface repository yang sudah ada.
   Tambahkan method baru, jangan ubah signature method lama.
   Ini bisa break semua code yang sudah memanggil method tersebut.

✅ BENAR
abstract class KindWordsRepository {
  // Method lama — JANGAN DIUBAH
  Future<KindWord> getTodayWord();
  Future<List<KindWord>> getCustomWords();

  // Method baru — tambahkan di bawah
  Future<List<KindWord>> getWordsByCategory(KindWordCategory category);
}

❌ SALAH
abstract class KindWordsRepository {
  // Mengubah signature method lama
  Future<KindWord> getTodayWord({bool forceRefresh = false}); // JANGAN!
}
```

```
🔴 KRITIS — Jangan tambah @HiveField baru di tengah urutan.
   Selalu append di akhir dengan nomor field berikutnya.

✅ BENAR — tambah field baru di akhir
@HiveType(typeId: 0)
class JournalEntry extends HiveObject {
  @HiveField(0) late String id;
  @HiveField(1) late DateTime createdAt;
  // ... field lama ...
  @HiveField(9) late bool isComplete;
  @HiveField(10) String? newField;  // ← append di sini
}

❌ SALAH — menyisipkan field di tengah
@HiveField(0) late String id;
@HiveField(1) late String newField;  // JANGAN! ini geser semua field setelahnya
@HiveField(2) late DateTime createdAt;  // ← sekarang index berubah, data corrupt!
```

---

## BAGIAN B — DEBUG & FIX BUG

### B.1 Fase 1: DIAGNOSIS sebelum fix

> 🔴 **KRITIS:** Jangan langsung tulis fix tanpa diagnosis. Bug yang "kelihatan" sering bukan sumber masalah yang sebenarnya.

Lakukan diagnosis dengan urutan ini:

```
1. BACA error message secara lengkap
   → Jangan baca sepintas. Baca stack trace dari bawah ke atas.
   → Baris paling bawah stack trace = titik awal masalah.

2. IDENTIFIKASI tipe bug:
   → Compile error    → masalah syntax/type, fix di tempat error
   → Runtime crash    → baca stack trace, cari baris kode Miu (bukan Flutter framework)
   → Logic error      → output salah tapi tidak crash, butuh trace alur data
   → UI glitch        → visual salah, cek widget tree & state
   → State bug        → data tidak sinkron, cek provider & notifier

3. TENTUKAN scope:
   → Bug ada di layer mana? (widget / provider / repository / model)
   → Apakah bug ini ada di satu file atau lintas file?
   → Apakah bug ini bisa di-reproduce secara konsisten?

4. BARU tulis fix
```

---

### B.2 Panduan per Tipe Bug

#### 🔴 Runtime Crash

```
Langkah wajib:
1. Tempel stack trace lengkap
2. Identifikasi baris kode Miu di stack trace (bukan baris dari package)
3. Cek apakah null safety dilanggar
4. Cek apakah ada async operation yang tidak di-await
5. Cek apakah ada akses ke Hive box yang belum dibuka

Contoh pola crash yang umum di project ini:

// ❌ Lupa await, box belum tentu siap
final box = Hive.box<JournalEntry>('entries'); // crash jika belum openBox()
// ✅ Pastikan box sudah dibuka di main.dart sebelum runApp()

// ❌ Late initialization error
late String userName;
Text(userName); // crash jika userName belum diassign
// ✅ Gunakan nullable + null check, atau inisialisasi dengan default value

// ❌ BuildContext digunakan setelah async gap tanpa mounted check
await someAsyncOperation();
context.push('/next'); // mungkin crash jika widget sudah di-dispose
// ✅
await someAsyncOperation();
if (!mounted) return;
context.push('/next');
```

#### 🟡 Logic Error (Output Salah)

```
Langkah diagnosis:
1. Trace alur data dari UI → provider → repository
2. Tambahkan print/debugPrint sementara untuk lihat nilai di setiap tahap
3. Cek apakah provider sudah di-invalidate setelah data berubah
4. Cek apakah query ke Hive sudah benar (filter, sort)

Pola umum di project ini:

// Masalah: UI tidak update setelah data disimpan
// Penyebab: provider tidak di-watch, atau ref.invalidate tidak dipanggil
// Fix:
ref.invalidate(journalListProvider); // setelah saveEntry()

// Masalah: Streak count salah
// Penyebab: timezone issue saat compare tanggal
// Fix: selalu bandingkan tanggal dengan DateFormat('yyyy-MM-dd'), bukan DateTime langsung
```

#### 🟡 State Bug (Data Tidak Sinkron)

```
Checklist diagnosis:
[ ] Apakah provider yang benar yang di-watch?
[ ] Apakah ref.watch() dipakai (bukan ref.read()) untuk reactive state?
[ ] Apakah ada dua provider yang menyimpan data yang sama (data duplication)?
[ ] Apakah Notifier memanggil state = ... setelah mutasi?
[ ] Apakah ada race condition di antara dua async operations?

Aturan:
- ref.watch()  → untuk UI yang perlu rebuild saat state berubah
- ref.read()   → untuk one-time action (di onPressed, onTap, dll)
- Jangan pakai ref.read() di dalam build() method
```

#### 🟢 UI Glitch (Visual Salah)

```
Ini tipe bug yang paling flexible — tidak ada urutan kaku.
Pendekatan umum:

1. Cek apakah masalah ada di data atau di rendering
   → Kalau data benar tapi tampil salah → masalah di widget
   → Kalau data salah → ikuti alur Logic Error di atas

2. Untuk masalah layout:
   → Cek apakah ada overflow (RenderFlex overflow)
   → Cek Expanded vs Flexible vs SizedBox
   → Cek padding & margin yang double (dari parent dan child)

3. Untuk masalah warna/style:
   → Pastikan tidak ada hardcoded style yang override AppColors/AppTextStyles
   → Cek apakah ThemeData di app_theme.dart perlu diupdate
```

---

### B.3 Aturan Saat Menulis Fix

```
🔴 KRITIS — Minimal change principle.
   Fix harus sekecil mungkin untuk menyelesaikan bug.
   Jangan refactor kode di sekitarnya sekalian.

🔴 KRITIS — Jangan "fix" dengan workaround yang menyembunyikan bug.
   Contoh workaround yang DILARANG:
   - Wrap semua code dengan try-catch kosong
   - Tambah null check tanpa mengerti kenapa bisa null
   - Paksa cast dengan ! operator tanpa memastikan tidak null

✅ BENAR — fix yang benar
// Bug: userName bisa null, app crash
// BENAR: inisialisasi dengan default, atau handle null dengan benar
final userName = settingsBox.get('user_name') as String? ?? 'Pengguna';

❌ SALAH — workaround yang menyembunyikan masalah
// SALAH: force unwrap tanpa tau kenapa null
final userName = settingsBox.get('user_name') as String?;
Text(userName!); // ini hanya menunda crash, tidak fix root cause
```

---

### B.4 Checklist sebelum Submit Fix

```
DIAGNOSIS
[ ] Root cause sudah diidentifikasi (bukan hanya symptom)
[ ] Fix menyentuh root cause, bukan hanya symptom

SCOPE
[ ] Hanya file yang relevan yang diubah
[ ] Tidak ada perubahan "sambilan" di file lain
[ ] Tidak ada package baru yang ditambahkan untuk fix ini

KODE
[ ] Fix tidak membuat compile error baru
[ ] Fix tidak melanggar null safety
[ ] Tidak ada try-catch kosong yang menyembunyikan error
[ ] Tidak ada force unwrap (!) yang tidak aman

REGRESI
[ ] Fix tidak break fitur lain yang berkaitan
[ ] Khusus jika menyentuh Repository: pastikan semua method masih berjalan
[ ] Khusus jika menyentuh Provider: pastikan semua consumer masih bisa build
[ ] Khusus jika menyentuh Model: pastikan Hive field index tidak bergeser
```

---

## BAGIAN C — FORMAT LAPORAN

### C.1 Laporan Selesai Tambah Fitur

Gunakan format ini setiap kali selesai mengerjakan fitur:

```
✅ SELESAI: [Nama Fitur]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

FILE BARU (N file):
+ lib/features/.../[nama].dart         → [deskripsi singkat]
+ lib/features/.../[nama].dart         → [deskripsi singkat]

FILE YANG DIUBAH (N file):
~ lib/main.dart                        → register adapter + openBox baru
~ lib/app.dart                         → tambah route [namaRoute]
~ lib/features/home/...home_screen.dart → tambah [NamaWidget]

HIVE BOXES YANG DIGUNAKAN:
- 'entries'    (existing)
- 'kind_words' (existing)
- 'settings'   (existing)
- '[baru]'     (baru, sudah dibuka di main.dart baris XX)

PACKAGE BARU: [tidak ada / nama package vX.X.X]

TEST YANG DITAMBAHKAN:
+ test/.../[nama]_test.dart            → N test cases

⚠️ PERLU DIPERHATIKAN:
- [hal yang perlu direview developer]
- [edge case yang belum di-handle]
- [keputusan design yang mungkin ingin didiskusikan]

➡️ LANGKAH SELANJUTNYA YANG DISARANKAN:
- [opsional: saran untuk iterasi berikutnya]
```

---

### C.2 Laporan Selesai Fix Bug

```
🐛→✅ BUG FIXED: [Deskripsi singkat bug]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

ROOT CAUSE:
[Penjelasan 1-2 kalimat: kenapa bug ini terjadi]

TIPE BUG: [Runtime crash / Logic error / State bug / UI glitch]

FILE YANG DIUBAH (N file):
~ lib/.../[nama].dart    → [deskripsi perubahan]

PERUBAHAN YANG DILAKUKAN:
SEBELUM:
  [kode lama yang bermasalah]

SESUDAH:
  [kode baru yang fix]

CARA VERIFIKASI:
[Langkah untuk memastikan bug sudah terfix]
Contoh: "Buka home screen → tap Grounding Bridge → isi step 1 → tap lanjut → step 2 harus muncul tanpa crash"

POTENSI EFEK SAMPING:
- [ada / tidak ada]
- Jika ada: [deskripsi]
```

---

### C.3 Format Bertanya saat Stuck

Kalau menemui situasi yang tidak yakin, gunakan format ini:

```
🚩 BUTUH KONFIRMASI
━━━━━━━━━━━━━━━━━━

SEDANG MENGERJAKAN: [nama fitur/bug]
TAHAP SAAT INI: [fase A.1/A.2/A.3 atau B.1/B.2]

MASALAH YANG DITEMUKAN:
[Deskripsi konkret masalahnya]

KENAPA SAYA BERHENTI:
[ ] Butuh package baru: [nama package]
[ ] Spesifikasi tidak jelas untuk: [bagian mana]
[ ] Dua pendekatan valid, butuh keputusan: [opsi A vs opsi B]
[ ] Akan mengubah data model (Hive), perlu konfirmasi
[ ] Akan mengubah repository interface, perlu konfirmasi
[ ] Lainnya: [jelaskan]

PERTANYAAN SPESIFIK:
[Satu pertanyaan yang paling penting]

OPSI YANG SAYA PERTIMBANGKAN:
A. [opsi pertama] → trade-off: [kelebihan/kekurangan]
B. [opsi kedua]   → trade-off: [kelebihan/kekurangan]
```

---

## BAGIAN D — REFERENSI CEPAT

### D.1 Hive Type ID Registry

> Update tabel ini setiap kali ada model baru.

| typeId | Class | File |
|---|---|---|
| 0 | `JournalEntry` | `data/models/journal_entry.dart` |
| 1 | `MoodType` | `data/models/mood_type.dart` |
| 2 | `KindWord` | `features/daily_kind_words/models/kind_word.dart` |
| 3 | `KindWordCategory` | `features/daily_kind_words/models/kind_word_category.dart` |
| 4+ | *tersedia untuk fitur berikutnya* | — |

> 🔴 **KRITIS:** Sebelum buat model Hive baru, cek tabel ini. Jangan pakai typeId yang sudah dipakai.

---

### D.2 Hive Box Registry

| Box name | Type | Dibuka di | Kegunaan |
|---|---|---|---|
| `'entries'` | `Box<JournalEntry>` | `main.dart` | Semua journal entry |
| `'kind_words'` | `Box<KindWord>` | `main.dart` | Custom kind words user |
| `'settings'` | `Box` (dynamic) | `main.dart` | Key-value preferences |

---

### D.3 Key Constants Registry (`app_constants.dart`)

| Constant | Value | Kegunaan |
|---|---|---|
| `kLastShownWordId` | `'last_shown_word_id'` | ID kata kind words terakhir |
| `kLastShownDate` | `'last_shown_date'` | Tanggal terakhir kind words diganti |
| `kKindWordsNotifOn` | `'kind_words_notif_on'` | Toggle notifikasi |
| `kKindWordsNotifHour` | `'kind_words_notif_hour'` | Jam notifikasi (int) |
| `kKindWordsNotifId` | `1001` | ID notifikasi local (int const) |
| `kUserName` | `'user_name'` | Nama user |

> Tambahkan key baru ke tabel ini setiap kali ada key settings baru.

---

### D.4 Provider Dependency Map

Gunakan ini saat debug state issue — untuk tahu provider mana yang bergantung ke mana:

```
journalRepositoryProvider
    └── journalListProvider
    └── journalDetailProvider(id)
    └── streakCountProvider
    └── triggerInsightProvider
    └── moodSummaryProvider

kindWordsRepositoryProvider
    └── todayKindWordProvider
    └── customKindWordsProvider
    └── kindWordsManagerNotifier

groundingSessionNotifier  (tidak bergantung ke provider lain, in-memory only)
    └── di-reset saat keluar dari grounding flow
```

---

### D.5 Urutan Baca File saat Mulai Task Baru

Setiap kali mendapat task baru (fitur atau bug), baca file dalam urutan ini:

```
1. miu_agent_guidelines.md         → refresh aturan anti-halusinasi
2. miu_agent_workflow.md (ini)      → pilih workflow A atau B
3. miu_project_instructions.md     → cek spesifikasi & struktur yang relevan
4. File kode yang akan disentuh     → baca dulu sebelum edit
```

---

*Miu Journal · AI Coding Agent Workflow v1.0 · 2026*
*"Diagnosis dulu, baru fix. Rencana dulu, baru build."*
