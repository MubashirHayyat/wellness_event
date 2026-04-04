import 'package:equatable/equatable.dart';

class Event extends Equatable {
  const Event({
    required this.id,
    required this.title,
    required this.category,
    required this.dateTimeIso,
    required this.location,
    required this.trainerId,
    required this.imageUrl,
    required this.description,
    required this.durationMinutes,
  });

  final String id;
  final String title;
  final String category;
  final String dateTimeIso;
  final String location;
  final String trainerId;
  final String imageUrl;
  final String description;
  final int durationMinutes;

  @override
  List<Object?> get props => [
        id,
        title,
        category,
        dateTimeIso,
        location,
        trainerId,
        imageUrl,
        description,
        durationMinutes,
      ];
}

