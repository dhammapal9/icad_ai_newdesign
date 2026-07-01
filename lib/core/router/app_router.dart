import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/dashboard/screens/dashboard_screen.dart';
import '../../features/profile/screens/profile_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String profile = '/profile';
}

class AppRouter {
  static GoRouter router(BuildContext context) {
    return GoRouter(
      initialLocation: AppRoutes.splash,
      refreshListenable: context.read<AuthProvider>(),
      redirect: (context, state) {
        final auth = context.read<AuthProvider>();
        final loggedIn = auth.isAuthenticated;
        final loading = auth.status == AuthStatus.unknown;

        if (loading) return AppRoutes.splash;

        final goingToLogin = state.matchedLocation == AppRoutes.login;
        final onSplash = state.matchedLocation == AppRoutes.splash;

        if (!loggedIn && !goingToLogin) return AppRoutes.login;
        if (loggedIn && (goingToLogin || onSplash)) return AppRoutes.dashboard;
        return null;
      },
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: AppRoutes.dashboard,
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: AppRoutes.profile,
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    );
  }
}
