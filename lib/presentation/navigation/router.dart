import 'package:flutter/material.dart';
import 'package:sell_products_flutter/di/injection/injection.dart';
import 'package:sell_products_flutter/presentation/dashboard/dashboard_page.dart';
import 'package:sell_products_flutter/presentation/login/login_page.dart';
import 'package:sell_products_flutter/presentation/splash/splash_page.dart';
import 'package:sell_products_flutter/presentation/welcome/welcome_page.dart';
import 'package:sell_products_flutter/presentation/registration/register_page.dart';

class AppRouter {
  static const ROUTE_SPLASH = "/splash";
  static const ROUTE_LOGIN = "/login";
  static const ROUTE_WELCOME = "/welcome";
  static const ROUTE_DASHBOARD = "/dashboard";
  static const ROUTE_REGISTER = "/register";


  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case ROUTE_SPLASH:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      case ROUTE_WELCOME:
        return MaterialPageRoute(builder: (_) => const WelcomePage());
      case ROUTE_LOGIN:
        return MaterialPageRoute(builder: (_) => LoginPage(loginBloc: getIt.get()));
      case ROUTE_DASHBOARD:
        return MaterialPageRoute(builder: (_) => const DashboardPage());
      case ROUTE_REGISTER:
        return MaterialPageRoute(builder: (_) => RegisterPage(registerBloc: getIt.get()));
      default:
        return MaterialPageRoute(builder: (_) => const Scaffold(body: Center(child: Text("No route"))));
    }
  }
}