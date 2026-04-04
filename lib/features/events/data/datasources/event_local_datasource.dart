import '../../../../core/mock/mock_json.dart';
import '../models/event_model.dart';

abstract interface class EventLocalDataSource {
  Future<List<EventModel>> getEvents();
}

class EventLocalDataSourceImpl implements EventLocalDataSource {
  @override
  Future<List<EventModel>> getEvents() async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    return mockEventsJson.map(EventModel.fromJson).toList(growable: false);
  }
}

