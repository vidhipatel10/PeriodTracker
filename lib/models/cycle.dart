import 'package:json_annotation/json_annotation.dart';

part 'cycle.g.dart';

@JsonSerializable()
class Cycle {
  final DateTime startDate;
  final int periodLength;
  final int cycleLength;

  Cycle({required this.startDate, this.periodLength = 5, this.cycleLength = 28});

  factory Cycle.fromJson(Map<String, dynamic> json) => _$CycleFromJson(json);
  Map<String, dynamic> toJson() => _$CycleToJson(this);
}
