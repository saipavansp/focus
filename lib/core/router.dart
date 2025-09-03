import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/shell/main_shell.dart';
import '../data/repos/settings_repo.dart';
import '../features/gate/gate_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/onboarding/permissions_screen.dart';
import '../features/onboarding/pick_apps_screen.dart';
import '../features/onboarding/choose_task_screen.dart';
import '../features/onboarding/steps/goal_screen.dart';
import '../features/onboarding/steps/motivation_screen.dart';
import '../features/onboarding/steps/age_screen.dart';
import '../features/onboarding/steps/profession_screen.dart';

final router = GoRouter(
  initialLocation: '/',
  redirect: (context, state) async {
    final s = await SettingsRepo().load();
    if (state.uri.path == '/' && s.onboardingCompleted) {
      return '/home';
    }
    return null;
  },
  routes: [
    GoRoute(path: '/', builder: (c, s) => const OnboardingScreen()),
    GoRoute(path: '/home', builder: (c, s) => const MainShell()),
    GoRoute(path: '/onboarding', builder: (c, s) => const OnboardingScreen()),
    GoRoute(path: '/onboarding/goal', builder: (c, s) => const GoalScreen()),
    GoRoute(path: '/onboarding/motivation', builder: (c, s) => const MotivationScreen()),
    GoRoute(path: '/onboarding/age', builder: (c, s) => const AgeScreen()),
    GoRoute(path: '/onboarding/profession', builder: (c, s) => const ProfessionScreen()),
    GoRoute(path: '/onboarding/permissions', builder: (c, s) => const PermissionsScreen()),
    GoRoute(path: '/onboarding/pick-apps', builder: (c, s) => const PickAppsScreen()),
    GoRoute(path: '/onboarding/choose-task', builder: (c, s) => const ChooseTaskScreen()),
    GoRoute(
        path: '/gate',
        builder: (c, s) {
          final app = s.uri.queryParameters['app'];
          return GateScreen(platformId: app ?? 'unknown');
        }),
  ],
);
