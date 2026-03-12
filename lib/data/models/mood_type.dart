import 'package:flutter/widgets.dart';
import 'package:hive/hive.dart';
import 'package:miu/l10n/app_localizations.dart';

/// Enum mood yang tersedia di Miu.
@HiveType(typeId: 1)
enum MoodType {
  @HiveField(0)
  anxious,

  @HiveField(1)
  sad,

  @HiveField(2)
  angry,

  @HiveField(3)
  empty,

  @HiveField(4)
  worried,

  @HiveField(5)
  tired,

  @HiveField(6)
  calm,

  @HiveField(7)
  happy,
}

/// Hand-written TypeAdapter for MoodType enum.
class MoodTypeAdapter extends TypeAdapter<MoodType> {
  @override
  final int typeId = 1;

  @override
  MoodType read(BinaryReader reader) {
    final index = reader.readByte();
    return MoodType.values[index];
  }

  @override
  void write(BinaryWriter writer, MoodType obj) {
    writer.writeByte(obj.index);
  }
}

/// Extension untuk UI display.
extension MoodTypeExt on MoodType {
  String get emoji {
    switch (this) {
      case MoodType.anxious:
        return '😰';
      case MoodType.sad:
        return '😢';
      case MoodType.angry:
        return '😡';
      case MoodType.empty:
        return '🌫️';
      case MoodType.worried:
        return '😟';
      case MoodType.tired:
        return '🥱';
      case MoodType.calm:
        return '😌';
      case MoodType.happy:
        return '😊';
    }
  }

  String toLocalizedString(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    switch (this) {
      case MoodType.anxious:
        return l10n.moodAnxious;
      case MoodType.sad:
        return l10n.moodSad;
      case MoodType.angry:
        return l10n.moodAngry;
      case MoodType.empty:
        return l10n.moodEmpty;
      case MoodType.worried:
        return l10n.moodWorried;
      case MoodType.tired:
        return l10n.moodTired;
      case MoodType.calm:
        return l10n.moodCalm;
      case MoodType.happy:
        return l10n.moodHappy;
    }
  }

  String get label {
    return switch (this) {
      MoodType.anxious => 'cemas',
      MoodType.sad => 'sedih',
      MoodType.angry => 'kesal',
      MoodType.empty => 'kosong',
      MoodType.worried => 'khawatir',
      MoodType.tired => 'lelah',
      MoodType.calm => 'tenang',
      MoodType.happy => 'senang',
    };
  }

  /// Warna background untuk mood dot.
  int get colorValue {
    return switch (this) {
      MoodType.anxious => 0xFFFFF3D6,
      MoodType.sad => 0xFFEDE6FF,
      MoodType.angry => 0xFFFFE8DC,
      MoodType.empty => 0xFFD6EEFF,
      MoodType.worried => 0xFFFFE8DC,
      MoodType.tired => 0xFFFFCFBE,
      MoodType.calm => 0xFFD4E8D0,
      MoodType.happy => 0xFFFFE8DC,
    };
  }
}
