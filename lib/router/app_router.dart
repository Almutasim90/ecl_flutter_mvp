import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/result.dart';
import '../screens/dashboard_screen.dart';
import '../screens/exam_list_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/quiz_session_screen.dart';
import '../screens/results_screen.dart';
import '../screens/splash_screen.dart';
import '../widgets/app_shell.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

GoRouter createAppRouter() {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                pageBuilder: (context, state) => const NoTransitionPage<void>(
                  child: DashboardScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/exams',
                name: 'exams',
                pageBuilder: (context, state) => const NoTransitionPage<void>(
                  child: ExamListScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                pageBuilder: (context, state) => const NoTransitionPage<void>(
                  child: ProfileScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/quiz/:examId',
        name: 'quiz',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final examId = state.pathParameters['examId'] ?? '';
          return QuizSessionScreen(examId: examId);
        },
      ),
      GoRoute(
        path: '/results',
        name: 'results',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final payload = state.extra as QuizResult?;
          if (payload == null) {
            return const _MissingResultsScreen();
          }
          return ResultsScreen(payload: payload);
        },
      ),
    ],
  );
}

class _MissingResultsScreen extends StatelessWidget {
  const _MissingResultsScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Results')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('No result data.', style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => context.go('/exams'),
                child: const Text('Back to Exams'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
