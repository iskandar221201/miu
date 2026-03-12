import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/theme/app_colors.dart';
import 'package:miu/core/theme/app_text_styles.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/features/home/presentation/widgets/greeting_header.dart';
import 'package:miu/features/home/presentation/widgets/grounding_card.dart';
import 'package:miu/features/home/presentation/widgets/mood_calendar_strip.dart';
import 'package:miu/features/home/presentation/widgets/recent_entries_list.dart';
import 'package:miu/features/daily_kind_words/presentation/widgets/kind_words_card.dart';
import 'package:miu/core/extensions/context_ext.dart'; // Added import

/// Home screen utama Miu.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GreetingHeader(),
              const KindWordsCard(),
              GroundingCard(onTap: () => context.push(AppRoutes.step1)),
              Padding(
                // Changed to non-const to allow context.l10n
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: _SectionHeading(
                  title: context
                      .l10n
                      .homeMoodWeekTitle, // Replaced hardcoded string
                  actionLabel:
                      context.l10n.homeMoodSeeAll, // Replaced hardcoded string
                ),
              ),
              const MoodCalendarStrip(),
              const _DashedDivider(),
              Padding(
                // Changed to non-const to allow context.l10n
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: _SectionHeading(
                  title:
                      context.l10n.homeRecentTitle, // Replaced hardcoded string
                  actionLabel:
                      context.l10n.homeMoodSeeAll, // Replaced hardcoded string
                ),
              ),
              const RecentEntriesList(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, this.actionLabel});

  final String title;
  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextStyles.labelBold.copyWith(
              fontSize: 14,
              color: AppColors.ink,
            ),
          ),
          if (actionLabel != null)
            Text(
              actionLabel!,
              style: const TextStyle(
                fontFamily: 'Nunito',
                fontWeight: FontWeight.w700,
                fontSize: 11,
                color: AppColors.coral,
              ),
            ),
        ],
      ),
    );
  }
}

class _DashedDivider extends StatelessWidget {
  const _DashedDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        color: AppColors.peach,
      ),
    );
  }
}
