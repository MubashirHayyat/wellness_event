import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/shimmer_box.dart';
import '../../../../routing/app_routes.dart';
import '../../../events/presentation/providers/events_provider.dart';
import '../../../events/presentation/widgets/event_card.dart';
import '../../../trainers/presentation/providers/trainers_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(eventsProvider);
    final trainers = ref.watch(popularTrainersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ZenWell'),
        actions: [
          IconButton(
            onPressed: () => context.go('/app/progress'),
            icon: const Icon(Icons.insights_outlined),
            tooltip: 'Progress',
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(eventsProvider);
            ref.invalidate(popularTrainersProvider);
          },
          child: ListView(
            padding: const EdgeInsets.only(bottom: 18),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                child: Text(
                  'Featured pathways',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
              Card(
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  leading: const Icon(Icons.auto_awesome_outlined),
                  title: const Text('Diamond Crystalline Key Notes'),
                  subtitle: const Text(
                    'Teaching + mentoring sessions, prominently highlighted.',
                  ),
                  trailing: FilledButton(
                    onPressed: () => context.push(AppRoutes.meditations),
                    child: const Text('Explore'),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: ListTile(
                          leading: const Icon(Icons.opacity_outlined),
                          title: const Text('Water Fasting'),
                          subtitle: const Text('Guided program'),
                          onTap: () => context.push(AppRoutes.meditations),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Card(
                        child: ListTile(
                          leading: const Icon(Icons.directions_walk_outlined),
                          title: const Text('Walking Program'),
                          subtitle: const Text('Daily rhythm'),
                          onTap: () => context.push(AppRoutes.meditations),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.menu_book_outlined),
                  title: const Text('Blog: Activations & Healing'),
                  subtitle: const Text(
                    'Coping strategy teasers posted 2-3 times a week.',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.blog),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                child: Text(
                  'Featured events',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
              events.when(
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: ShimmerBox(height: 220, radius: 24),
                ),
                error: (e, _) => EmptyState(
                  title: 'Couldn’t load featured events',
                  message: e.toString(),
                  action: FilledButton(
                    onPressed: () => ref.invalidate(eventsProvider),
                    child: const Text('Retry'),
                  ),
                ),
                data: (items) {
                  final featured = items.take(2).toList();
                  return Column(
                    children: [
                      for (final e in featured)
                        EventCard(
                          event: e,
                          onTap: () => context.push('/app/events/${e.id}'),
                        ),
                    ],
                  );
                },
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Row(
                  children: [
                    Text(
                      'Popular trainers',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => context.go('/app/trainers'),
                      child: const Text('See all'),
                    ),
                  ],
                ),
              ),
              trainers.when(
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      ShimmerBox(height: 72, radius: 24),
                      SizedBox(height: 12),
                      ShimmerBox(height: 72, radius: 24),
                    ],
                  ),
                ),
                error: (e, _) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(e.toString()),
                ),
                data: (items) => Column(
                  children: [
                    for (final t in items.take(3))
                      Card(
                        child: ListTile(
                          leading: CircleAvatar(child: Text(t.name[0])),
                          title: Text(t.name),
                          subtitle: Text(
                            '${t.specialties.take(2).join(' · ')} · ${t.rating.toStringAsFixed(1)}★',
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
            ],
          ),
        ),
      ),
    );
  }
}

