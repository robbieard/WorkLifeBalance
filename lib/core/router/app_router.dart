import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/dashboard/screens/dashboard_screen.dart';
import '../../features/tasks/screens/tasks_screen.dart';
import '../../features/wishlist/screens/wishlist_screen.dart';
import '../../features/goals/screens/goals_screen.dart';
import '../../features/planning/screens/planning_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../widgets/main_layout.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => MainLayout(child: child),
      routes: [
        GoRoute(
          path: '/',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: DashboardScreen(),
          ),
        ),
        GoRoute(
          path: '/tasks',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: TasksScreen(),
          ),
        ),
        GoRoute(
          path: '/wishlist',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: WishlistScreen(),
          ),
        ),
        GoRoute(
          path: '/goals',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: GoalsScreen(),
          ),
        ),
        GoRoute(
          path: '/planning',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: PlanningScreen(),
          ),
        ),
      ],
    ),
  ],
);