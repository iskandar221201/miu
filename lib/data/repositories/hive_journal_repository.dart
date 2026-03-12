import 'dart:async';
import 'package:hive/hive.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/data/models/journal_entry.dart';
import 'journal_repository.dart';

/// Implementasi JournalRepository menggunakan Hive.
class HiveJournalRepository implements JournalRepository {
  Box<JournalEntry> get _box => Hive.box<JournalEntry>(HiveBoxes.entries);

  @override
  Future<List<JournalEntry>> getAllEntries() async {
    final entries = _box.values.toList();
    entries.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return entries;
  }

  @override
  Future<JournalEntry?> getEntryById(String id) async {
    return _box.get(id);
  }

  @override
  Future<void> saveEntry(JournalEntry entry) async {
    await _box.put(entry.id, entry);
  }

  @override
  Future<void> deleteEntry(String id) async {
    await _box.delete(id);
  }

  @override
  Stream<List<JournalEntry>> watchAllEntries() {
    // Initial value + listen to changes.
    final controller = StreamController<List<JournalEntry>>();

    // Emit current data.
    getAllEntries().then(controller.add);

    // Listen for changes.
    final subscription = _box.watch().listen((_) async {
      controller.add(await getAllEntries());
    });

    controller.onCancel = () {
      subscription.cancel();
    };

    return controller.stream;
  }
}
