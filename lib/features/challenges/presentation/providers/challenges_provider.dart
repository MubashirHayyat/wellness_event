import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../domain/entities/challenge.dart';

class ChallengesNotifier extends Notifier<AsyncValue<List<Challenge>>> {
  @override
  AsyncValue<List<Challenge>> build() {
    _load();
    return const AsyncLoading();
  }

  Future<void> _load() async {
    final repo = ref.read(challengeRepositoryProvider);
    final result = await repo.getChallenges();
    state = result.when(
      success: (data) => AsyncData(data),
      failure: (f) => AsyncError(Exception(f.message), StackTrace.current),
    );
  }

  Future<void> refresh() => _load();

  Future<void> join(String id) async {
    final prev = state.valueOrNull ?? const <Challenge>[];
    state = AsyncData(prev);
    final repo = ref.read(challengeRepositoryProvider);
    final result = await repo.joinChallenge(id);
    state = result.when(
      success: (updated) {
        final next = prev.map((c) => c.id == updated.id ? updated : c).toList();
        return AsyncData(next);
      },
      failure: (f) => AsyncError(Exception(f.message), StackTrace.current),
    );
  }

  Future<void> bumpProgress(String id, double delta) async {
    final prev = state.valueOrNull ?? const <Challenge>[];
    final current = prev.where((c) => c.id == id).toList();
    if (current.isEmpty) return;
    final nextProgress =
        (current.first.progress + delta).clamp(0.0, 1.0).toDouble();
    final repo = ref.read(challengeRepositoryProvider);
    final result = await repo.updateProgress(id, nextProgress);
    state = result.when(
      success: (updated) {
        final next = prev.map((c) => c.id == updated.id ? updated : c).toList();
        return AsyncData(next);
      },
      failure: (f) => AsyncError(Exception(f.message), StackTrace.current),
    );
  }
}

final challengesProvider =
    NotifierProvider<ChallengesNotifier, AsyncValue<List<Challenge>>>(
  ChallengesNotifier.new,
);

