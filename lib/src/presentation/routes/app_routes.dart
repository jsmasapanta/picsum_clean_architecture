import 'package:flutter/material.dart';
import '../views/landing_page.dart';
import '../views/home_page.dart';
import '../views/detalle_page.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    "/": (_) => const LandingPage(),      // pantalla tipo trivia
    "/pokedex": (_) => const HomePage(),  // lista con búsqueda, dropdown, etc.
    "/detalle": (_) => const DetallePage(),
  };
}
