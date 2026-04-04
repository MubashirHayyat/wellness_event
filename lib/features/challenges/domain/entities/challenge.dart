import 'package:equatable/equatable.dart';

class Challenge extends Equatable {
  const Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.days,
    required this.joined,
    required this.progress, // 0..1
  });

  final String id;
  final String title;
  final String description;
  final int days;
  final bool joined;
  final double progress;

  @override
  List<Object?> get props => [id, title, description, days, joined, progress];

  Challenge copyWith({bool? joined, double? progress}) => Challenge(
        id: id,
        title: title,
        description: description,
        days: days,
        joined: joined ?? this.joined,
        progress: progress ?? this.progress,
      );
}

