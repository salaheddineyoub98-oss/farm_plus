import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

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

      home: Scaffold(
        appBar: AppBar(
          title: const Text('FARM++'),
        ),
        body: Center(
          child: Text(
            'Bienvenue dans FARM++',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF249B55),
            ),
          ),
        ),
      ),
    );
  }
}