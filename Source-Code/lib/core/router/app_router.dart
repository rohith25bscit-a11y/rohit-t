import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/app_settings_provider.dart';
import '../widgets/scaffold_with_nav.dart';
import '../../features/admin/admin_dashboard_screen.dart';
import '../../features/explore/explore_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/notices/notice_detail_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/profile/documents_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/simplify/assistant_screen.dart';
import '../../features/simplify/eligibility_screen.dart';
import '../../features/simplify/simplify_screen.dart';
import '../../features/tasks/tasks_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  final onboarded = ref.watch(
    appSettingsProvider.select((s) => s.onboardingCompleted),
  );

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: onboarded ? '/home' : '/onboarding',
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ScaffoldWithNav(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (_, __) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/explore',
                builder: (_, __) => const ExploreScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/simplify',
                builder: (_, __) => const SimplifyScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/tasks',
                builder: (_, __) => const TasksScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (_, __) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/notice/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            NoticeDetailScreen(noticeId: state.pathParameters['id'] ?? 'n1'),
      ),
      GoRoute(
        path: '/assistant',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, __) => const AssistantScreen(),
      ),
      GoRoute(
        path: '/eligibility',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, __) => const EligibilityScreen(),
      ),
      GoRoute(
        path: '/documents',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, __) => const DocumentsScreen(),
      ),
      GoRoute(
        path: '/admin',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, __) => const AdminDashboardScreen(),
      ),
    ],
  );
});
