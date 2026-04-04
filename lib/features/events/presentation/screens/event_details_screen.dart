import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/shimmer_box.dart';
import '../../../trainers/presentation/providers/trainers_provider.dart';
import '../providers/events_provider.dart';

class EventDetailsScreen extends ConsumerWidget {
  const EventDetailsScreen({super.key, required this.eventId});
  final String eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncEvent = ref.watch(eventByIdProvider(eventId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Event'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: asyncEvent.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                ShimmerBox(height: 220, radius: 24),
                SizedBox(height: 12),
                ShimmerBox(height: 22, width: 260),
                SizedBox(height: 8),
                ShimmerBox(height: 16, width: 180),
                SizedBox(height: 16),
                ShimmerBox(height: 120, radius: 24),
              ],
            ),
          ),
          error: (e, _) => Center(child: Text(e.toString())),
          data: (event) {
            final trainer = ref.watch(trainerByIdProvider(event.trainerId));
            return ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                Hero(
                  tag: 'event_${event.id}',
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: CachedNetworkImage(
                        imageUrl: event.imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        event.title,
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.place_outlined, size: 18),
                          const SizedBox(width: 6),
                          Expanded(child: Text(event.location)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.schedule_outlined, size: 18),
                          const SizedBox(width: 6),
                          Text('${event.durationMinutes} minutes'),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .secondaryContainer,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(event.category),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text('About',
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(event.description),
                      const SizedBox(height: 16),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: trainer.when(
                            loading: () => const Row(
                              children: [
                                ShimmerBox(height: 44, width: 44, radius: 22),
                                SizedBox(width: 12),
                                Expanded(child: ShimmerBox(height: 16)),
                              ],
                            ),
                            error: (e, _) => Text(e.toString()),
                            data: (t) => Row(
                              children: [
                                CircleAvatar(
                                  radius: 22,
                                  backgroundImage:
                                      CachedNetworkImageProvider(t.avatarUrl),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(t.name,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w700)),
                                      Text(
                                        'Rating ${t.rating.toStringAsFixed(1)} · ${t.specialties.take(2).join(' • ')}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => context.push('/app/trainers/${t.id}'),
                                  icon: const Icon(Icons.chevron_right),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      FilledButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Joined event (mock).')),
                          );
                        },
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text('Join event'),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

