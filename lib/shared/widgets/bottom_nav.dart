import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/routing/app_router.dart';
import '../../core/theme/app_theme.dart';

class BottomNavBar extends ConsumerWidget {
  final int currentIndex;
  const BottomNavBar({Key? key, required this.currentIndex}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.read(appRouterProvider);
    return BottomNavigationBar(
      backgroundColor: AppTheme.background,
      selectedItemColor: AppTheme.primary,
      unselectedItemColor: AppTheme.darkText.withOpacity(0.6),
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      onTap: (index) {
        switch (index) {
          case 0:
            router.go('/');
            break;
          case 1:
            router.go('/cycles');
            break;
          case 2:
            router.go('/log');
            break;
          case 3:
            router.go('/health');
            break;
          case 4:
            router.go('/profile');
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
        BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'CYCLES'),
        BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'LOG'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'HEALTH'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'PROFILE'),
      ],
    );
  }
}
