import 'package:json_annotation/json_annotation.dart';

part 'log_entry.g.dart';

@JsonSerializable()
class LogEntry {
  final DateTime date;
  final String type; // e.g., 'mood', 'symptom', 'bleeding'
  final String? notes;

  LogEntry({required this.date, required this.type, this.notes});

  factory LogEntry.fromJson(Map<String, dynamic> json) => _$LogEntryFromJson(json);
  Map<String, dynamic> toJson() => _$LogEntryToJson(this);
}
