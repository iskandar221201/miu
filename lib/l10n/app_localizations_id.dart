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
      'Kosong nih halamannya.\nYuk, mulai tulis cerita pertamamu hari ini 🌸';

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
  String get kindWordsAddTitle => 'Tambah Kata Baru';

  @override
  String get kindWordsAddHint => 'Tambahkan kalimat penguatmu...';

  @override
  String get kindWordsAddCta => 'simpan pesan ✨';

  @override
  String get kindWordsDeleteConfirm => 'Hapus pesan baik ini?';

  @override
  String get kindWordsEmptyCustom =>
      'Belum ada kata custom. Miu akan pakai kata bawaan.';

  @override
  String get notifKindWordsTitle => 'Miu punya sesuatu buat kamu 🤍';

  @override
  String get loadingDefault => 'Miu lagi dengerin kamu, tunggu sebentar ya...';

  @override
  String get errorDefault => 'Aduh, ada yang salah. Coba lagi ya.';

  @override
  String get emptyDefault => 'Belum ada apa-apa di sini.';

  @override
  String get themeNameFeminine => 'Hangat & Lembut';

  @override
  String get themeNameNeutral => 'Bersih & Tenang';

  @override
  String get themeDescFeminine => 'Cozy, playful, penuh kehangatan 🌸';

  @override
  String get themeDescNeutral => 'Minimalis, fokus, tanpa lebay.';

  @override
  String get step1SubtitleFeminine => 'Ceritain aja dulu, nggak perlu rapi 🤍';

  @override
  String get step1SubtitleNeutral => 'Tulis apa yang ada di pikiranmu. Bebas.';

  @override
  String get step3CtaPrimaryFeminine => 'Tarik napas & simpan 🤍';

  @override
  String get step3CtaPrimaryNeutral => 'Simpan entri';

  @override
  String get completionSubtitleFeminine =>
      'Kamu udah ngelakuin sesuatu yang berarti hari ini 🤍';

  @override
  String get completionSubtitleNeutral => 'Sesi selesai. Kerja bagus.';

  @override
  String get loadingDefaultFeminine =>
      'Miu lagi dengerin kamu, tunggu sebentar ya...';

  @override
  String get loadingDefaultNeutral => 'Menyimpan...';

  @override
  String get homeEmptyStateFeminine =>
      'Belum ada cerita hari ini. Miu tetap di sini 🤍';

  @override
  String get homeEmptyStateNeutral => 'Belum ada entri hari ini.';

  @override
  String get onboardingWelcomeSubtitle =>
      'Ruang aman buat pikiran yang lagi rame 🤍';

  @override
  String get onboardingNextButton => 'Lanjut →';

  @override
  String get onboardingThemeTitle => 'Pilih gayamu';

  @override
  String get onboardingThemeSubtitle =>
      'Pilih nuansa yang paling cocok buat kamu. Bisa diganti kapan aja.';

  @override
  String get onboardingNameTitle => 'Mau dipanggil apa?';

  @override
  String get onboardingNameSubtitle => 'Nama panggilan aja, santai.';

  @override
  String get onboardingFinishButton => 'Yuk mulai! ✨';

  @override
  String get kindWordsCustomTitle => 'Kata Buatanmu';

  @override
  String get kindWordsManageTitle => 'Kata Baik';

  @override
  String homeGreetingTitle(String name) {
    return 'haii, $name 🤍';
  }

  @override
  String get homeGreetingQuestion => 'bagaimana harimu?';

  @override
  String get kw_v_01 =>
      'Nggak apa-apa kalau hari ini cuma bisa bertahan. Itu udah cukup kok. 🤍';

  @override
  String get kw_v_02 =>
      'Perasaan kamu valid, nggak usah buru-buru buat ngerasa \"oke\" lagi.';

  @override
  String get kw_v_03 =>
      'Miu di sini buat dengerin, nggak usah rapi-rapi kalau mau cerita ya.';

  @override
  String get kw_v_04 => 'Napas dulu sebentar yuk, dunia bisa nunggu kamu kok.';

  @override
  String get kw_v_05 =>
      'Kalau hari ini terasa berat, inget ya — Miu nggak bakal nge-judge kamu.';

  @override
  String get kw_g_01 =>
      'Satu langkah kecil hari ini tetaplah kemajuan. Bangga deh sama kamu!';

  @override
  String get kw_g_02 =>
      'Apapun yang kamu rasain, ingat kalau kamu lebih besar dari pikiranmu sendiri.';

  @override
  String get kw_g_03 =>
      'Coba rasain pijakan kakimu sekarang... kamu aman di sini.';

  @override
  String get kw_g_04 =>
      'Nggak semua yang kamu pikirkan itu fakta. Yuk, kita urai pelan-pelan.';

  @override
  String get kw_g_05 =>
      'Coba ucapin satu kata yang lebih lembut ke dirimu sendiri hari ini.';

  @override
  String get kw_w_01 =>
      'Haii! Seneng banget bisa nemenin kamu lagi hari ini. 🌸';

  @override
  String get kw_w_02 =>
      'Miu selalu di sini kapanpun kamu butuh ruang buat jadi diri sendiri.';

  @override
  String get kw_w_03 => 'Jangan lupa minum ya, tubuhmu juga butuh disayang. ✨';

  @override
  String get kw_w_04 =>
      'Istirahat sejenak nggak bikin kamu tertinggal kok, beneran deh.';

  @override
  String get kw_w_05 =>
      'Kamu udah hebat banget hari ini, terima kasih ya udah bertahan. 🤍';

  @override
  String get featureComingSoon => 'Fitur ini segera hadir! ✨';
}
