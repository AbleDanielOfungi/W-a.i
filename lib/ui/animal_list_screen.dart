// import 'dart:io';
// import 'package:flutter/material.dart';
// import '../db/animal_repository.dart';
// import 'animal_dashboard.dart';
// import 'register_animal_screen.dart';

// class AnimalListScreen extends StatefulWidget {
//   const AnimalListScreen({super.key});

//   @override
//   State<AnimalListScreen> createState() => _AnimalListScreenState();
// }

// class _AnimalListScreenState extends State<AnimalListScreen> {
//   final animalRepo = AnimalRepository();

//   List<Map<String, dynamic>> animals = [];
//   List<Map<String, dynamic>> filteredAnimals = [];

//   final searchController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     loadAnimals();
//   }

//   void loadAnimals() async {
//     final list = await animalRepo.getAnimals();

//     setState(() {
//       animals = list;
//       filteredAnimals = list;
//     });
//   }

//   void searchAnimals(String query) {
//     final filtered = animals.where((animal) {
//       final name = animal['name'].toLowerCase();
//       final category = animal['category'].toLowerCase();
//       return name.contains(query.toLowerCase()) ||
//           category.contains(query.toLowerCase());
//     }).toList();

//     setState(() {
//       filteredAnimals = filtered;
//     });
//   }

//   void navigateToDashboard(String animalId) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (_) => AnimalDashboard(animalId: animalId)),
//     );
//   }

//   void navigateToRegister() async {
//     await Navigator.push(
//       context,
//       MaterialPageRoute(builder: (_) => const RegisterAnimalScreen()),
//     );

//     loadAnimals();
//   }

//   void editAnimal(Map<String, dynamic> animal) async {
//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(builder: (_) => RegisterAnimalScreen(animal: animal)),
//     );

//     if (result == true) {
//       loadAnimals();
//     }
//   }

//   void deleteAnimal(String id) async {
//     final confirm = await showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Delete Animal"),
//         content: const Text("Are you sure you want to delete this animal?"),
//         actions: [
//           TextButton(
//             child: const Text("Cancel"),
//             onPressed: () => Navigator.pop(context, false),
//           ),
//           ElevatedButton(
//             child: const Text("Delete"),
//             onPressed: () => Navigator.pop(context, true),
//           ),
//         ],
//       ),
//     );

//     if (confirm == true) {
//       await animalRepo.deleteAnimal(id);
//       loadAnimals();
//     }
//   }

//   Color categoryColor(String category) {
//     switch (category.toLowerCase()) {
//       case "lion":
//         return Colors.orange;
//       case "elephant":
//         return Colors.grey;
//       case "leopard":
//         return Colors.brown;
//       case "giraffe":
//         return Colors.amber;
//       default:
//         return Colors.blue;
//     }
//   }

//   Widget animalCard(Map<String, dynamic> animal) {
//     return Card(
//       elevation: 4,
//       margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//       child: InkWell(
//         onTap: () => navigateToDashboard(animal['id']),
//         child: Padding(
//           padding: const EdgeInsets.all(12),
//           child: Row(
//             children: [
//               /// IMAGE
//               animal['image'] != null
//                   ? ClipRRect(
//                       borderRadius: BorderRadius.circular(10),
//                       child: Image.file(
//                         File(animal['image']),
//                         width: 70,
//                         height: 70,
//                         fit: BoxFit.cover,
//                       ),
//                     )
//                   : Container(
//                       width: 70,
//                       height: 70,
//                       decoration: BoxDecoration(
//                         color: Colors.green[100],
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: const Icon(Icons.pets, size: 35),
//                     ),

//               const SizedBox(width: 12),

//               /// ANIMAL INFO
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       animal['name'],
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),

//                     const SizedBox(height: 4),

//                     Text(
//                       "Species: ${animal['species']}",
//                       style: const TextStyle(color: Colors.grey),
//                     ),

//                     const SizedBox(height: 6),

