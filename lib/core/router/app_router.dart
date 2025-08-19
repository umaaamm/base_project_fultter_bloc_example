import 'package:base_flutter/features/home/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import '../../features/counter/presentation/pages/counter_page.dart';

class AppRouter {
  static const String counter = '/counter';
  static const String home = '/home';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case counter:
        return MaterialPageRoute(builder: (_) => const CounterPage());
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      default:
        return MaterialPageRoute(builder: (_) => const CounterPage());
    }
  }
}