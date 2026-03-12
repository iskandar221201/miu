import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:miu/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:miu/core/theme/app_theme.dart';
import 'package:miu/core/theme/inherited_miu_theme.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/core/providers/locale_provider.dart';
import 'package:miu/core/providers/theme_provider.dart';
import 'package:miu/shared/widgets/miu_bottom_nav.dart';
import 'package:miu/features/home/presentation/home_screen.dart';
import 'package:miu/features/journal/presentation/journal_screen.dart';
import 'package:miu/features/journal/presentation/journal_detail_screen.dart';
import 'package:miu/features/insight/presentation/insight_screen.dart';
import 'package:miu/features/profile/presentation/profile_screen.dart';
import 'package:miu/features/profile/presentation/language_screen.dart';
import 'package:miu/features/profile/presentation/theme_screen.dart';
import 'package:miu/features/grounding_bridge/presentation/step1_feeling_screen.dart';
import 'package:miu/features/grounding_bridge/presentation/step2_fact_screen.dart';
import 'package:miu/features/grounding_bridge/presentation/step3_synthesis_screen.dart';
import 'package:miu/features/grounding_bridge/presentation/completion_screen.dart';
import 'package:miu/features/daily_kind_words/presentation/widgets/kind_words_manage_screen.dart';
import 'package:miu/features/onboarding/presentation/onboarding_screen.dart';

/// Navigasi key global untuk shell.
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

/// Apakah user sudah melewati onboarding?
bool _isOnboardingDone() {
  final box = Hive.box(HiveBoxes.settings);
  return box.get(SettingsKeys.onboardingDone, defaultValue: false) as bool;
}

/// GoRouter provider.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: _isOnboardingDone()
        ? AppRoutes.home
        : AppRoutes.onboarding,
    routes: [
      // Onboarding — di luar shell (tanpa bottom nav).
      GoRoute(
        path: AppRoutes.onboarding,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const OnboardingScreen(),
      ),
      // Shell route untuk bottom nav tabs.
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return _ShellScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: HomeScreen()),
          ),
          GoRoute(
            path: AppRoutes.journal,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: JournalScreen()),
          ),
          GoRoute(
            path: AppRoutes.insight,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: InsightScreen()),
          ),
          GoRoute(
            path: AppRoutes.profile,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: ProfileScreen()),
          ),
        ],
      ),
      // Grounding flow — di luar shell (tanpa bottom nav).
      GoRoute(
        path: AppRoutes.step1,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const Step1FeelingScreen(),
      ),
      GoRoute(
        path: AppRoutes.step2,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const Step2FactScreen(),
      ),
      GoRoute(
        path: AppRoutes.step3,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const Step3SynthesisScreen(),
      ),
      GoRoute(
        path: AppRoutes.completion,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CompletionScreen(),
      ),
      // Journal detail
      GoRoute(
        path: AppRoutes.journalDetail,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return JournalDetailScreen(entryId: id);
        },
      ),
      // Kind words manage
      GoRoute(
        path: AppRoutes.kindWordsManage,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const KindWordsManageScreen(),
      ),
      // Language options
      GoRoute(
        path: AppRoutes.profileLanguage,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const LanguageScreen(),
      ),
      // Theme switcher
      GoRoute(
        path: AppRoutes.profileTheme,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ThemeScreen(),
      ),
    ],
  );
});

/// MaterialApp utama Miu — wrapped dengan InheritedMiuTheme.
class MiuApp extends ConsumerWidget {
  const MiuApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final locale = ref.watch(appLocaleNotifierProvider);
    final miuTheme = ref.watch(miuThemeProvider);

    return InheritedMiuTheme(
      theme: miuTheme,
      child: MaterialApp.router(
        title: 'Miu Journal',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.fromMiuTheme(miuTheme),
        routerConfig: router,
        locale: locale,
        supportedLocales: const [Locale('en'), Locale('id')],
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        localeResolutionCallback: (locale, supportedLocales) {
          if (locale == null) return const Locale('en');
          for (final supported in supportedLocales) {
            if (locale.languageCode == supported.languageCode) return supported;
          }
          return const Locale('en');
        },
      ),
    );
  }
}

/// Shell scaffold dengan bottom nav.
class _ShellScaffold extends StatelessWidget {
  const _ShellScaffold({required this.child});

  final Widget child;

  int _currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    if (location.startsWith(AppRoutes.journal)) return 1;
    if (location.startsWith(AppRoutes.insight)) return 2;
    if (location.startsWith(AppRoutes.profile)) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: MiuBottomNav(
        currentIndex: _currentIndex(context),
        onTap: (index) {
          switch (index) {
            case 0:
              context.go(AppRoutes.home);
            case 1:
              context.go(AppRoutes.journal);
            case 2:
              context.go(AppRoutes.insight);
            case 3:
              context.go(AppRoutes.profile);
          }
        },
      ),
    );
  }
}
