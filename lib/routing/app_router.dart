import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/signup_screen.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/community/presentation/screens/community_screen.dart';
import '../features/challenges/presentation/screens/challenges_screen.dart';
import '../features/blog/presentation/screens/blog_screen.dart';
import '../features/events/presentation/screens/event_details_screen.dart';
import '../features/events/presentation/screens/events_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/meditations/presentation/screens/meditations_screen.dart';
import '../features/profile/presentation/screens/profile_screen.dart';
import '../features/progress/presentation/screens/progress_screen.dart';
import '../features/trainers/presentation/screens/trainer_details_screen.dart';
import '../features/trainers/presentation/screens/trainers_screen.dart';
import 'app_routes.dart';
import 'route_guards.dart';
import '../features/auth/presentation/providers/auth_state_provider.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  // Ensure router redirects re-evaluate when auth state changes.
  ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    redirect: (context, state) =>
        RouteGuards.redirect(ref: ref, location: state.matchedLocation),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        pageBuilder: (_, state) => _fade(state, const SplashScreen()),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        pageBuilder: (_, state) => _fade(state, const LoginScreen()),
      ),
      GoRoute(
        path: AppRoutes.signup,
        name: 'signup',
        pageBuilder: (_, state) => _fade(state, const SignupScreen()),
      ),
      ShellRoute(
        builder: (_, __, child) => _AppShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            name: 'home',
            pageBuilder: (_, state) => _fade(state, const HomeScreen()),
          ),
          GoRoute(
            path: AppRoutes.events,
            name: 'events',
            pageBuilder: (_, state) => _fade(state, const EventsScreen()),
            routes: [
              GoRoute(
                path: ':id',
                name: 'event_details',
                pageBuilder: (_, state) => _fade(
                  state,
                  EventDetailsScreen(eventId: state.pathParameters['id']!),
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.challenges,
            name: 'challenges',
            pageBuilder: (_, state) => _fade(state, const ChallengesScreen()),
          ),
          GoRoute(
            path: AppRoutes.trainers,
            name: 'trainers',
            pageBuilder: (_, state) => _fade(state, const TrainersScreen()),
            routes: [
              GoRoute(
                path: ':id',
                name: 'trainer_details',
                pageBuilder: (_, state) => _fade(
                  state,
                  TrainerDetailsScreen(trainerId: state.pathParameters['id']!),
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.community,
            name: 'community',
            pageBuilder: (_, state) => _fade(state, const CommunityScreen()),
          ),
          GoRoute(
            path: AppRoutes.progress,
            name: 'progress',
            pageBuilder: (_, state) => _fade(state, const ProgressScreen()),
          ),
          GoRoute(
            path: AppRoutes.profile,
            name: 'profile',
            pageBuilder: (_, state) => _fade(state, const ProfileScreen()),
          ),
          GoRoute(
            path: AppRoutes.meditations,
            name: 'meditations',
            pageBuilder: (_, state) => _fade(state, const MeditationsScreen()),
          ),
          GoRoute(
            path: AppRoutes.blog,
            name: 'blog',
            pageBuilder: (_, state) => _fade(state, const BlogScreen()),
          ),
        ],
      ),
    ],
  );
});

CustomTransitionPage<void> _fade(GoRouterState state, Widget child) {
  final routeName = state.name ?? state.matchedLocation;
  // Debug logging for route changes.
  debugPrint('ZenWell Route -> $routeName');
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (_, animation, __, child) => FadeTransition(
      opacity: CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
      child: child,
    ),
  );
}

class _AppShell extends StatefulWidget {
  const _AppShell({required this.child});
  final Widget child;

  @override
  State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  int _indexFromLocation(BuildContext context) {
    final loc = GoRouterState.of(context).matchedLocation;
    if (loc.startsWith(AppRoutes.events)) return 1;
    if (loc.startsWith(AppRoutes.challenges)) return 2;
    if (loc.startsWith(AppRoutes.community)) return 3;
    if (loc.startsWith(AppRoutes.profile)) return 4;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final index = _indexFromLocation(context);
    final cs = Theme.of(context).colorScheme;
    final navBg = cs.surfaceContainerHighest;
    final border = cs.outline.withValues(alpha: 0.12);
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
          child: Material(
            elevation: 10,
            color: navBg,
            shadowColor: cs.shadow.withValues(alpha: 0.25),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(26),
              side: BorderSide(color: border),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: NavigationBar(
                backgroundColor: navBg,
                selectedIndex: index,
                indicatorColor: cs.secondaryContainer,
                labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
                onDestinationSelected: (i) {
                  switch (i) {
                    case 0:
                      context.go(AppRoutes.home);
                    case 1:
                      context.go(AppRoutes.events);
                    case 2:
                      context.go(AppRoutes.challenges);
                    case 3:
                      context.go(AppRoutes.community);
                    case 4:
                      context.go(AppRoutes.profile);
                  }
                },
                destinations: const [
                  NavigationDestination(
                      icon: Icon(Icons.home_outlined), label: 'Home'),
                  NavigationDestination(
                      icon: Icon(Icons.event_outlined), label: 'Events'),
                  NavigationDestination(
                      icon: Icon(Icons.flag_outlined), label: 'Challenges'),
                  NavigationDestination(
                      icon: Icon(Icons.forum_outlined), label: 'Community'),
                  NavigationDestination(
                      icon: Icon(Icons.person_outline), label: 'Profile'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

