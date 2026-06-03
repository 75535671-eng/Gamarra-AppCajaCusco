import 'package:flutter/material.dart';

import '../view/auth/login_screen.dart';
import '../view/home/dashboard_screen.dart';

/// Nombres de rutas (documentación / consistencia S9).
abstract final class AppRoutes {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
}

/// Navegación centralizada: Login ↔ Dashboard.
abstract final class AppNavigator {
  static Future<void> replaceWithDashboard(BuildContext context) {
    return Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => const DashboardScreen(),
      ),
    );
  }

  static Future<void> replaceWithLogin(BuildContext context) {
    return Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => const LoginScreen(),
      ),
      (_) => false,
    );
  }
}
