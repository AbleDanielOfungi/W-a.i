// register_animal_screen.dart
import 'package:flutter/material.dart';
import '../db/animal_repository.dart';
import 'package:uuid/uuid.dart';

class RegisterAnimalScreen extends StatefulWidget {
  const RegisterAnimalScreen({super.key});

  @override
  State<RegisterAnimalScreen> createState() => _RegisterAnimalScreenState();
}

class _RegisterAnimalScreenState extends State<RegisterAnimalScreen> {
  final _formKey = GlobalKey<FormState>();
  final animalRepo = AnimalRepository();
  final nameController = TextEditingController();
  final speciesController = TextEditingController();
  final ageController = TextEditingController();
  String category = "Lion"; // default
  String sex = "Male"; // default

  final List<String> categories = ["Lion", "Elephant", "Leopard", "Giraffe"];
  final List<String> sexes = ["Male", "Female"];

  @override
  void dispose() {
    nameController.dispose();
    speciesController.dispose();
    ageController.dispose();
    super.dispose();
  }

  void saveAnimal() async {
    if (!_formKey.currentState!.validate()) return;

    final id = const Uuid().v4(); // unique ID

    await animalRepo.registerAnimal(
      id: id,
      name: nameController.text,
      species: speciesController.text,
      category: category,
      sex: sex,
      age: int.tryParse(ageController.text) ?? 0,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Animal registered successfully")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register Animal")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Animal Name"),
                validator: (v) => v!.isEmpty ? "Required" : null,
              ),
              TextFormField(
                controller: speciesController,
                decoration: const InputDecoration(labelText: "Species"),
                validator: (v) => v!.isEmpty ? "Required" : null,
              ),
              TextFormField(
                controller: ageController,
                decoration: const InputDecoration(labelText: "Age"),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty || int.tryParse(v) == null
                    ? "Invalid age"
                    : null,
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: category,
                items: categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => category = v!),
                decoration: const InputDecoration(labelText: "Category"),
              ),
              DropdownButtonFormField<String>(
                value: sex,
                items: sexes
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => sex = v!),
                decoration: const InputDecoration(labelText: "Sex"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveAnimal,
                child: const Text("Save Animal"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
