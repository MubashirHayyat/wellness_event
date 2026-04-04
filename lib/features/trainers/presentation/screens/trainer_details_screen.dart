import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/shimmer_box.dart';
import '../providers/trainers_provider.dart';

class TrainerDetailsScreen extends ConsumerWidget {
  const TrainerDetailsScreen({super.key, required this.trainerId});
  final String trainerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trainer = ref.watch(trainerByIdProvider(trainerId));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trainer'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: trainer.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerBox(height: 90, radius: 24),
                SizedBox(height: 12),
                ShimmerBox(height: 18, width: 220),
                SizedBox(height: 8),
                ShimmerBox(height: 14, width: 260),
                SizedBox(height: 16),
                ShimmerBox(height: 120, radius: 24),
              ],
            ),
          ),
          error: (e, _) => Center(child: Text(e.toString())),
          data: (t) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      CircleAvatar(radius: 26, child: Text(t.name[0])),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontWeight: FontWeight.w800)),
                            const SizedBox(height: 4),
                            Text('${t.rating.toStringAsFixed(1)}★ · ${t.specialties.join(' · ')}',
                                maxLines: 1, overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text('About', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(t.bio),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.event_available_outlined),
                  title: const Text('Upcoming events'),
                  subtitle: const Text('Mock list in MVP (wire to events next).'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

