import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:miu/data/models/journal_entry.dart';
import 'package:miu/data/models/mood_type.dart';
import 'package:miu/features/daily_kind_words/models/kind_word.dart';
import 'package:miu/features/daily_kind_words/models/kind_word_category.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Hive
  await Hive.initFlutter();

  // Register adapters
  Hive.registerAdapter(JournalEntryAdapter());
  Hive.registerAdapter(MoodTypeAdapter());
  Hive.registerAdapter(KindWordAdapter());
  Hive.registerAdapter(KindWordCategoryAdapter());

  // Buka boxes
  await Hive.openBox<JournalEntry>(HiveBoxes.entries);
  await Hive.openBox<KindWord>(HiveBoxes.kindWords);
  await Hive.openBox(HiveBoxes.settings);

  runApp(const ProviderScope(child: MiuApp()));
}
