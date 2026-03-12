// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Miu Journal';

  @override
  String get generalSave => 'Simpan';

  @override
  String get generalCancel => 'Batal';

  @override
  String get generalDelete => 'Hapus';

  @override
  String get generalBack => 'Kembali';

  @override
  String get generalDone => 'Selesai';

  @override
  String get generalLoading => 'Memuat...';

  @override
  String get navHome => 'Home';

  @override
  String get navJournal => 'Jurnal';

  @override
  String get navInsight => 'Insight';

  @override
  String get navProfile => 'Profil';

  @override
  String homeGreeting(String name) {
    return 'Haii, $name 🤍';
  }

  @override
  String homeDate(String date) {
    return '$date';
  }

  @override
  String get homeGroundingEyebrow => '✨ jembatan ketenangan';

  @override
  String get homeGroundingTitle =>
      'Lagi penuh pikiran?\nYuk kita urai pelan-pelan.';

  @override
  String get homeGroundingSubtitle =>
      '3 langkah sederhana buat bantu tenangkan hatimu 🌸';

  @override
  String get homeGroundingCta => 'Mulai urai pikiran →';

  @override
  String get homeMoodWeekTitle => 'mood minggu ini';

  @override
  String get homeMoodSeeAll => 'lihat semua';

  @override
  String get homeRecentTitle => 'entri terakhir';

  @override
  String get homeEmptyState =>
      'Belum ada cerita hari ini. Nggak apa-apa — Miu tetap di sini 🤍';

  @override
  String get step1Badge => '☁️ Langkah 1 · Mengenali Perasaan';

  @override
  String get step1Title => 'Lagi ngerasain apa?';

  @override
  String get step1Subtitle =>
      'Ceritain aja semua yang lagi rame di kepala, nggak perlu rapi 🤍';

  @override
  String get step1MoodLabel => '🎨 kalau dirangkum dalam satu kata?';

  @override
  String get step1InputPrompt => '✍️ tulis apa adanya';

  @override
  String get step1InputPlaceholder =>
      'Aku ngerasa... kayaknya gara-gara... dan itu bikin aku...';

  @override
  String get step1Cta => 'Lanjut ke fakta → 🔍';

  @override
  String get step1EmptyFeelingError =>
      'Tumpahin sedikit perasaanmu dulu yuk 🤍';

  @override
  String get moodAnxious => 'cemas';

  @override
  String get moodSad => 'sedih';

  @override
  String get moodAngry => 'kesal';

  @override
  String get moodEmpty => 'kosong';

  @override
  String get moodWorried => 'khawatir';

  @override
  String get moodTired => 'lelah';

  @override
  String get moodCalm => 'tenang';

  @override
  String get moodHappy => 'senang';

  @override
  String get step2Badge => '⚓ Langkah 2 · Melihat Kenyataan';

  @override
  String get step2Title => 'Oke, sekarang faktanya gimana?';

  @override
  String get step2Subtitle =>
      'Liat kejadiannya apa adanya yuk, tanpa bumbu tambahan 🔍';

  @override
  String get step2FeelingRecapLabel => '☁️ ini yang kamu rasain tadi:';

  @override
  String get step2InputPrompt => '📌 fakta yang terjadi';

  @override
  String get step2InputPlaceholder =>
      'Sebenarnya yang beneran terjadi adalah...';

  @override
  String get step2TagLabel => '🏷️ kategori pemicu (pilih maks. 3)';

  @override
  String get step2Cta => 'Liat perbandingannya → ⚖️';

  @override
  String get step2MaxTagError => 'Maksimal pilih 3 tag ya.';

  @override
  String get step2EmptyFactError => 'Tulis faktanya dulu yuk 🤍';

  @override
  String get tagWork => 'pekerjaan';

  @override
  String get tagFamily => 'keluarga';

  @override
  String get tagFriendship => 'pertemanan';

  @override
  String get tagHealth => 'kesehatan';

  @override
  String get tagFinancial => 'finansial';

  @override
  String get tagOverthinking => 'overthinking';

  @override
  String get tagBurnout => 'burnout';

  @override
  String get tagRandom => 'random';

  @override
  String get step3Badge => '⚖️ Langkah 3 · Penjernih Pikiran';

  @override
  String get step3Title => 'Lihat dua sisi kamu yuk 🤍';

  @override
  String get step3Subtitle =>
      'Nggak ada yang salah dari kecemasanmu. Kadang pikiran kita suka melebih-lebihkan, yuk kita liat lagi pelan-pelan.';

  @override
  String get step3FeelingLabel => '☁️ yang kamu rasain';

  @override
  String get step3FactLabel => '📌 kenyataan yang ada';

  @override
  String get step3TruthLabel => '🔮 kejujuran hati';

  @override
  String get step3TruthQuestion =>
      'Kalau liat faktanya, apakah pikiran cemasmu tadi beneran beralasan?';

  @override
  String get step3TruthPrompt =>
      'setelah liat faktanya,\napakah perasaanmu dapet dukungan nyata?';

  @override
  String get truthOptionYes => 'Ya, memang ada masalah yang harus diberesin';

  @override
  String get truthOptionNo => 'Nggak, ini cuma ketakutanku aja';

  @override
  String get truthOptionMaybe => 'Mungkin, aku belum tau cerita lengkapnya';

  @override
  String get step3ReframePrompt => 'SUDUT PANDANG LEBIH BAIK';

  @override
  String get step3ReframeHint =>
      'Ganti pikiran tadi jadi kalimat yang lebih baik buat dirimu sendiri...';

  @override
  String get step3CtaPrimary => 'Tarik napas & simpan ceritamu 🤍';

  @override
  String get step3CtaSecondary => 'Bikin catatan kecil buat diri sendiri ✍️';

  @override
  String get step3EmptyReframeError =>
      'Tulis kalimat penyemangat buat dirimu dulu yuk 🤍';

  @override
  String get poetryLine1 => 'Awan kelabu pasti berlalu,';

  @override
  String get poetryLine2 => 'Sama seperti perasaanmu hari ini.';

  @override
  String get poetryLine3 => 'Bernapaslah.';

  @override
  String get completionTitle =>
      'napas lega dulu yuk.\nkamu udah hebat hari ini.';

  @override
  String get completionSubtitle => 'catatanmu udah aman disimpan.';

  @override
  String get completionStreak => 'catatan kecil buatmu:';

  @override
  String get completionCta => 'Kembali ke home 🏠';

  @override
  String get journalTitle => 'jurnal kamu 📖';

  @override
  String get journalSubtitle => 'semua ceritamu tersimpan aman di sini';

  @override
  String get journalSearchHint => 'cari entri...';

  @override
  String get journalEmptyState =>
      'Belum ada entri.\nMulai sesi Grounding Bridge pertamamu 🌸';

  @override
  String get insightTitle => 'insight kamu 📊';

  @override
  String get insightSubtitle => 'berdasarkan data yang kamu input sendiri';

  @override
  String get insightStreakLabel => '🔥 streak';

  @override
  String insightStreakValue(int count) {
    return '$count hari berturut-turut';
  }

  @override
  String insightStreakRecord(int count) {
    return 'rekord terbaikmu: $count hari 🏆';
  }

  @override
  String get insightTriggerLabel => '📊 pemicu emosi bulan ini';

  @override
  String get insightMoodLabel => 'mood dominan minggu ini:';

  @override
  String get insightEmptyMood => 'Belum ada data minggu ini 🤍';

  @override
  String get insightMoodMessage =>
      'Gak usah di-push terlalu keras ya,\nistirahat kalau lelah.';

  @override
  String get insightEmptyData => 'Belum ada cukup data buat diliat 🤍';

  @override
  String insightTimes(int count) {
    return '$count kali';
  }

  @override
  String get insightGraphMessage =>
      'Miu sengaja nggak kasih grafik.\nBiar kamu fokus ke perasaannya, bukan angkanya. 🌸';

  @override
  String get profileTitle => 'profil';

  @override
  String profileMemberSince(String date, int count) {
    return 'member sejak $date · $count entri';
  }

  @override
  String get profileEditProfile => 'edit profil';

  @override
  String get profileEditProfileSub => 'nama, foto, preferensi';

  @override
  String get profilePrivacy => 'privasi & keamanan';

  @override
  String get profilePrivacySub => 'PIN, backup, hapus data';

  @override
  String get profileReminder => 'pengingat harian';

  @override
  String get profileReminderSub => 'atur notifikasi jurnal';

  @override
  String get profileKindWords => 'atur kalimat semangat';

  @override
  String get profileKindWordsSub => 'atur afirmasi harianmu';

  @override
  String get profileTheme => 'tema & tampilan';

  @override
  String get profileThemeSub => 'warna, font, ikon';

  @override
  String get profileLanguage => 'bahasa';

  @override
  String get profileLanguageSub => 'Inggris / Indonesia';

  @override
  String get profileCallMe => 'Panggil aku:';

  @override
  String get profileNameHint => 'Nama panggilanmu...';

  @override
  String get profileSaveName => 'Simpan';

  @override
  String get profileNameSaved => 'Nama berhasil disimpan! 🤍';

  @override
  String get profileSettingsSection => 'PENGATURAN';

  @override
  String get languageScreenTitle => 'Bahasa';

  @override
  String get languageOptionEn => 'English';

  @override
  String get languageOptionId => 'Bahasa Indonesia';

  @override
  String get languageSystemDefault => 'Ikuti bahasa perangkat';

  @override
  String get kindWordsCategoryValidation => '✨ Penenang Hati';

  @override
  String get kindWordsCategoryGrounding => '⚓ Jangkar Realita';

  @override
  String get kindWordsCategoryWarmth => '🐱 Sapaan Hangat';

  @override
  String get kindWordsDefaultBadge => 'bawaan Miu';

  @override
  String get kindWordsAddButton => '+ tulis pesan baru';

  @override
  String get kindWordsAddTitle => 'Tambah Pesan Semangat';

  @override
  String get kindWordsAddHint =>
      'Tulis sesuatu yang manis atau menguatkan buat dirimu...';

  @override
  String get kindWordsAddCta => 'simpan pesan ✨';

  @override
  String get kindWordsDeleteConfirm => 'Hapus pesan baik ini?';

  @override
  String get kindWordsEmptyCustom =>
      'Belum ada pesan buatanmu sendiri.\nKetuk + buat tulis yang pertama ya 🌸';

  @override
  String get notifKindWordsTitle => 'Miu punya sesuatu buat kamu 🤍';

  @override
  String get loadingDefault => 'Miu lagi dengerin kamu, tunggu sebentar ya...';

  @override
  String get errorDefault => 'Aduh, ada yang salah. Coba lagi ya.';

  @override
  String get emptyDefault => 'Belum ada apa-apa di sini.';
}
