import '../../../../core/utils/result.dart';
import '../entities/challenge.dart';

abstract interface class ChallengeRepository {
  Future<Result<List<Challenge>>> getChallenges();
  Future<Result<Challenge>> joinChallenge(String id);
  Future<Result<Challenge>> updateProgress(String id, double progress);
}

