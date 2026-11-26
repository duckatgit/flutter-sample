import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sample_project/screens/home/home_notifier.dart';
import 'package:sample_project/screens/home/home_screen.dart';

import 'routes_manager/route_manager.dart';
import 'theme/theme_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => HomeNotifier(),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeManager().themeData,
        debugShowCheckedModeBanner: false,
        onGenerateRoute: RouteManager.generateRoute,
        initialRoute: HomeScreen.id,
      ),
    );
  }
}
