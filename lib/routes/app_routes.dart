import 'package:flutter/material.dart';
import 'package:MediCare/screens/HomePage.dart';
import 'package:MediCare/screens/LoginScreen.dart';
import 'package:MediCare/screens/welcome_screen.dart';

class AppRoutes {
  static const String welcome = '/';
  static const String login = '/login';
  static const String home = '/home';

  static final Map<String, WidgetBuilder> routes = {
    welcome: (context) => const WelcomeScreen(),
    login: (context) => const LoginScreen(),
    home: (context) => const HomePage(),
  };
}
