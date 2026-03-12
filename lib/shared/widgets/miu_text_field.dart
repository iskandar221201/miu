import 'package:flutter/material.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/constants/app_constants.dart';

/// Styled text input / textarea Miu.
class MiuTextField extends StatelessWidget {
  const MiuTextField({
    super.key,
    this.controller,
    this.hintText,
    this.promptLabel,
    this.minLines = 5,
    this.maxLines = 8,
    this.onChanged,
  });

  final TextEditingController? controller;
  final String? hintText;
  final String? promptLabel;
  final int minLines;
  final int maxLines;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (promptLabel != null)
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              promptLabel!,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontWeight: FontWeight.w800,
                fontSize: 13,
                color: theme.primary,
                letterSpacing: 0.5,
              ),
            ),
          ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.surface,
            border: Border.all(color: theme.surfaceAlt, width: 2.5),
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            minLines: minLines,
            maxLines: maxLines,
            style: TextStyle(
              fontFamily: 'Quicksand',
              fontWeight: FontWeight.w600,
              fontSize: 15,
              color: theme.textPrimary,
              height: 1.6,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(
                fontFamily: 'Quicksand',
                fontWeight: FontWeight.w500,
                fontSize: 15,
                color: theme.textMuted,
                fontStyle: FontStyle.italic,
              ),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
      ],
    );
  }
}
