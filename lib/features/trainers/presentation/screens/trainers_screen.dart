import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/shimmer_box.dart';
import '../providers/trainers_provider.dart';

class TrainersScreen extends ConsumerWidget {
  const TrainersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trainers = ref.watch(popularTrainersProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Trainers')),
      body: SafeArea(
        child: trainers.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                ShimmerBox(height: 72, radius: 24),
                SizedBox(height: 12),
                ShimmerBox(height: 72, radius: 24),
                SizedBox(height: 12),
                ShimmerBox(height: 72, radius: 24),
              ],
            ),
          ),
          error: (e, _) => EmptyState(
            title: 'Unable to load trainers',
            message: e.toString(),
            action: FilledButton(
              onPressed: () => ref.invalidate(popularTrainersProvider),
              child: const Text('Retry'),
            ),
          ),
          data: (items) => ListView(
            padding: const EdgeInsets.only(bottom: 16),
            children: [
              for (final t in items)
                Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(t.name[0])),
                    title: Text(t.name),
                    subtitle: Text(
                      '${t.specialties.take(3).join(' · ')} · ${t.rating.toStringAsFixed(1)}★',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/app/trainers/${t.id}'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

