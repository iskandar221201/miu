import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/features/daily_kind_words/data/kind_words_repository.dart';
import 'package:miu/features/daily_kind_words/data_impl/hive_kind_words_repository.dart';
import 'package:miu/features/daily_kind_words/models/kind_word.dart';

/// Provider untuk KindWordsRepository.
final kindWordsRepositoryProvider = Provider<KindWordsRepository>((ref) {
  return HiveKindWordsRepository();
});

/// Provider untuk kata hari ini.
final todayKindWordProvider = FutureProvider.family<KindWord, BuildContext>((
  ref,
  context,
) async {
  final repo = ref.watch(kindWordsRepositoryProvider);
  return repo.getTodayWord(context);
});

/// Provider untuk custom words user.
final customKindWordsProvider = FutureProvider<List<KindWord>>((ref) async {
  final repo = ref.watch(kindWordsRepositoryProvider);
  return repo.getCustomWords();
});
