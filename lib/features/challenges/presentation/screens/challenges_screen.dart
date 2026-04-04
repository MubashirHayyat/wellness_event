import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/shimmer_box.dart';
import '../providers/challenges_provider.dart';

class ChallengesScreen extends ConsumerWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(challengesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Challenges')),
      body: SafeArea(
        child: state.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                ShimmerBox(height: 120, radius: 24),
                SizedBox(height: 12),
                ShimmerBox(height: 120, radius: 24),
              ],
            ),
          ),
          error: (e, _) => EmptyState(
            title: 'Unable to load challenges',
            message: e.toString(),
            action: FilledButton(
              onPressed: () => ref.read(challengesProvider.notifier).refresh(),
              child: const Text('Retry'),
            ),
          ),
          data: (items) {
            if (items.isEmpty) {
              return const EmptyState(
                title: 'No challenges yet',
                message: 'Check back soon for new wellness challenges.',
                icon: Icons.flag_outlined,
              );
            }
            return RefreshIndicator(
              onRefresh: () => ref.read(challengesProvider.notifier).refresh(),
              child: ListView(
                padding: const EdgeInsets.only(bottom: 16),
                children: [
                  for (final c in items)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    c.title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w800),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .secondaryContainer,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text('${c.days} days'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(c.description),
                            const SizedBox(height: 12),
                            LinearProgressIndicator(
                              value: c.progress,
                              minHeight: 8,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: FilledButton(
                                    onPressed: c.joined
                                        ? null
                                        : () => ref
                                            .read(challengesProvider.notifier)
                                            .join(c.id),
                                    child: Text(c.joined ? 'Joined' : 'Join'),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                OutlinedButton(
                                  onPressed: c.joined
                                      ? () => ref
                                          .read(challengesProvider.notifier)
                                          .bumpProgress(c.id, 0.1)
                                      : null,
                                  child: const Text('+10%'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

