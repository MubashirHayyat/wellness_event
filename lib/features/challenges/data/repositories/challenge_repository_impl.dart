import '../../../../core/errors/failure.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/challenge.dart';
import '../../domain/repositories/challenge_repository.dart';
import '../datasources/challenge_local_datasource.dart';

class ChallengeRepositoryImpl implements ChallengeRepository {
  ChallengeRepositoryImpl({required ChallengeLocalDataSource localDataSource})
      : _local = localDataSource;

  final ChallengeLocalDataSource _local;

  @override
  Future<Result<List<Challenge>>> getChallenges() async {
    try {
      final items = await _local.getChallenges();
      return Success(items);
    } catch (_) {
      return const Fail(NetworkFailure(message: 'Unable to load challenges.'));
    }
  }

  @override
  Future<Result<Challenge>> joinChallenge(String id) async {
    try {
      final existing = await _local.getById(id);
      if (existing == null) {
        return const Fail(NotFoundFailure(message: 'Challenge not found.'));
      }
      final updated = existing.copyWith(joined: true, progress: 0.0);
      await _local.upsert(updated);
      return Success(updated);
    } catch (_) {
      return const Fail(NetworkFailure(message: 'Unable to join challenge.'));
    }
  }

  @override
  Future<Result<Challenge>> updateProgress(String id, double progress) async {
    try {
      final existing = await _local.getById(id);
      if (existing == null) {
        return const Fail(NotFoundFailure(message: 'Challenge not found.'));
      }
      final clamped = progress.clamp(0.0, 1.0).toDouble();
      final updated = existing.copyWith(progress: clamped);
      await _local.upsert(updated);
      return Success(updated);
    } catch (_) {
      return const Fail(NetworkFailure(message: 'Unable to update progress.'));
    }
  }
}

