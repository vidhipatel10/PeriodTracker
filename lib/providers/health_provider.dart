import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cycle_care/models/health_metric.dart';
import 'package:cycle_care/repositories/health_repository.dart';

final healthRepositoryProvider = Provider<HealthRepository>((ref) => MockHealthRepository());

/// Provides a list of health metrics.
/// In a real implementation this would call a remote ML service.
final healthProvider = FutureProvider<List<HealthMetric>>((ref) async {
  final repo = ref.watch(healthRepositoryProvider);
  return await repo.getHealthMetrics();
});
