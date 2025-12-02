import 'package:flutter/material.dart';

import '../views/landing_page.dart';
import '../views/home_page.dart';
import '../views/detalle_page.dart';

class AppRoutes {
  static const String landing = '/';
  static const String home = '/home';
  static const String detail = '/detail';

  static Map<String, WidgetBuilder> routes = {
    landing: (_) => const LandingPage(),
    home: (_) => const HomePage(),
    detail: (_) => const DetallePage(),
  };
}
