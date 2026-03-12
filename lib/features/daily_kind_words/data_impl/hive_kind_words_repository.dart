import 'dart:math';
import 'package:flutter/widgets.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/features/daily_kind_words/data/kind_words_content.dart';
import 'package:miu/features/daily_kind_words/data/kind_words_repository.dart';
import 'package:miu/features/daily_kind_words/models/kind_word.dart';
import 'package:miu/features/daily_kind_words/models/kind_word_category.dart';

/// Implementasi KindWordsRepository dengan Hive.
class HiveKindWordsRepository implements KindWordsRepository {
  Box<KindWord> get _kindWordsBox => Hive.box<KindWord>(HiveBoxes.kindWords);

  Box<dynamic> get _settingsBox => Hive.box(HiveBoxes.settings);

  /// Buat KindWord dari record default.
  KindWord _fromRecord(
    ({String id, KindWordCategory category, String text}) record,
  ) {
    return KindWord.create(
      id: record.id,
      text: record.text,
      category: record.category,
      isDefault: true,
      createdAt: DateTime(2026, 1, 1),
    );
  }

  /// Cari kata berdasarkan ID — cek default dulu, lalu custom.
  KindWord? _findWordById(String id, BuildContext context) {
    // Cek di default words
    for (final record in getDefaultKindWords(context)) {
      if (record.id == id) return _fromRecord(record);
    }
    // Cek di custom words
    return _kindWordsBox.get(id);
  }

  @override
  Future<KindWord> getTodayWord(BuildContext context) async {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final lastDate = _settingsBox.get(SettingsKeys.lastShownDate) as String?;

    if (lastDate == today) {
      final lastId = _settingsBox.get(SettingsKeys.lastShownWordId) as String?;
      if (lastId != null) {
        final found = _findWordById(lastId, context);
        if (found != null) return found;
      }
    }

    // Hari baru — pilih random
    final defaultWords = getDefaultKindWords(context).map(_fromRecord).toList();
    final customWords = await getCustomWords();
    final allWords = [...defaultWords, ...customWords];
    final random = allWords[Random().nextInt(allWords.length)];

    await _settingsBox.put(SettingsKeys.lastShownDate, today);
    await _settingsBox.put(SettingsKeys.lastShownWordId, random.id);

    return random;
  }

  @override
  Future<List<KindWord>> getCustomWords() async {
    return _kindWordsBox.values.where((w) => !w.isDefault).toList();
  }

  @override
  Future<void> addCustomWord(KindWord word) async {
    await _kindWordsBox.put(word.id, word);
  }

  @override
  Future<void> deleteCustomWord(String id) async {
    final word = _kindWordsBox.get(id);
    if (word != null && !word.isDefault) {
      await _kindWordsBox.delete(id);
    }
  }

  @override
  Future<void> saveNotifPreference({
    required bool isOn,
    required int hour,
  }) async {
    await _settingsBox.put(SettingsKeys.kindWordsNotifOn, isOn);
    await _settingsBox.put(SettingsKeys.kindWordsNotifHour, hour);
  }

  @override
  Future<({bool isOn, int hour})> getNotifPreference() async {
    final isOn =
        _settingsBox.get(SettingsKeys.kindWordsNotifOn) as bool? ?? false;
    final hour =
        _settingsBox.get(SettingsKeys.kindWordsNotifHour) as int? ??
        NotifConstants.defaultNotifHour;
    return (isOn: isOn, hour: hour);
  }
}
