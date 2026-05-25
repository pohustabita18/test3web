import 'package:flutter/material.dart';
import 'app_routes.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/choose_role_screen.dart';
import '../screens/home/landing_screen.dart';
import '../screens/home/dashboard_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.landing:
        return MaterialPageRoute(builder: (_) => const LandingScreen());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppRoutes.register:
      //return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case AppRoutes.chooseRole:
        return MaterialPageRoute(builder: (_) => const ChooseRoleScreen());
      case AppRoutes.dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Pagina nu a fost găsită')),
          ),
        );
    }
  }
}
