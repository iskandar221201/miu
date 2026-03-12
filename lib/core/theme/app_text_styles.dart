import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Semua TextStyle constants Miu.
/// - Display/Heading: Nunito ExtraBold 800
/// - Body: Quicksand Regular/Medium
/// - UI Labels: Nunito Bold 700
class AppTextStyles {
  AppTextStyles._();

  static const TextStyle displayLarge = TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w800,
    fontSize: 28,
    color: AppColors.ink,
    height: 1.2,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w800,
    fontSize: 22,
    color: AppColors.ink,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: 'Quicksand',
    fontWeight: FontWeight.w500,
    fontSize: 15,
    color: AppColors.inkSoft,
    height: 1.75,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: 'Quicksand',
    fontWeight: FontWeight.w400,
    fontSize: 13,
    color: AppColors.inkSoft,
    height: 1.7,
  );

  static const TextStyle labelBold = TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w800,
    fontSize: 12,
    color: AppColors.inkSoft,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: 'Nunito',
    fontWeight: FontWeight.w700,
    fontSize: 10,
    color: AppColors.inkMuted,
    letterSpacing: 0.8,
  );
}
