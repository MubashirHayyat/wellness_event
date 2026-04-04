import 'package:equatable/equatable.dart';

class Trainer extends Equatable {
  const Trainer({
    required this.id,
    required this.name,
    required this.bio,
    required this.rating,
    required this.avatarUrl,
    required this.specialties,
  });

  final String id;
  final String name;
  final String bio;
  final double rating;
  final String avatarUrl;
  final List<String> specialties;

  @override
  List<Object?> get props => [id, name, bio, rating, avatarUrl, specialties];
}

