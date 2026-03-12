import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/data/models/journal_entry.dart';
import 'package:miu/data/repositories/journal_repository.dart';
import 'package:miu/data/repositories/hive_journal_repository.dart';

/// Provider untuk JournalRepository.
final journalRepositoryProvider = Provider<JournalRepository>((ref) {
  return HiveJournalRepository();
});

/// Provider untuk daftar semua entries (sorted terbaru dulu).
final journalListProvider = FutureProvider<List<JournalEntry>>((ref) async {
  final repo = ref.watch(journalRepositoryProvider);
  return repo.getAllEntries();
});

/// Provider untuk detail entry by ID.
final journalDetailProvider = FutureProvider.family<JournalEntry?, String>((
  ref,
  id,
) async {
  final repo = ref.watch(journalRepositoryProvider);
  return repo.getEntryById(id);
});
