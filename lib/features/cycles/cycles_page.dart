import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';

class CyclesPage extends ConsumerWidget {
  const CyclesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('My Cycles'),
        backgroundColor: AppTheme.primary,
      ),
      body: const Center(
        child: Text('Cycles overview coming soon...', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
