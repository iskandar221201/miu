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
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cream,
        border: Border.all(color: AppColors.peach, width: 2.5),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (promptLabel != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                promptLabel!,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                  color: AppColors.rose,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          TextField(
            controller: controller,
            onChanged: onChanged,
            minLines: minLines,
            maxLines: maxLines,
            style: const TextStyle(
              fontFamily: 'Quicksand',
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: AppColors.ink,
              height: 1.75,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(
                fontFamily: 'Quicksand',
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: AppColors.inkMuted,
                fontStyle: FontStyle.italic,
              ),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }
}
