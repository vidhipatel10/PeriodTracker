import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:cycle_care/models/log_entry.dart';

abstract class LogRepository {
  Future<List<LogEntry>> getLogEntries();
  Future<void> addLogEntry(LogEntry entry);
}

class HiveLogRepository implements LogRepository {
  static const String _boxName = 'log_entries';

  Future<Box<String>> _openBox() async => await Hive.openBox<String>(_boxName);

  @override
  Future<List<LogEntry>> getLogEntries() async {
    final box = await _openBox();
    final entries = <LogEntry>[];
    for (var key in box.keys) {
      final jsonString = box.get(key);
      if (jsonString != null) {
        entries.add(LogEntry.fromJson(Map<String, dynamic>.from(jsonDecode(jsonString))));
      }
    }
    return entries;
  }

  @override
  Future<void> addLogEntry(LogEntry entry) async {
    final box = await _openBox();
    final jsonString = jsonEncode(entry.toJson());
    await box.add(jsonString);
  }
}
