import 'package:json_annotation/json_annotation.dart';

part 'health_metric.g.dart';

@JsonSerializable()
class HealthMetric {
  final String type; // e.g., 'anemia', 'blood_loss'
  final String riskLevel; // e.g., 'Low', 'Moderate', 'High'
  final String? details;

  HealthMetric({required this.type, required this.riskLevel, this.details});

  factory HealthMetric.fromJson(Map<String, dynamic> json) => _$HealthMetricFromJson(json);
  Map<String, dynamic> toJson() => _$HealthMetricToJson(this);
}
