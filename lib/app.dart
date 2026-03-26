import 'package:flutter/material.dart';
import 'routes/app_routes.dart';
import 'screens/dashboard_screen.dart';


class QuickCartApp extends StatelessWidget {
  const QuickCartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true,
      title: 'QuickCart',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      onGenerateRoute: AppRoutes.onGenerateRoute,
      home: const DashboardScreen(),

    );
  }
}