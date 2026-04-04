import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../domain/entities/event.dart';

class EventsQuery {
  const EventsQuery({this.query, this.category});
  final String? query;
  final String? category;

  EventsQuery copyWith({String? query, String? category}) =>
      EventsQuery(query: query ?? this.query, category: category ?? this.category);
}

final eventsQueryProvider = StateProvider<EventsQuery>((ref) {
  return const EventsQuery();
});

final eventsProvider = FutureProvider<List<Event>>((ref) async {
  final q = ref.watch(eventsQueryProvider);
  final repo = ref.watch(eventRepositoryProvider);
  final result = await repo.getEvents(query: q.query, category: q.category);
  return result.when(
    success: (data) => data,
    failure: (f) => throw Exception(f.message),
  );
});

final eventByIdProvider = FutureProvider.family<Event, String>((ref, id) async {
  final repo = ref.watch(eventRepositoryProvider);
  final result = await repo.getEventById(id);
  return result.when(
    success: (data) => data,
    failure: (f) => throw Exception(f.message),
  );
});

