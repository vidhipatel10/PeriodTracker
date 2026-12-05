// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogEntry _$LogEntryFromJson(Map<String, dynamic> json) => LogEntry(
  date: DateTime.parse(json['date'] as String),
  type: json['type'] as String,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$LogEntryToJson(LogEntry instance) => <String, dynamic>{
  'date': instance.date.toIso8601String(),
  'type': instance.type,
  'notes': instance.notes,
};
