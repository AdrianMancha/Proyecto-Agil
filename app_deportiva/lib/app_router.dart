import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:deportivo_app/session_state.dart';
import 'package:deportivo_app/login_screen.dart';
import 'package:deportivo_app/reset_password_screen.dart';
import 'package:deportivo_app/home_screen.dart';
import 'package:deportivo_app/admin_panel_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final session = ref.watch(sessionProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      if (session.loading) return null;

      final goingToLogin = state.matchedLocation == '/login' ||
          state.matchedLocation == '/reset';

      if (!session.isLoggedIn) {
        return goingToLogin ? null : '/login';
      }

      if (session.isLoggedIn && goingToLogin) return '/';

      if (state.matchedLocation == '/admin' && !session.isAdmin) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/reset',
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminPanelScreen(),
      ),
    ],
  );
});
