// lib/app/app_widget.dart (exemplo mínimo)
import 'package:flutter/material.dart';
import 'app_routes.dart';

class AppWidget extends StatelessWidget {
  final Map<String, WidgetBuilder> routes;
  const AppWidget({super.key, required this.routes});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(initialRoute: AppRoutes.splash, routes: routes);
  }
}
