import '../../../../core/mock/mock_json.dart';
import '../models/trainer_model.dart';

abstract interface class TrainerLocalDataSource {
  Future<List<TrainerModel>> getTrainers();
}

class TrainerLocalDataSourceImpl implements TrainerLocalDataSource {
  @override
  Future<List<TrainerModel>> getTrainers() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return mockTrainersJson.map(TrainerModel.fromJson).toList(growable: false);
  }
}

