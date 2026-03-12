import 'package:hive/hive.dart';

/// Kategori kind words.
@HiveType(typeId: 3)
enum KindWordCategory {
  @HiveField(0)
  validation, // ✨ Validasi & Ketenangan

  @HiveField(1)
  grounding, // ⚓ Grounding (Realita)

  @HiveField(2)
  warmth, // 🐱 Sapaan Hangat
}

extension KindWordCategoryExt on KindWordCategory {
  String get emoji {
    return switch (this) {
      KindWordCategory.validation => '✨',
      KindWordCategory.grounding => '⚓',
      KindWordCategory.warmth => '🐱',
    };
  }

  String get label {
    return switch (this) {
      KindWordCategory.validation => 'Validasi',
      KindWordCategory.grounding => 'Grounding',
      KindWordCategory.warmth => 'Sapaan',
    };
  }
}

/// Hand-written TypeAdapter for KindWordCategory enum.
class KindWordCategoryAdapter extends TypeAdapter<KindWordCategory> {
  @override
  final int typeId = 3;

  @override
  KindWordCategory read(BinaryReader reader) {
    final index = reader.readByte();
    return KindWordCategory.values[index];
  }

  @override
  void write(BinaryWriter writer, KindWordCategory obj) {
    writer.writeByte(obj.index);
  }
}
