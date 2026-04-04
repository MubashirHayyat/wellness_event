import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/shimmer_box.dart';
import '../providers/events_provider.dart';
import '../widgets/event_card.dart';

class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncEvents = ref.watch(eventsProvider);
    final query = ref.watch(eventsQueryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.tune_outlined),
            onSelected: (value) {
              ref.read(eventsQueryProvider.notifier).state =
                  query.copyWith(category: value == 'All' ? null : value);
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'All', child: Text('All categories')),
              PopupMenuItem(value: 'Yoga', child: Text('Yoga')),
              PopupMenuItem(value: 'Meditation', child: Text('Meditation')),
              PopupMenuItem(value: 'Fitness', child: Text('Fitness')),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => ref.invalidate(eventsProvider),
          child: ListView(
            padding: const EdgeInsets.only(bottom: 16),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    labelText: 'Search events',
                  ),
                  onChanged: (v) {
                    ref.read(eventsQueryProvider.notifier).state =
                        query.copyWith(query: v);
                  },
                ),
              ),
              asyncEvents.when(
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      ShimmerBox(height: 220, radius: 24),
                      SizedBox(height: 12),
                      ShimmerBox(height: 220, radius: 24),
                    ],
                  ),
                ),
                error: (e, _) => EmptyState(
                  title: 'Unable to load events',
                  message: e.toString(),
                  action: FilledButton(
                    onPressed: () => ref.invalidate(eventsProvider),
                    child: const Text('Retry'),
                  ),
                ),
                data: (events) {
                  if (events.isEmpty) {
                    return const EmptyState(
                      title: 'No events found',
                      message: 'Try a different search or category filter.',
                      icon: Icons.event_busy_outlined,
                    );
                  }
                  return Column(
                    children: [
                      for (final e in events)
                        EventCard(
                          event: e,
                          onTap: () => context.push('/app/events/${e.id}'),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

