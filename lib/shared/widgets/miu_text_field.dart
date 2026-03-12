import 'package:flutter/material.dart';
import 'package:miu/core/theme/app_colors.dart';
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (promptLabel != null)
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              promptLabel!,
              style: const TextStyle(
                fontFamily: 'Nunito',
                fontWeight: FontWeight.w800,
                fontSize: 13,
                color: AppColors.coral,
                letterSpacing: 0.5,
              ),
            ),
          ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.warmWhite,
            border: Border.all(color: AppColors.peach, width: 2.5),
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            minLines: minLines,
            maxLines: maxLines,
            style: const TextStyle(
              fontFamily: 'Quicksand',
              fontWeight: FontWeight.w600,
              fontSize: 15,
              color: AppColors.ink,
              height: 1.6,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(
                fontFamily: 'Quicksand',
                fontWeight: FontWeight.w500,
                fontSize: 15,
                color: AppColors.inkMuted,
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
