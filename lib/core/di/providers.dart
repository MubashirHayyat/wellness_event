import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/challenges/data/datasources/challenge_local_datasource.dart';
import '../../features/challenges/data/repositories/challenge_repository_impl.dart';
import '../../features/challenges/domain/repositories/challenge_repository.dart';
import '../../features/events/data/datasources/event_local_datasource.dart';
import '../../features/events/data/repositories/event_repository_impl.dart';
import '../../features/events/domain/repositories/event_repository.dart';
import '../../features/trainers/data/datasources/trainer_local_datasource.dart';
import '../../features/trainers/data/repositories/trainer_repository_impl.dart';
import '../../features/trainers/domain/repositories/trainer_repository.dart';

final eventRepositoryProvider = Provider<EventRepository>((ref) {
  return EventRepositoryImpl(localDataSource: EventLocalDataSourceImpl());
});

final trainerRepositoryProvider = Provider<TrainerRepository>((ref) {
  return TrainerRepositoryImpl(localDataSource: TrainerLocalDataSourceImpl());
});

final challengeRepositoryProvider = Provider<ChallengeRepository>((ref) {
  return ChallengeRepositoryImpl(localDataSource: ChallengeLocalDataSourceImpl());
});

