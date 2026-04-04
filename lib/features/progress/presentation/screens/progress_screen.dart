import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/empty_state.dart';
import '../../../auth/presentation/providers/auth_state_provider.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authStateProvider);
    if (auth.status != AuthStatus.authenticated) {
      return const Scaffold(
        body: EmptyState(
          title: 'Log in to track progress',
          message:
              'Progress is a protected area. Log in to see stats, attendance, and challenge progress.',
          icon: Icons.lock_outline,
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.favorite_border),
              title: const Text('Wellness score'),
              subtitle: const Text('82 · Calm + Consistent (mock)'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.event_available_outlined),
              title: const Text('Event attendance'),
              subtitle: const Text('2 this month (mock)'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.flag_outlined),
              title: const Text('Challenge streak'),
              subtitle: const Text('5 days (mock)'),
            ),
          ),
        ],
      ),
    );
  }
}

