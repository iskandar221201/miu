import 'package:flutter/material.dart';

/// Maskot Miu Blob berdasarkan Brand Kit v2.0
class MiuBlobMascot extends StatelessWidget {
  const MiuBlobMascot({
    super.key,
    required this.emoji,
    this.size = 130.0,
    this.color1 = const Color(0xFFFFCFBE), // Blush
    this.color2 = const Color(0xFFF4A99A), // Rose
    this.shadowColor = const Color(0xFFE8806E), // Coral
  });

  /// Emoji yang ditampilkan sebagai ekspresi wajah di dalam maskot
  final String emoji;

  /// Ukuran diameter utama maskot
  final double size;

  /// Warna linear gradient atas
  final Color color1;

  /// Warna linear gradient bawah
  final Color color2;

  /// Warna drop shadow (jika butuh shadow)
  final Color shadowColor;

  @override
  Widget build(BuildContext context) {
    // Rasio berdasarkan CSS brand kit (width: 130px)
    final double ear1Size = (36 / 130) * size;
    final double ear2Size = (28 / 130) * size;

    return SizedBox(
      width: size + (ear1Size * 0.4),
      height: size + (max(ear1Size, ear2Size) * 0.8),
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // Telinga kiri
          Positioned(
            top: 0,
            left: size * 0.12,
            child: Container(
              width: ear1Size,
              height: ear1Size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [color1, color2],
                ),
              ),
            ),
          ),
          // Telinga kanan
          Positioned(
            top: size * 0.03,
            right: size * 0.15,
            child: Container(
              width: ear2Size,
              height: ear2Size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [color1, color2],
                ),
              ),
            ),
          ),
          // Badan maskot
          Positioned(
            bottom: 0,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [color1, color2],
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.elliptical(size * 0.5, size * 0.6),
                  topRight: Radius.elliptical(size * 0.5, size * 0.6),
                  bottomLeft: Radius.elliptical(size * 0.5, size * 0.4),
                  bottomRight: Radius.elliptical(size * 0.5, size * 0.4),
                ),
                boxShadow: [
                  BoxShadow(
                    color: shadowColor.withValues(alpha: 0.3),
                    blurRadius: size * 0.28,
                    offset: Offset(0, size * 0.09),
                  ),
                  BoxShadow(
                    color: shadowColor.withValues(alpha: 0.2),
                    blurRadius: size * 0.09,
                    offset: Offset(0, size * 0.03),
                  ),
                ],
              ),
            ),
          ),
          // Ekspresi Wajah (Emoji)
          Positioned(
            bottom: size * 0.25,
            child: Text(
              emoji,
              style: TextStyle(fontSize: size * 0.4, height: 1.0),
            ),
          ),
        ],
      ),
    );
  }

  // Helper fungsi max biar tidak perlu import dart:math di file sederhana
  double max(double a, double b) => a > b ? a : b;
}
