import 'package:miu/data/models/journal_entry.dart';

/// Abstract interface untuk akses journal data.
abstract class JournalRepository {
  Future<List<JournalEntry>> getAllEntries();
  Future<JournalEntry?> getEntryById(String id);
  Future<void> saveEntry(JournalEntry entry);
  Future<void> deleteEntry(String id);
  Stream<List<JournalEntry>> watchAllEntries();
}
