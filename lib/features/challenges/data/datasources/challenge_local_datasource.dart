import '../../../../core/mock/mock_json.dart';
import '../models/challenge_model.dart';

abstract interface class ChallengeLocalDataSource {
  Future<List<ChallengeModel>> getChallenges();
  Future<ChallengeModel?> getById(String id);
  Future<ChallengeModel> upsert(ChallengeModel model);
}

class ChallengeLocalDataSourceImpl implements ChallengeLocalDataSource {
  ChallengeLocalDataSourceImpl();

  late final List<ChallengeModel> _store = mockChallengesJson
      .map(ChallengeModel.fromJson)
      .toList(growable: true);

  @override
  Future<List<ChallengeModel>> getChallenges() async {
    await Future<void>.delayed(const Duration(milliseconds: 420));
    return List<ChallengeModel>.unmodifiable(_store);
  }

  @override
  Future<ChallengeModel?> getById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    for (final c in _store) {
      if (c.id == id) return c;
    }
    return null;
  }

  @override
  Future<ChallengeModel> upsert(ChallengeModel model) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final idx = _store.indexWhere((c) => c.id == model.id);
    if (idx == -1) {
      _store.add(model);
    } else {
      _store[idx] = model;
    }
    return model;
  }
}

