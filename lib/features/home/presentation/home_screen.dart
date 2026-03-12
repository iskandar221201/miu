import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/features/home/presentation/widgets/greeting_header.dart';
import 'package:miu/features/home/presentation/widgets/grounding_card.dart';
import 'package:miu/features/home/presentation/widgets/mood_calendar_strip.dart';
import 'package:miu/features/home/presentation/widgets/recent_entries_list.dart';
import 'package:miu/features/daily_kind_words/presentation/widgets/kind_words_card.dart';
import 'package:miu/core/extensions/context_ext.dart';

/// Home screen utama Miu.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _requestNotificationPermission();
  }

  Future<void> _requestNotificationPermission() async {
    final status = await Permission.notification.status;
    if (status.isDenied) {
      await Permission.notification.request();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);

    return Scaffold(
      backgroundColor: theme.background,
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
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: _SectionHeading(
                  title: context.l10n.homeMoodWeekTitle,
                  actionLabel: context.l10n.homeMoodSeeAll,
                ),
              ),
              const MoodCalendarStrip(),
              const _DashedDivider(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: _SectionHeading(
                  title: context.l10n.homeRecentTitle,
                  actionLabel: context.l10n.homeMoodSeeAll,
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
    final theme = MiuTheme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: theme.labelBold.copyWith(
              fontSize: 14,
              color: theme.textPrimary,
            ),
          ),
          if (actionLabel != null)
            Text(
              actionLabel!,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontWeight: FontWeight.w700,
                fontSize: 11,
                color: theme.primary,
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
    final theme = MiuTheme.of(context);

    return Container(
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        color: theme.surfaceAlt,
      ),
    );
  }
}
