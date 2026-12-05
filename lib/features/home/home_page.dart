import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/widgets/cycle_visualization.dart';
import '../../shared/widgets/date_slider.dart';
import '../../shared/widgets/insight_card.dart';
import '../../shared/widgets/section_header.dart';
import '../../shared/widgets/bottom_nav.dart';
import '../../core/theme/app_theme.dart';

class HomePage extends ConsumerWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // In a real app these would come from providers
    final userName = 'Alex';
    final today = DateTime.now();
    final cycleDay = 14;
    final phase = 'Follicular Phase';
    final nextPeriodDate = today.add(const Duration(days: 14));
    final estimatedOvulation = today.add(const Duration(days: 13));
    final fertileWindowStart = today.add(const Duration(days: 9));
    final fertileWindowEnd = today.add(const Duration(days: 14));
    final insight = "You're approaching your estimated fertile window.";

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Good morning, $userName 🌸',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 4),
              Text(
                _formatDate(today),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.darkText),
              ),
              const SizedBox(height: 24),
              // Cycle card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('CYCLE DAY $cycleDay', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppTheme.primary)),
                      const SizedBox(height: 4),
                      Text(phase, style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 12),
                      CycleVisualization(), // placeholder widget
                      const SizedBox(height: 12),
                      Text('Your next period is expected in approximately 14 days.', style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Date slider
              const SectionHeader(title: 'Select Date'),
              const SizedBox(height: 8),
              DateSlider(selectedDate: today),
              const SizedBox(height: 24),
              // Ovulation section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('OVULATION', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFD94F70))),
                      const SizedBox(height: 8),
                      Text('Estimated ovulation: ${_formatDate(estimatedOvulation)}'),
                      Text('Fertile window: ${_formatDate(fertileWindowStart)} – ${_formatDate(fertileWindowEnd)}'),
                      const SizedBox(height: 8),
                      OutlinedButton(onPressed: () {}, child: const Text('View fertility')),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Mood quick log placeholder
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      Text('😊'),
                      Text('😌'),
                      Text('😐'),
                      Text('😔'),
                      Text('😡'),
                      Text('😴'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // My Cycles summary
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('MY CYCLES', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFD94F70))),
                      SizedBox(height: 8),
                      Text('Average cycle'),
                      Text('28 days'),
                      SizedBox(height: 4),
                      Text('Average period'),
                      Text('5 days'),
                      SizedBox(height: 4),
                      Text('Variation'),
                      Text('±2 days'),
                      SizedBox(height: 8),
                      Text('View trends', style: TextStyle(color: Color(0xFFD94F70))),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Health summary
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('HEALTH', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFD94F70))),
                      SizedBox(height: 8),
                      Text('🩸 Anemia Risk'),
                      Text('Moderate'),
                      SizedBox(height: 4),
                      Text('🩸 Blood Loss'),
                      Text('Moderate'),
                      SizedBox(height: 8),
                      Text('Check health', style: TextStyle(color: Color(0xFFD94F70))),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Daily insight
              InsightCard(insight: insight),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 0),
    );
  }

  String _formatDate(DateTime date) => '${date.month}/${date.day}/${date.year}';
}
