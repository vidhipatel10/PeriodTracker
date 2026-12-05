import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:cycle_care/models/health_metric.dart';

abstract class HealthRepository {
  Future<List<HealthMetric>> getHealthMetrics();
  Future<void> addHealthMetric(HealthMetric metric);
}

class MockHealthRepository implements HealthRepository {
  @override
  Future<List<HealthMetric>> getHealthMetrics() async => [
        const HealthMetric(type: 'anemia', riskLevel: 'Moderate'),
        const HealthMetric(type: 'blood_loss', riskLevel: 'Low'),
      ];

  @override
  Future<void> addHealthMetric(HealthMetric metric) async {
    // No‑op for mock; replace with Hive implementation later.
  }
}
