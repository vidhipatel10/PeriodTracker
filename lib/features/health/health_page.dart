import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';

class HealthPage extends ConsumerWidget {
  const HealthPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Health Insights'),
        backgroundColor: AppTheme.primary,
      ),
      body: const Center(
        child: Text('Health insights UI coming soon...', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
