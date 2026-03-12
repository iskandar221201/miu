import 'package:hive/hive.dart';
import 'kind_word_category.dart';

/// Model data untuk kind word.
@HiveType(typeId: 2)
class KindWord extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String text;

  @HiveField(2)
  late KindWordCategory category;

  @HiveField(3)
  late bool isDefault;

  @HiveField(4)
  late DateTime createdAt;

  KindWord();

  KindWord.create({
    required this.id,
    required this.text,
    required this.category,
    required this.isDefault,
    required this.createdAt,
  });
}

/// Hand-written TypeAdapter for KindWord.
class KindWordAdapter extends TypeAdapter<KindWord> {
  @override
  final int typeId = 2;

  @override
  KindWord read(BinaryReader reader) {
    final numFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (int i = 0; i < numFields; i++) {
      final key = reader.readByte();
      final value = reader.read();
      fields[key] = value;
    }
    return KindWord()
      ..id = fields[0] as String
      ..text = fields[1] as String
      ..category = fields[2] as KindWordCategory
      ..isDefault = fields[3] as bool
      ..createdAt = fields[4] as DateTime;
  }

  @override
  void write(BinaryWriter writer, KindWord obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.text)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.isDefault)
      ..writeByte(4)
      ..write(obj.createdAt);
  }
}
