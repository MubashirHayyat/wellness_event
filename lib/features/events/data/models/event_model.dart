import '../../domain/entities/event.dart';

class EventModel extends Event {
  const EventModel({
    required super.id,
    required super.title,
    required super.category,
    required super.dateTimeIso,
    required super.location,
    required super.trainerId,
    required super.imageUrl,
    required super.description,
    required super.durationMinutes,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) => EventModel(
        id: json['id'] as String,
        title: json['title'] as String,
        category: json['category'] as String,
        dateTimeIso: json['dateTimeIso'] as String,
        location: json['location'] as String,
        trainerId: json['trainerId'] as String,
        imageUrl: json['imageUrl'] as String,
        description: json['description'] as String,
        durationMinutes: (json['durationMinutes'] as num).toInt(),
      );
}

