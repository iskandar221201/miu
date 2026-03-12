import 'package:miu/features/daily_kind_words/models/kind_word_category.dart';

/// Konten default kind words. JANGAN diubah tanpa instruksi eksplisit.
const List<({String id, KindWordCategory category, String text})>
kDefaultKindWords = [
  // ✨ VALIDASI & KETENANGAN
  (
    id: 'default_v_01',
    category: KindWordCategory.validation,
    text:
        'Nggak apa-apa kalau hari ini kamu cuma bisa bertahan. '
        'Itu udah cukup kok. 🤍',
  ),
  (
    id: 'default_v_02',
    category: KindWordCategory.validation,
    text:
        'Perasaan kamu valid, nggak perlu buru-buru '
        'buat ngerasa "oke" lagi.',
  ),
  (
    id: 'default_v_03',
    category: KindWordCategory.validation,
    text:
        'Miu di sini buat dengerin, nggak usah rapi-rapi '
        'kalau mau cerita ya.',
  ),
  (
    id: 'default_v_04',
    category: KindWordCategory.validation,
    text: 'Napas dulu sebentar yuk, dunia bisa nunggu kamu kok.',
  ),
  (
    id: 'default_v_05',
    category: KindWordCategory.validation,
    text:
        'Kalau hari ini terasa berat, inget ya — '
        'Miu nggak bakal nge-judge kamu.',
  ),

  // ⚓ GROUNDING (REALITA)
  (
    id: 'default_g_01',
    category: KindWordCategory.grounding,
    text:
        'Satu langkah kecil hari ini tetaplah sebuah kemajuan. '
        'Bangga sama kamu!',
  ),
  (
    id: 'default_g_02',
    category: KindWordCategory.grounding,
    text:
        'Apapun yang kamu pikirkan, ingat kalau kamu lebih besar '
        'dari pikiranmu sendiri.',
  ),
  (
    id: 'default_g_03',
    category: KindWordCategory.grounding,
    text:
        'Coba rasain pijakan kaki kamu sekarang... '
        'kamu aman di sini.',
  ),
  (
    id: 'default_g_04',
    category: KindWordCategory.grounding,
    text:
        'Nggak semua yang kamu pikirkan itu fakta. '
        'Yuk, kita urai pelan-pelan.',
  ),
  (
    id: 'default_g_05',
    category: KindWordCategory.grounding,
    text:
        'Tulis satu kalimat yang lebih baik hati ke dirimu '
        'sendiri hari ini.',
  ),

  // 🐱 SAPAAN HANGAT
  (
    id: 'default_w_01',
    category: KindWordCategory.warmth,
    text: 'Haii! Seneng banget bisa nemenin kamu lagi hari ini. 🌸',
  ),
  (
    id: 'default_w_02',
    category: KindWordCategory.warmth,
    text:
        'Miu selalu di sini, kapanpun kamu butuh tempat '
        'buat jujur sama diri sendiri.',
  ),
  (
    id: 'default_w_03',
    category: KindWordCategory.warmth,
    text:
        'Jangan lupa minum ya, tubuh kamu juga butuh perhatian '
        'kayak pikiran kamu. ✨',
  ),
  (
    id: 'default_w_04',
    category: KindWordCategory.warmth,
    text:
        'Istirahat sejenak nggak bakal bikin kamu tertinggal kok, '
        'janji deh.',
  ),
  (
    id: 'default_w_05',
    category: KindWordCategory.warmth,
    text:
        'Kamu udah hebat banget hari ini, terima kasih ya '
        'udah bertahan. 🤍',
  ),
];
