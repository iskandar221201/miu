import 'package:flutter/material.dart';
import 'miu_theme.dart';

/// InheritedWidget untuk distribusi MiuTheme ke seluruh widget tree.
class InheritedMiuTheme extends InheritedWidget {
  const InheritedMiuTheme({
    super.key,
    required this.theme,
    required super.child,
  });

  final MiuTheme theme;

  static InheritedMiuTheme of(BuildContext context) {
    final result = context
        .dependOnInheritedWidgetOfExactType<InheritedMiuTheme>();
    assert(result != null, 'InheritedMiuTheme not found in widget tree');
    return result!;
  }

  @override
  bool updateShouldNotify(InheritedMiuTheme old) => theme != old.theme;
}
