import '../../../../core/utils/result.dart';
import '../entities/event.dart';

abstract interface class EventRepository {
  Future<Result<List<Event>>> getEvents({
    String? query,
    String? category,
  });

  Future<Result<Event>> getEventById(String id);
}

