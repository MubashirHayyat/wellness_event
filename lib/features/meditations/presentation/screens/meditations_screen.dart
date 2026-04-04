import 'package:flutter/material.dart';

class MeditationsScreen extends StatelessWidget {
  const MeditationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meditations')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Free Try: 3-Min Grounding Reset',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'A short breath-led snippet to release tension and reset focus. '
                    'Designed as a quick preview before full guided sessions.',
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Playing free meditation snippet (mock).'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.play_circle_outline),
                    label: const Text('Try free snippet'),
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.auto_awesome_outlined),
              title: const Text('Diamond Crystalline Key Notes'),
              subtitle: const Text(
                'Teaching and mentoring sessions highlighted for deep personal transformation.',
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.opacity_outlined),
              title: const Text('Water Fasting Program'),
              subtitle: const Text('Gentle protocol overview and guided checkpoints.'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.directions_walk_outlined),
              title: const Text('Walking Program'),
              subtitle:
                  const Text('Mindful walking plans for emotional and physical balance.'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
        ],
      ),
    );
  }
}

