import '../../../../core/errors/failure.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/event.dart';
import '../../domain/repositories/event_repository.dart';
import '../datasources/event_local_datasource.dart';

class EventRepositoryImpl implements EventRepository {
  EventRepositoryImpl({required EventLocalDataSource localDataSource})
      : _local = localDataSource;

  final EventLocalDataSource _local;

  @override
  Future<Result<List<Event>>> getEvents({String? query, String? category}) async {
    try {
      final items = await _local.getEvents();
      final q = query?.trim().toLowerCase();
      final filtered = items.where((e) {
        final catOk = category == null || category.isEmpty || e.category == category;
        if (!catOk) return false;
        if (q == null || q.isEmpty) return true;
        return e.title.toLowerCase().contains(q) ||
            e.location.toLowerCase().contains(q) ||
            e.description.toLowerCase().contains(q);
      }).toList(growable: false);
      return Success(filtered);
    } catch (e) {
      return const Fail(NetworkFailure(message: 'Unable to load events.'));
    }
  }

  @override
  Future<Result<Event>> getEventById(String id) async {
    final res = await getEvents();
    return res.when(
      success: (items) {
        final match = items.where((e) => e.id == id).toList();
        if (match.isEmpty) {
          return const Fail(NotFoundFailure(message: 'Event not found.'));
        }
        return Success(match.first);
      },
      failure: (f) => Fail(f),
    );
  }
}

