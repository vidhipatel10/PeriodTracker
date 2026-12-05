import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cycle_care/models/cycle.dart';
import 'package:cycle_care/repositories/cycle_repository.dart';
import 'package:hive/hive.dart';

final cycleRepositoryProvider = Provider<CycleRepository>((ref) => HiveCycleRepository());

class CycleNotifier extends StateNotifier<List<Cycle>> {
  final CycleRepository _repo;
  CycleNotifier(this._repo) : super([]) {
    loadCycles();
  }

  Future<void> loadCycles() async {
    final cycles = await _repo.getCycles();
    state = cycles;
  }

  Future<void> addCycle(Cycle cycle) async {
    await _repo.addCycle(cycle);
    state = [...state, cycle];
  }
}

final cycleProvider = StateNotifierProvider<CycleNotifier, List<Cycle>>((ref) {
  final repo = ref.watch(cycleRepositoryProvider);
  return CycleNotifier(repo);
});
