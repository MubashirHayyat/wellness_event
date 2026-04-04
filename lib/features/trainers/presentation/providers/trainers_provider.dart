import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../domain/entities/trainer.dart';

final popularTrainersProvider = FutureProvider<List<Trainer>>((ref) async {
  final repo = ref.watch(trainerRepositoryProvider);
  final result = await repo.getPopularTrainers();
  return result.when(
    success: (data) => data,
    failure: (f) => throw Exception(f.message),
  );
});

final trainerByIdProvider =
    FutureProvider.family<Trainer, String>((ref, id) async {
  final repo = ref.watch(trainerRepositoryProvider);
  final result = await repo.getTrainerById(id);
  return result.when(
    success: (data) => data,
    failure: (f) => throw Exception(f.message),
  );
});

