// animal_list_screen.dart
import 'package:flutter/material.dart';
import '../db/animal_repository.dart';
import 'animal_dashboard.dart';
import 'register_animal_screen.dart';

class AnimalListScreen extends StatefulWidget {
  const AnimalListScreen({super.key});

  @override
  State<AnimalListScreen> createState() => _AnimalListScreenState();
}

class _AnimalListScreenState extends State<AnimalListScreen> {
  final animalRepo = AnimalRepository();
  List<Map<String, dynamic>> animals = [];

  @override
  void initState() {
    super.initState();
    loadAnimals();
  }

  void loadAnimals() async {
    final list = await animalRepo.getAnimals();
    setState(() {
      animals = list;
    });
  }

  void navigateToDashboard(String animalId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AnimalDashboard(animalId: animalId)),
    );
  }

  void navigateToRegister() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RegisterAnimalScreen()),
    );
    loadAnimals(); // reload after adding
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registered Animals"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: navigateToRegister,
          ),
        ],
      ),
      body: animals.isEmpty
          ? const Center(child: Text("No animals registered"))
          : ListView.builder(
              itemCount: animals.length,
              itemBuilder: (_, index) {
                final a = animals[index];
                return ListTile(
                  title: Text("${a['name']} (${a['category']})"),
                  subtitle: Text("Species: ${a['species']}, Age: ${a['age']}"),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () => navigateToDashboard(a['id']),
                );
              },
            ),
    );
  }
}
