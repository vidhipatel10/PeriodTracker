import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cycle_care/models/log_entry.dart';
import 'package:cycle_care/repositories/log_repository.dart';

final logRepositoryProvider = Provider<LogRepository>((ref) => HiveLogRepository());

class LogNotifier extends StateNotifier<List<LogEntry>> {
  final LogRepository _repo;
  LogNotifier(this._repo) : super([]) {
    loadEntries();
  }

  Future<void> loadEntries() async {
    final entries = await _repo.getLogEntries();
    state = entries;
  }

  Future<void> addEntry(LogEntry entry) async {
    await _repo.addLogEntry(entry);
    state = [...state, entry];
  }
}

final logProvider = StateNotifierProvider<LogNotifier, List<LogEntry>>((ref) {
  final repo = ref.watch(logRepositoryProvider);
  return LogNotifier(repo);
});
