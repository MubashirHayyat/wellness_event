import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/auth/presentation/providers/auth_state_provider.dart';
import 'app_routes.dart';

class RouteGuards {
  RouteGuards._();

  static String? redirect({
    required Ref ref,
    required String location,
  }) {
    final auth = ref.read(authStateProvider);

    final isAuthRoute =
        location == AppRoutes.login || location == AppRoutes.signup;
    final isAppRoute = location.startsWith(AppRoutes.shell);

    if (auth.status == AuthStatus.unknown) {
      return location == AppRoutes.splash ? null : AppRoutes.splash;
    }

    // Protect "Progress" for non-authenticated users.
    if (location == AppRoutes.progress) {
      return auth.status == AuthStatus.authenticated ? null : AppRoutes.login;
    }

    // Authenticated users land in the app shell.
    if (auth.status == AuthStatus.authenticated) {
      if (isAuthRoute || location == AppRoutes.splash) return AppRoutes.home;
      return null;
    }

    // Guest / unauthenticated users can browse the app shell,
    // but should not stay on auth pages.
    final isGuestLike =
        auth.status == AuthStatus.guest || auth.status == AuthStatus.unauthenticated;

    if (isGuestLike) {
      if (location == AppRoutes.splash) return AppRoutes.home;
      if (isAuthRoute) return AppRoutes.home;
      if (!isAppRoute) return AppRoutes.home;
      return null;
    }

    return null;
  }
}

