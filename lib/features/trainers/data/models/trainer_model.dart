import '../../domain/entities/trainer.dart';

class TrainerModel extends Trainer {
  const TrainerModel({
    required super.id,
    required super.name,
    required super.bio,
    required super.rating,
    required super.avatarUrl,
    required super.specialties,
  });

  factory TrainerModel.fromJson(Map<String, dynamic> json) => TrainerModel(
        id: json['id'] as String,
        name: json['name'] as String,
        bio: json['bio'] as String,
        rating: (json['rating'] as num).toDouble(),
        avatarUrl: json['avatarUrl'] as String,
        specialties: (json['specialties'] as List<dynamic>)
            .map((e) => e as String)
            .toList(growable: false),
      );
}

