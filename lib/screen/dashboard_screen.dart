import 'package:flutter/material.dart';
import 'animals_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const Color green = Color(0xFF249B55);
  static const Color lightGreen = Color(0xFFE8F6EC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            // Contenu principal
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Logo
                    const Center(
                      child: Text(
                        '🌿 FARM+',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: green,
                        ),
                      ),
                    ),

                    const Divider(height: 30),

                    // Bienvenue
                    const Text(
                      'Bonjour !',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Voici un aperçu de votre ferme',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Animaux
                    _statCard(
                      icon: '🐄',
                      title: 'Animaux',
                      value: '12',
                    ),

                    const SizedBox(height: 10),

                    // Cultures
                    _statCard(
                      icon: '🌱',
                      title: 'Cultures',
                      value: '5',
                    ),

                    const SizedBox(height: 10),

                    // Taches
                    _statCard(
                      icon: '✓',
                      title: 'Tâches',
                      value: '3',
                    ),

                    const SizedBox(height: 22),

                    // Etat de la ferme
                    const Text(
                      'État de la ferme',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: const Text(
                        '✓ Fonctionnement normal',
                        style: TextStyle(
                          color: green,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Rapports / Production
                    Container(
                      height: 100,
                      width: double.infinity,

                      decoration: BoxDecoration(
                        color: lightGreen,
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: Stack(
                        children: [

                          const Positioned(
                            left: 25,
                            top: 40,
                            child: Text(
                              '7 — Rapports / Production',
                              style: TextStyle(
                                fontSize: 14,
                              ),
                            ),
                          ),

                          Positioned(
                            right: 35,
                            top: 25,
                            child: Icon(
                              Icons.warehouse,
                              size: 55,
                              color: Colors.brown.shade600,
                            ),
                          ),

                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              height: 30,
                              color: Colors.green.shade200,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: green,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 10,
        unselectedFontSize: 10,
        onTap: (index) {
  if (index == 1) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AnimalsScreen(),
      ),
    );
  }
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

  // Widget pour afficher les statistiques
  static Widget _statCard({
    required String icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),

      decoration: BoxDecoration(
        color: lightGreen,
        borderRadius: BorderRadius.circular(15),
      ),

      child: Row(
        children: [

          Text(
            icon,
            style: const TextStyle(fontSize: 20),
          ),

          const SizedBox(width: 20),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              color: green,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}