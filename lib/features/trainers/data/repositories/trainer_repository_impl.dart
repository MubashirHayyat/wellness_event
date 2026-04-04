import '../../../../core/errors/failure.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/trainer.dart';
import '../../domain/repositories/trainer_repository.dart';
import '../datasources/trainer_local_datasource.dart';

class TrainerRepositoryImpl implements TrainerRepository {
  TrainerRepositoryImpl({required TrainerLocalDataSource localDataSource})
      : _local = localDataSource;

  final TrainerLocalDataSource _local;

  @override
  Future<Result<List<Trainer>>> getPopularTrainers() async {
    try {
      final items = await _local.getTrainers();
      final sorted = [...items]..sort((a, b) => b.rating.compareTo(a.rating));
      return Success(sorted);
    } catch (_) {
      return const Fail(NetworkFailure(message: 'Unable to load trainers.'));
    }
  }

  @override
  Future<Result<Trainer>> getTrainerById(String id) async {
    final res = await getPopularTrainers();
    return res.when(
      success: (items) {
        final match = items.where((t) => t.id == id).toList();
        if (match.isEmpty) {
          return const Fail(NotFoundFailure(message: 'Trainer not found.'));
        }
        return Success(match.first);
      },
      failure: (f) => Fail(f),
    );
  }
}

