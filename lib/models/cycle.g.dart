// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cycle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Cycle _$CycleFromJson(Map<String, dynamic> json) => Cycle(
  startDate: DateTime.parse(json['startDate'] as String),
  periodLength: (json['periodLength'] as num?)?.toInt() ?? 5,
  cycleLength: (json['cycleLength'] as num?)?.toInt() ?? 28,
);

Map<String, dynamic> _$CycleToJson(Cycle instance) => <String, dynamic>{
  'startDate': instance.startDate.toIso8601String(),
  'periodLength': instance.periodLength,
  'cycleLength': instance.cycleLength,
};
