// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_metric.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthMetric _$HealthMetricFromJson(Map<String, dynamic> json) => HealthMetric(
  type: json['type'] as String,
  riskLevel: json['riskLevel'] as String,
  details: json['details'] as String?,
);

Map<String, dynamic> _$HealthMetricToJson(HealthMetric instance) =>
    <String, dynamic>{
      'type': instance.type,
      'riskLevel': instance.riskLevel,
      'details': instance.details,
    };
