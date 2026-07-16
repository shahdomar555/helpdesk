import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/auth_provider.dart';
import '../../features/auth/domain/user_model.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/tickets/presentation/home_dashboard.dart';
import '../../features/tickets/presentation/employee_dashboard.dart';
import '../../features/tickets/presentation/admin_dashboard.dart';
import '../../features/tickets/presentation/create_ticket_screen.dart';
import '../../features/tickets/presentation/ticket_details_screen.dart';
import '../../features/ai_workflow/presentation/ai_workflow_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../widgets/main_layout.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/dashboard',
    refreshListenable: _RouterRefreshNotifier(ref),
    redirect: (context, state) {
      final isLoggedIn = authState.isAuthenticated;
      final goingToLogin = state.uri.path == '/login';
      final goingToRegister = state.uri.path == '/register';

      if (!isLoggedIn) {
        if (goingToLogin || goingToRegister) {
          return null; // Let user proceed to login/register
        }
        return '/login'; // Redirect to login
      }

      // If logged in and trying to access login/register, redirect to dashboard
      if (goingToLogin || goingToRegister) {
        return '/dashboard';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainLayout(child: child);
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) {
              final user = authState.user;
              if (user?.role == UserRole.admin) {
                return const AdminDashboard();
              }
              // Employee sees the home dashboard with quick-action cards
              return const HomeDashboard();
            },
          ),
          GoRoute(
            path: '/tickets',
            builder: (context, state) {
              final user = authState.user;
              if (user?.role == UserRole.admin) {
                return const AdminDashboard();
              }
              // Employee sees the ticket list
              return const EmployeeDashboard();
            },
          ),
          GoRoute(
            path: '/ai-workflow',
            builder: (context, state) => const AIWorkflowScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
          GoRoute(
            path: '/create-ticket',
            builder: (context, state) => const CreateTicketScreen(),
          ),
          GoRoute(
            path: '/tickets/:id',
            builder: (context, state) {
              final ticketId = state.pathParameters['id'] ?? '';
              return TicketDetailsScreen(ticketId: ticketId);
            },
          ),
        ],
      ),
    ],
  );
});

// A simple change notifier to trigger router refresh on auth state changes
class _RouterRefreshNotifier extends ChangeNotifier {
  _RouterRefreshNotifier(Ref ref) {
    ref.listen(authProvider, (_, __) => notifyListeners());
  }
}
