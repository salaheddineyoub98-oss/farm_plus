import 'package:flutter/material.dart';

class IrrigationScreen extends StatefulWidget {
  const IrrigationScreen({super.key});

  @override
  State<IrrigationScreen> createState() => _IrrigationScreenState();
}

class _IrrigationScreenState extends State<IrrigationScreen> {
  static const Color green = Color(0xFF249B55);

  bool zone1Active = true;
  bool zone2Active = false;

  void toggleAllZones() {
    setState(() {
      bool activate = !zone1Active || !zone2Active;

      zone1Active = activate;
      zone2Active = activate;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            // En-tête
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              child: Row(
                children: [

                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                  ),

                  const Spacer(),

                  const Text(
                    '🌿 FARM+',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: green,
                    ),
                  ),

                  const Spacer(),

                  const SizedBox(width: 48),
                ],
              ),
            ),

            const Divider(height: 1),

            // Contenu
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Titre
                    const Text(
                      'Système d’irrigation',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Zone 1
                    _zoneCard(
                      name: 'Zone 1',
                      isActive: zone1Active,
                      onChanged: (value) {
                        setState(() {
                          zone1Active = value;
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    // Zone 2
                    _zoneCard(
                      name: 'Zone 2',
                      isActive: zone2Active,
                      onChanged: (value) {
                        setState(() {
                          zone2Active = value;
                        });
                      },
                    ),

                    const SizedBox(height: 40),

                    // Bouton irrigation
                    SizedBox(
                      width: double.infinity,
                      height: 48,

                      child: ElevatedButton(
                        onPressed: toggleAllZones,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: green,
                          foregroundColor: Colors.white,
                          elevation: 0,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: Text(
                          zone1Active && zone2Active
                              ? '■ Arrêter l’irrigation'
                              : '▶ Activer l’irrigation',

                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Zone
  Widget _zoneCard({
    required String name,
    required bool isActive,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Row(
        children: [

          const Icon(
            Icons.water_drop,
            color: Colors.lightBlue,
            size: 27,
          ),

          const SizedBox(width: 25),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  isActive ? 'État : Activée' : 'État : Arrêtée',

                  style: TextStyle(
                    fontSize: 13,
                    color: isActive
                        ? green
                        : Colors.red.shade400,
                  ),
                ),
              ],
            ),
          ),

          Switch(
            value: isActive,
            activeColor: green,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}