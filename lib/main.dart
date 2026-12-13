import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screen/dashboard_screen.dart';
import 'screen/cultures_screen.dart';
import 'screen/irrigation_screen.dart';
import 'screen/tasks_screen.dart';
import 'screen/reports_screen.dart';
void main() {
  runApp(const FarmApp());
}

class FarmApp extends StatelessWidget {
  const FarmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FARM++',
      theme: AppTheme.lightTheme,

    home: const ReportsScreen(),
          );
  }
}