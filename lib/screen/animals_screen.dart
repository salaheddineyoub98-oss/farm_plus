
import 'package:flutter/material.dart';
import '../modles/animal.dart';
import 'animal_details_screen.dart';

class AnimalsScreen extends StatefulWidget {
  const AnimalsScreen({super.key});

  @override
  State<AnimalsScreen> createState() => _AnimalsScreenState();
}

class _AnimalsScreenState extends State<AnimalsScreen> {
  static const Color green = Color(0xFF249B55);
  static const Color lightGreen = Color(0xFFE8F6EC);

  final List<Animal> animals = [
    const Animal(
      name: 'Vache 1',
      type: 'Vache',
      icon: '🐄',
      breed: 'Holstein',
      age: 3,
      weight: 600,
      production: '25 L/jour',
      health: 'Bonne santé',
    ),
    const Animal(
      name: 'Vache 2',
      type: 'Vache',
      icon: '🐄',
      breed: 'Montbéliarde',
      age: 4,
      weight: 550,
      production: '20 L/jour',
      health: 'Bonne santé',
    ),
    const Animal(
      name: 'Mouton 1',
      type: 'Mouton',
      icon: '🐑',
      breed: 'Mérinos',
      age: 2,
      weight: 70,
      production: '2 kg laine',
      health: 'Bonne santé',
    ),
    const Animal(
      name: 'Mouton 2',
      type: 'Mouton',
      icon: '🐑',
      breed: 'Suffolk',
      age: 3,
      weight: 75,
      production: '2 kg laine',
      health: 'Bonne santé',
    ),
    const Animal(
      name: 'Poule 1',
      type: 'Poule',
      icon: '🐔',
      breed: 'Sussex',
      age: 1,
      weight: 2,
      production: '5 œufs/semaine',
      health: 'Bonne santé',
    ),
  ];

  // Ajouter un animal
  Future<void> _showAddAnimalDialog() async {
    final animal = await _showAnimalForm();

    if (animal != null && mounted) {
      setState(() {
        animals.add(animal);
      });

      _showMessage('Animal ajouté avec succès !');
    }
  }

  // Modifier un animal
  Future<void> _showEditAnimalDialog(int index) async {
    final animal = animals[index];

    final updatedAnimal = await _showAnimalForm(animal: animal);

    if (updatedAnimal != null && mounted) {
      setState(() {
        animals[index] = updatedAnimal;
      });

      _showMessage('Animal modifié avec succès !');
    }
  }

  // Supprimer un animal
  Future<void> _deleteAnimal(int index) async {
    final animal = animals[index];

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Supprimer un animal'),
          content: Text(
            'Voulez-vous vraiment supprimer ${animal.name} ?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    if (confirm == true && mounted) {
      setState(() {
        animals.removeAt(index);
      });

      _showMessage('Animal supprimé avec succès !');
    }
  }

  // Message de confirmation
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: green,
      ),
    );
  }

  // Formulaire commun : Ajouter et Modifier
  Future<Animal?> _showAnimalForm({Animal? animal}) async {
    final formKey = GlobalKey<FormState>();

    final nameController =
        TextEditingController(text: animal?.name ?? '');
    final breedController =
        TextEditingController(text: animal?.breed ?? '');
    final ageController =
        TextEditingController(text: animal?.age.toString() ?? '');
    final weightController =
        TextEditingController(text: animal?.weight.toString() ?? '');
    final productionController =
        TextEditingController(text: animal?.production ?? '');

    String selectedType = animal?.type ?? 'Vache';
    String selectedHealth = animal?.health ?? 'Bonne santé';

    final result = await showDialog<Animal>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                animal == null
                    ? 'Ajouter un animal'
                    : 'Modifier un animal',
              ),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Nom de l’animal',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Entrez le nom';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      DropdownButtonFormField<String>(
                        value: selectedType,
                        decoration: const InputDecoration(
                          labelText: 'Type',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Vache',
                            child: Text('Vache 🐄'),
                          ),
                          DropdownMenuItem(
                            value: 'Mouton',
                            child: Text('Mouton 🐑'),
                          ),
                          DropdownMenuItem(
                            value: 'Poule',
                            child: Text('Poule 🐔'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              selectedType = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: breedController,
                        decoration: const InputDecoration(
                          labelText: 'Race',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Entrez la race';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: ageController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Âge (ans)',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null ||
                              int.tryParse(value) == null ||
                              int.parse(value) < 0) {
                            return 'Âge invalide';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: weightController,
                        keyboardType:
                            const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Poids (kg)',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null ||
                              double.tryParse(value) == null ||
                              double.parse(value) <= 0) {
                            return 'Poids invalide';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: productionController,
                        decoration: const InputDecoration(
                          labelText: 'Production',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Entrez la production';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      DropdownButtonFormField<String>(
                        value: selectedHealth,
                        decoration: const InputDecoration(
                          labelText: 'État de santé',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Bonne santé',
                            child: Text('Bonne santé'),
                          ),
                          DropdownMenuItem(
                            value: 'Malade',
                            child: Text('Malade'),
                          ),
                          DropdownMenuItem(
                            value: 'En observation',
                            child: Text('En observation'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              selectedHealth = value;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Annuler'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      final icon = selectedType == 'Vache'
                          ? '🐄'
                          : selectedType == 'Mouton'
                              ? '🐑'
                              : '🐔';

                      final newAnimal = Animal(
                        name: nameController.text.trim(),
                        type: selectedType,
                        icon: icon,
                        breed: breedController.text.trim(),
                        age: int.parse(ageController.text),
                        weight: double.parse(weightController.text),
                        production: productionController.text.trim(),
                        health: selectedHealth,
                      );

                      Navigator.pop(dialogContext, newAnimal);
                    }
                  },
                  child: Text(
                    animal == null ? 'Ajouter' : 'Enregistrer',
                  ),
                ),
              ],
            );
          },
        );
      },
    );

    nameController.dispose();
    breedController.dispose();
    ageController.dispose();
    weightController.dispose();
    productionController.dispose();

    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F7),
      appBar: AppBar(
        title: const Text(
          'Gestion des animaux',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: green,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: lightGreen,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total des animaux',
                          style: TextStyle(color: Colors.black54),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${animals.length}',
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: _showAddAnimalDialog,
                  icon: const Icon(Icons.add),
                  label: const Text('Ajouter'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: animals.isEmpty
                ? const Center(
                    child: Text('Aucun animal enregistré'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: animals.length,
                    itemBuilder: (context, index) {
                      final animal = animals[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: 1,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: CircleAvatar(
                            radius: 27,
                            backgroundColor: lightGreen,
                            child: Text(
                              animal.icon,
                              style: const TextStyle(fontSize: 27),
                            ),
                          ),
                          title: Text(
                            animal.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Text(
                              '${animal.type} • ${animal.breed}\n${animal.health}',
                            ),
                          ),
                          isThreeLine: true,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.edit,
                                  color: green,
                                ),
                                onPressed: () =>
                                    _showEditAnimalDialog(index),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () => _deleteAnimal(index),
                              ),
                              const Icon(
                                Icons.arrow_forward_ios,
                                size: 16,
                                color: green,
                              ),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    AnimalDetailsScreen(animal: animal),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}