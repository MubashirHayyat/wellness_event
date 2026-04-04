import '../../../../core/utils/result.dart';
import '../entities/trainer.dart';

abstract interface class TrainerRepository {
  Future<Result<List<Trainer>>> getPopularTrainers();
  Future<Result<Trainer>> getTrainerById(String id);
}

