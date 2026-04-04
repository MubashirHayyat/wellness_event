import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/presentation/providers/auth_state_provider.dart';
import '../providers/theme_mode_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authStateProvider);
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person_outline)),
              title: Text(
                auth.status == AuthStatus.authenticated ? 'Zen Member' : 'Guest',
              ),
              subtitle: Text(
                auth.status == AuthStatus.authenticated
                    ? 'demo@zenwell.app'
                    : 'Browsing as guest',
              ),
            ),
          ),
          Card(
            child: SwitchListTile(
              value: themeMode == ThemeMode.dark,
              onChanged: (_) => ref.read(themeModeProvider.notifier).toggle(),
              title: const Text('Dark mode'),
              secondary: const Icon(Icons.dark_mode_outlined),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.emoji_events_outlined),
              title: const Text('Achievements'),
              subtitle: const Text('Starter · Consistency (mock)'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.history_outlined),
              title: const Text('Event history'),
              subtitle: const Text('2 attended (mock)'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: FilledButton.icon(
              onPressed: () => ref.read(authStateProvider.notifier).logout(),
              icon: const Icon(Icons.logout),
              label: Text(
                auth.status == AuthStatus.authenticated ? 'Log out' : 'Return to login',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

