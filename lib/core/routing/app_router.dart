import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/home_page.dart';
import '../../features/cycles/cycles_page.dart';
import '../../features/log/log_page.dart';
import '../../features/health/health_page.dart';
import '../../features/profile/profile_page.dart';
import '../../features/auth/login_page.dart';
import '../../features/auth/signup_page.dart';
import '../../features/onboarding/onboarding_page.dart';

// Define a provider for the router so it can be accessed via Riverpod
final appRouterProvider = Provider<GoRouter>((ref) {
  // You can add redirection logic based on authentication status here
  return GoRouter(
    initialLocation: '/onboarding',
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignUpPage(),
      ),
        GoRoute(
          path: '/',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/cycles',
          builder: (context, state) => const CyclesPage(),
        ),
        GoRoute(
          path: '/log',
          builder: (context, state) => const LogPage(),
        ),
        GoRoute(
          path: '/health',
          builder: (context, state) => const HealthPage(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfilePage(),
        ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text(state.error.toString())),
    ),
  );
});
