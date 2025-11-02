import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../../features/auth/presentation/pages/login_page.dart';
import '../../../features/auth/presentation/pages/register_page.dart';
import '../../../features/shell/presentation/pages/main_shell_page.dart';

import '../../../features/vault/presentation/pages/vault_page.dart';
import '../../../features/tools/presentation/pages/tools_page.dart';
import '../../../features/settings/presentation/pages/settings_page.dart';
import '../../DI/locator.dart';

class AppRouter {
  static final _authCubit = locator<AuthCubit>();

  // Claves de los Navigators
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  // Configuración del router
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    refreshListenable: GoRouterRefreshStream(_authCubit.authStateStream),
    
    initialLocation: '/vault', 

    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),
      
      // --- Rutas Protegidas ---
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return MainShellPage(child: child); 
        },
        routes: [
          GoRoute(
            path: '/vault',
            name: 'vault',
            builder: (context, state) => const VaultPage(),
          ),
          GoRoute(
            path: '/tools',
            name: 'tools',
            builder: (context, state) => const ToolsPage(),
          ),
          GoRoute(
            path: '/settings',
            name: 'settings',
            builder: (context, state) => const SettingsPage(),
          ),
        ],
      ),
    ],
    
    redirect: (BuildContext context, GoRouterState state) {
      final authState = _authCubit.state;
      
      // Rutas públicas 
      final isLoggingIn = state.matchedLocation == '/login';
      final isRegistering = state.matchedLocation == '/register';
      
      // Si el usuario está autenticado 
      if (authState is AuthLoginSuccess) {
        if (isLoggingIn || isRegistering) {
          return '/vault';
        }
      } 
      // Si el usuario NO está autenticado
      else if (authState is AuthUnauthenticated || authState is AuthError) {
        if (!isLoggingIn && !isRegistering) {
          return '/login';
        }
      }
      
      return null;
    },
  );
}


class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    stream.asBroadcastStream().listen((_) => notifyListeners());
  }
}