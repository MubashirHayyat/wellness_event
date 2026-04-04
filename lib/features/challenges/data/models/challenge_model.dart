import '../../domain/entities/challenge.dart';

class ChallengeModel extends Challenge {
  const ChallengeModel({
    required super.id,
    required super.title,
    required super.description,
    required super.days,
    required super.joined,
    required super.progress,
  });

  factory ChallengeModel.fromJson(Map<String, dynamic> json) => ChallengeModel(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        days: (json['days'] as num).toInt(),
        joined: json['joined'] as bool,
        progress: (json['progress'] as num).toDouble(),
      );

  @override
  ChallengeModel copyWith({bool? joined, double? progress}) => ChallengeModel(
        id: id,
        title: title,
        description: description,
        days: days,
        joined: joined ?? this.joined,
        progress: progress ?? this.progress,
      );
}

