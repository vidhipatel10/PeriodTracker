import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/app_theme.dart';

class CycleVisualization extends StatelessWidget {
  const CycleVisualization({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Simple placeholder radial chart representing cycle day progression
    return SizedBox(
      height: 150,
      child: PieChart(
        PieChartData(
          sectionsSpace: 2,
          centerSpaceRadius: 50,
          sections: [
            PieChartSectionData(
              value: 14,
              color: AppTheme.primary,
              radius: 60,
              title: '14',
              titleStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            PieChartSectionData(
              value: 14,
              color: AppTheme.secondary.withOpacity(0.3),
              radius: 50,
              title: '',
            ),
          ],
        ),
      ),
    );
  }
}
