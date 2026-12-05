import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class InsightCard extends StatelessWidget {
  final String insight;
  const InsightCard({Key? key, required this.insight}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.secondary.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.lightbulb, color: Color(0xFFD94F70)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                insight,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.darkText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
