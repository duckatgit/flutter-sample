import 'package:flutter/material.dart';

import '../constant/text_constant.dart';
import '../screens/home/home_screen.dart';
import 'screen_transition.dart';

class RouteManager {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;
    switch (settings.name) {
      // case '/':
      //   return screenTransition(
      //     const SplashScreen(),
      //   );

      case '/home':
        return screenTransition(
          const HomeScreen(),
        );

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return Scaffold(
        appBar: AppBar(
          title: Text(TextConstant.invalidRoute),
        ),
        body: Center(
          child: Text(TextConstant.invalidRoute),
        ),
      );
    });
  }
}
