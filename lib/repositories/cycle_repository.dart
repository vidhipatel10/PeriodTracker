import 'package:hive/hive.dart';
import 'package:cycle_care/models/cycle.dart';

abstract class CycleRepository {
  Future<List<Cycle>> getCycles();
  Future<void> addCycle(Cycle cycle);
}

class HiveCycleRepository implements CycleRepository {
  static const String _boxName = 'cycles';

  Future<Box<String>> _openBox() async => await Hive.openBox<String>(_boxName);

  @override
  Future<List<Cycle>> getCycles() async {
    final box = await _openBox();
    final cycles = <Cycle>[];
    for (var key in box.keys) {
      final jsonString = box.get(key);
      if (jsonString != null) {
        cycles.add(Cycle.fromJson(Map<String, dynamic>.from(jsonDecode(jsonString))));
      }
    }
    return cycles;
  }

  @override
  Future<void> addCycle(Cycle cycle) async {
    final box = await _openBox();
    final jsonString = jsonEncode(cycle.toJson());
    await box.add(jsonString);
  }
}
