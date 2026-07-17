import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/analytics/screens/analytics_screen.dart';
import '../../features/auth/screens/auth_screen.dart';
import '../../features/auth/providers/auth_controller.dart';
import '../../features/calendar_alerts/screens/calendar_alerts_screen.dart';
import '../../features/onboarding/screens/onboarding_screen.dart';
import '../../features/splash/screens/splash_screen.dart';
import '../../features/outfits/screens/outfits_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/setup/screens/setup_wizard_screen.dart';
import '../../features/setup/providers/setup_controller.dart';
import '../../features/wardrobe/screens/wardrobe_screen.dart';
import '../../shared/widgets/app_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authSession = ref.watch(authSessionProvider);
  final setupComplete = ref.watch(setupCompleteProvider);

  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final session = authSession.asData?.value;
      final isAuthLoading = authSession.isLoading;
      final matchedLocation = state.matchedLocation;

      final isSplash = matchedLocation == '/splash';
      final isPublicRoute =
          matchedLocation == '/onboarding' || matchedLocation == '/auth';

      if (isAuthLoading || isSplash) return null;

      if (session == null && !isPublicRoute) {
        return '/onboarding';
      }

      if (session != null && setupComplete.isLoading) return null;

      final hasCompletedSetup = setupComplete.asData?.value ?? false;
      if (session != null && !hasCompletedSetup && matchedLocation != '/setup') {
        return '/setup';
      }

      if (session != null && hasCompletedSetup &&
          (isPublicRoute || matchedLocation == '/setup')) {
        return '/wardrobe';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(path: '/auth', builder: (context, state) => const AuthScreen()),
      GoRoute(
        path: '/setup',
        builder: (context, state) => const SetupWizardScreen(), // Wizard Page Hook
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/wardrobe',
                builder: (context, state) => const WardrobeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/outfits',
                builder: (context, state) => const OutfitsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/calendar',
                builder: (context, state) => const CalendarAlertsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/analytics',
                builder: (context, state) => const AnalyticsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
