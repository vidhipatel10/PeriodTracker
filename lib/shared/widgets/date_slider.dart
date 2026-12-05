import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_theme.dart';

class DateSlider extends StatelessWidget {
  final DateTime selectedDate;
  const DateSlider({Key? key, required this.selectedDate}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Show a horizontal list of 7 days centered on selectedDate
    final start = selectedDate.subtract(const Duration(days: 3));
    final dates = List.generate(7, (i) => start.add(Duration(days: i)));
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        itemBuilder: (context, index) {
          final date = dates[index];
          final isToday = date.day == DateTime.now().day && date.month == DateTime.now().month && date.year == DateTime.now().year;
          final isSelected = date.isAtSameMomentAs(selectedDate);
          return Container(
            width: 60,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.secondary),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(DateFormat.E().format(date), style: TextStyle(color: isSelected ? Colors.white : AppTheme.darkText)),
                const SizedBox(height: 4),
                Text(date.day.toString(), style: TextStyle(fontWeight: FontWeight.bold, color: isSelected ? Colors.white : AppTheme.darkText)),
                if (isToday) const Icon(Icons.adjust, size: 12, color: Colors.grey),
              ],
            ),
          );
        },
      ),
    );
  }
}
