import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:miu/core/constants/app_constants.dart';

/// Provider untuk nama user.
final userNameProvider = Provider<String>((ref) {
  final box = Hive.box(HiveBoxes.settings);
  return (box.get(SettingsKeys.userName, defaultValue: 'Kamu') as String)
          .isEmpty
      ? 'Kamu'
      : box.get(SettingsKeys.userName, defaultValue: 'Kamu') as String;
});
