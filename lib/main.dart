import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

import 'screen/dashboard_screen.dart';
import 'screen/animals_screen.dart';
import 'screen/cultures_screen.dart';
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
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  int selectedIndex = 0;

  static const Color green = Color(0xFF249B55);

  final List<Widget> screens = [
    const DashboardScreen(),
    const AnimalsScreen(),
    const CulturesScreen(),
    const TasksScreen(),
    const ReportsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

        currentIndex: selectedIndex,

        selectedItemColor: green,
        unselectedItemColor: Colors.grey,

        selectedFontSize: 10,
        unselectedFontSize: 10,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Accueil',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.pets_outlined),
            label: 'Animaux',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.spa_outlined),
            label: 'Cultures',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.task_alt),
            label: 'Tâches',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: 'Plus',
          ),
        ],
      ),
    );
  }
}