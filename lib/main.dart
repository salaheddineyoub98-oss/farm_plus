import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screen/dashboard_screen.dart';
import 'screen/animals_screen.dart';
import 'screen/animal_details_screen.dart';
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

     home: const AnimalDetailsScreen(),
          );
  }
}