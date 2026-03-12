import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/theme/app_text_styles.dart';
import 'package:miu/features/profile/providers/profile_provider.dart';

/// Greeting header — "haii, [name]" + tanggal + avatar.
class GreetingHeader extends ConsumerWidget {
  const GreetingHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(userNameProvider);
    final now = DateTime.now();
    final months = [
      '',
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    final days = [
      '',
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu',
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 14, 28, 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  text: 'haii, ',
                  style: AppTextStyles.displayMedium,
                  children: [
                    TextSpan(
                      text: name,
                      style: AppTextStyles.displayMedium.copyWith(
                        color: AppColors.coral,
                      ),
                    ),
                    const TextSpan(text: ' 🤍'),
                  ],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${days[now.weekday]}, ${now.day} ${months[now.month]} · '
                'bagaimana harimu?',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.inkMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.blush, AppColors.coral],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text('🐱', style: TextStyle(fontSize: 20)),
            ),
          ),
        ],
      ),
    );
  }
}
