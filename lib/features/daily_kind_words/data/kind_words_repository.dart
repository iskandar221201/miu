import 'package:flutter/widgets.dart';
import 'package:miu/features/daily_kind_words/models/kind_word.dart';

/// Abstract interface untuk daily kind words.
abstract class KindWordsRepository {
  /// Ambil kata untuk hari ini (cek cache, ganti jika hari baru).
  Future<KindWord> getTodayWord(BuildContext context);

  /// Semua kata custom buatan user.
  Future<List<KindWord>> getCustomWords();

  /// Tambah kata custom baru.
  Future<void> addCustomWord(KindWord word);

  /// Hapus kata custom (hanya boleh hapus isDefault == false).
  Future<void> deleteCustomWord(String id);

  /// Simpan preferensi notifikasi.
  Future<void> saveNotifPreference({required bool isOn, required int hour});

  /// Baca preferensi notifikasi.
  Future<({bool isOn, int hour})> getNotifPreference();
}
