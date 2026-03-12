import 'package:hive/hive.dart';
import 'mood_type.dart';

/// Model data utama untuk journal entry.
@HiveType(typeId: 0)
class JournalEntry extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late DateTime createdAt;

  @HiveField(2)
  late String feelingText;

  @HiveField(3)
  late String factText;

  @HiveField(4)
  String? reframeText;

  @HiveField(5)
  late MoodType mood;

  @HiveField(6)
  late List<String> tags;

  @HiveField(7)
  String? truthCheckAnswer;

  @HiveField(8)
  String? microPoetry;

  @HiveField(9)
  late bool isComplete;

  JournalEntry();

  /// Convenience constructor.
  JournalEntry.create({
    required this.id,
    required this.createdAt,
    required this.feelingText,
    required this.factText,
    this.reframeText,
    required this.mood,
    required this.tags,
    this.truthCheckAnswer,
    this.microPoetry,
    this.isComplete = false,
  });
}

/// Hand-written TypeAdapter for JournalEntry.
class JournalEntryAdapter extends TypeAdapter<JournalEntry> {
  @override
  final int typeId = 0;

  @override
  JournalEntry read(BinaryReader reader) {
    final numFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (int i = 0; i < numFields; i++) {
      final key = reader.readByte();
      final value = reader.read();
      fields[key] = value;
    }
    return JournalEntry()
      ..id = fields[0] as String
      ..createdAt = fields[1] as DateTime
      ..feelingText = fields[2] as String
      ..factText = fields[3] as String
      ..reframeText = fields[4] as String?
      ..mood = fields[5] as MoodType
      ..tags = (fields[6] as List).cast<String>()
      ..truthCheckAnswer = fields[7] as String?
      ..microPoetry = fields[8] as String?
      ..isComplete = fields[9] as bool;
  }

  @override
  void write(BinaryWriter writer, JournalEntry obj) {
    writer
      ..writeByte(10) // jumlah field
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.createdAt)
      ..writeByte(2)
      ..write(obj.feelingText)
      ..writeByte(3)
      ..write(obj.factText)
      ..writeByte(4)
      ..write(obj.reframeText)
      ..writeByte(5)
      ..write(obj.mood)
      ..writeByte(6)
      ..write(obj.tags)
      ..writeByte(7)
      ..write(obj.truthCheckAnswer)
      ..writeByte(8)
      ..write(obj.microPoetry)
      ..writeByte(9)
      ..write(obj.isComplete);
  }
}