//                     Row(
//                       children: [
//                         /// CATEGORY TAG
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 8,
//                             vertical: 3,
//                           ),
//                           decoration: BoxDecoration(
//                             color: categoryColor(animal['category']),
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           child: Text(
//                             animal['category'],
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 12,
//                             ),
//                           ),
//                         ),

//                         const SizedBox(width: 8),

//                         /// AGE
//                         Text(
//                           "Age: ${animal['age']}",
//                           style: const TextStyle(fontSize: 12),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),

//               /// ACTIONS
//               PopupMenuButton(
//                 itemBuilder: (_) => [
//                   const PopupMenuItem(
//                     value: "dashboard",
//                     child: Text("Open Dashboard"),
//                   ),
//                   const PopupMenuItem(value: "edit", child: Text("Edit")),
//                   const PopupMenuItem(value: "delete", child: Text("Delete")),
//                 ],
//                 onSelected: (value) {
//                   if (value == "dashboard") {
//                     navigateToDashboard(animal['id']);
//                   }

//                   if (value == "edit") {
//                     editAnimal(animal);
//                   }

//                   if (value == "delete") {
//                     deleteAnimal(animal['id']);
//                   }
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Registered Animals")),

//       floatingActionButton: FloatingActionButton(
//         onPressed: navigateToRegister,
//         child: const Icon(Icons.add),
//       ),

//       body: Column(
//         children: [
//           /// SEARCH BAR
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: TextField(
//               controller: searchController,
//               decoration: InputDecoration(
//                 hintText: "Search animals...",
//                 prefixIcon: const Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               onChanged: searchAnimals,
//             ),
//           ),

//           /// LIST
//           Expanded(
//             child: filteredAnimals.isEmpty
//                 ? const Center(
//                     child: Text(
//                       "No animals registered",
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   )
//                 : ListView.builder(
//                     itemCount: filteredAnimals.length,
//                     itemBuilder: (_, index) {
//                       return animalCard(filteredAnimals[index]);
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:wildlife_dashboard/ui/animal_diagnosis_screen.dart';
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
  List<Map<String, dynamic>> filteredAnimals = [];

  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadAnimals();
  }

  void loadAnimals() async {
    final list = await animalRepo.getAnimals();

    setState(() {
      animals = list;
      filteredAnimals = list;
    });
  }

  void searchAnimals(String query) {
    final filtered = animals.where((animal) {
      final name = animal['name'].toLowerCase();
      final category = animal['category'].toLowerCase();
      return name.contains(query.toLowerCase()) ||
          category.contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredAnimals = filtered;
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
    loadAnimals();
  }

  void editAnimal(Map<String, dynamic> animal) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RegisterAnimalScreen(animal: animal)),
    );

    if (result == true) {
      loadAnimals();
    }
  }

  void deleteAnimal(String id) async {
    final confirm = await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Animal"),
        content: const Text("Are you sure you want to delete this animal?"),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context, false),
          ),
          ElevatedButton(
            child: const Text("Delete"),
            onPressed: () => Navigator.pop(context, true),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await animalRepo.deleteAnimal(id);
      loadAnimals();
    }
  }

  Color categoryColor(String category) {
    switch (category.toLowerCase()) {
      case "lion":
        return Colors.orange;
      case "elephant":
        return Colors.grey;
      case "leopard":
        return Colors.brown;
      case "giraffe":
        return Colors.amber;
      default:
        return Colors.blue;
    }
  }

  Widget animalCard(Map<String, dynamic> animal) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        onTap: () => navigateToDashboard(animal['id']),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              /// IMAGE
              animal['image'] != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        File(animal['image']),
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    )
                  : Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.green[100],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.pets, size: 35),
                    ),

              const SizedBox(width: 12),

              /// ANIMAL INFO
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      animal['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Species: ${animal['species']}",
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        /// CATEGORY TAG
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: categoryColor(animal['category']),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            animal['category'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),

                        /// AGE
                        Text(
                          "Age: ${animal['age']}",
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              /// ACTIONS
              PopupMenuButton(
                itemBuilder: (_) => [
                  const PopupMenuItem(
                    value: "dashboard",
                    child: Text("Open Dashboard"),
                  ),
                  const PopupMenuItem(
                    value: "diagnosis",
                    child: Text("Diagnosis History"),
                  ),
                  const PopupMenuItem(value: "edit", child: Text("Edit")),
                  const PopupMenuItem(value: "delete", child: Text("Delete")),
                ],
                onSelected: (value) {
                  if (value == "dashboard") {
                    navigateToDashboard(animal['id']);
                  }

                  if (value == "diagnosis") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AnimalDiagnosisHistoryScreen(
                          animalId: animal['id'],
                        ),
                      ),
                    );
                  }

                  if (value == "edit") {
                    editAnimal(animal);
                  }

                  if (value == "delete") {
                    deleteAnimal(animal['id']);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registered Animals")),

      floatingActionButton: FloatingActionButton(
        onPressed: navigateToRegister,
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          /// SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search animals...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: searchAnimals,
            ),
          ),

          /// LIST
          Expanded(
            child: filteredAnimals.isEmpty
                ? const Center(
                    child: Text(
                      "No animals registered",
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredAnimals.length,
                    itemBuilder: (_, index) {
                      return animalCard(filteredAnimals[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
