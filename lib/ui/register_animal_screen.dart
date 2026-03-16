// // register_animal_screen.dart
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import '../db/animal_repository.dart';
// import 'package:uuid/uuid.dart';

// class RegisterAnimalScreen extends StatefulWidget {
//   const RegisterAnimalScreen({super.key});

//   @override
//   State<RegisterAnimalScreen> createState() => _RegisterAnimalScreenState();
// }

// class _RegisterAnimalScreenState extends State<RegisterAnimalScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final animalRepo = AnimalRepository();

//   final nameController = TextEditingController();
//   final speciesController = TextEditingController();
//   final ageController = TextEditingController();

//   String category = "Lion";
//   String sex = "Male";

//   File? selectedImage;
//   final ImagePicker picker = ImagePicker();

//   final List<String> categories = ["Lion", "Elephant", "Leopard", "Giraffe"];
//   final List<String> sexes = ["Male", "Female"];

//   @override
//   void dispose() {
//     nameController.dispose();
//     speciesController.dispose();
//     ageController.dispose();
//     super.dispose();
//   }

//   /// PICK IMAGE
//   Future pickImage(ImageSource source) async {
//     final picked = await picker.pickImage(source: source);

//     if (picked != null) {
//       setState(() {
//         selectedImage = File(picked.path);
//       });
//     }
//   }

//   /// SAVE ANIMAL
//   void saveAnimal() async {
//     if (!_formKey.currentState!.validate()) return;

//     final id = const Uuid().v4();

//     await animalRepo.registerAnimal(
//       id: id,
//       name: nameController.text,
//       species: speciesController.text,
//       category: category,
//       sex: sex,
//       age: int.tryParse(ageController.text) ?? 0,
//       image: selectedImage?.path,
//     );

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Animal registered successfully")),
//     );

//     Navigator.pop(context, true);
//   }

//   /// IMAGE PREVIEW
//   Widget imagePreview() {
//     if (selectedImage == null) {
//       return Container(
//         height: 180,
//         width: double.infinity,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.grey),
//         ),
//         child: const Center(child: Text("No Image Selected")),
//       );
//     }

//     return ClipRRect(
//       borderRadius: BorderRadius.circular(12),
//       child: Image.file(
//         selectedImage!,
//         height: 180,
//         width: double.infinity,
//         fit: BoxFit.cover,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Register Animal"),
//         centerTitle: true,
//         backgroundColor: Colors.green,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Card(
//           elevation: 6,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 children: [
//                   /// IMAGE PREVIEW
//                   imagePreview(),

//                   const SizedBox(height: 10),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       ElevatedButton.icon(
//                         icon: const Icon(Icons.camera_alt),
//                         label: const Text("Camera"),
//                         onPressed: () => pickImage(ImageSource.camera),
//                       ),
//                       ElevatedButton.icon(
//                         icon: const Icon(Icons.photo),
//                         label: const Text("Gallery"),
//                         onPressed: () => pickImage(ImageSource.gallery),
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 20),

//                   /// NAME
//                   TextFormField(
//                     controller: nameController,
//                     decoration: const InputDecoration(
//                       labelText: "Animal Name",
//                       prefixIcon: Icon(Icons.pets),
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (v) => v!.isEmpty ? "Required" : null,
//                   ),

//                   const SizedBox(height: 12),

//                   /// SPECIES
//                   TextFormField(
//                     controller: speciesController,
//                     decoration: const InputDecoration(
//                       labelText: "Species",
//                       prefixIcon: Icon(Icons.category),
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (v) => v!.isEmpty ? "Required" : null,
//                   ),

//                   const SizedBox(height: 12),

//                   /// AGE
//                   TextFormField(
//                     controller: ageController,
//                     decoration: const InputDecoration(
//                       labelText: "Age",
//                       prefixIcon: Icon(Icons.calendar_today),
//                       border: OutlineInputBorder(),
//                     ),
//                     keyboardType: TextInputType.number,
//                     validator: (v) => v!.isEmpty || int.tryParse(v) == null
//                         ? "Invalid age"
//                         : null,
//                   ),

//                   const SizedBox(height: 12),

//                   /// CATEGORY
//                   DropdownButtonFormField<String>(
//                     value: category,
//                     items: categories
//                         .map((c) => DropdownMenuItem(value: c, child: Text(c)))
//                         .toList(),
//                     onChanged: (v) => setState(() => category = v!),
//                     decoration: const InputDecoration(
//                       labelText: "Category",
//                       prefixIcon: Icon(Icons.list),
//                       border: OutlineInputBorder(),
//                     ),
//                   ),

//                   const SizedBox(height: 12),

//                   /// SEX
//                   DropdownButtonFormField<String>(
//                     value: sex,
//                     items: sexes
//                         .map((s) => DropdownMenuItem(value: s, child: Text(s)))
//                         .toList(),
//                     onChanged: (v) => setState(() => sex = v!),
//                     decoration: const InputDecoration(
//                       labelText: "Sex",
//                       prefixIcon: Icon(Icons.male),
//                       border: OutlineInputBorder(),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: saveAnimal,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.green[700],
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       child: const Text(
//                         "Save Animal",
//                         style: TextStyle(fontSize: 16),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// register_animal_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../db/animal_repository.dart';

class RegisterAnimalScreen extends StatefulWidget {
  final Map<String, dynamic>? animal;

  const RegisterAnimalScreen({super.key, this.animal});

  @override
  State<RegisterAnimalScreen> createState() => _RegisterAnimalScreenState();
}

class _RegisterAnimalScreenState extends State<RegisterAnimalScreen> {
  final _formKey = GlobalKey<FormState>();
  final animalRepo = AnimalRepository();

  final nameController = TextEditingController();
  final speciesController = TextEditingController();
  final ageController = TextEditingController();

  String category = "Lion";
  String sex = "Male";

  File? selectedImage;
  final ImagePicker picker = ImagePicker();

  final List<String> categories = ["Lion", "Elephant", "Leopard", "Giraffe"];
  final List<String> sexes = ["Male", "Female"];

  @override
  void initState() {
    super.initState();

    /// IF EDITING AN ANIMAL
    if (widget.animal != null) {
      nameController.text = widget.animal!['name'];
      speciesController.text = widget.animal!['species'];
      ageController.text = widget.animal!['age'].toString();
      category = widget.animal!['category'];
      sex = widget.animal!['sex'];

      if (widget.animal!['image'] != null) {
        selectedImage = File(widget.animal!['image']);
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    speciesController.dispose();
    ageController.dispose();
    super.dispose();
  }

  /// PICK IMAGE
  Future pickImage(ImageSource source) async {
    final picked = await picker.pickImage(source: source);

    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
      });
    }
  }

  /// SAVE OR UPDATE ANIMAL
  void saveAnimal() async {
    if (!_formKey.currentState!.validate()) return;

    if (widget.animal == null) {
      /// CREATE NEW ANIMAL
      final id = const Uuid().v4();

      await animalRepo.registerAnimal(
        id: id,
        name: nameController.text,
        species: speciesController.text,
        category: category,
        sex: sex,
        age: int.tryParse(ageController.text) ?? 0,
        image: selectedImage?.path,
      );
    } else {
      /// UPDATE EXISTING ANIMAL
      await animalRepo.updateAnimal(
        id: widget.animal!['id'],
        name: nameController.text,
        species: speciesController.text,
        category: category,
        sex: sex,
        age: int.tryParse(ageController.text) ?? 0,
        image: selectedImage?.path,
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.animal == null
              ? "Animal registered successfully"
              : "Animal updated successfully",
        ),
      ),
    );

    Navigator.pop(context, true);
  }

  /// IMAGE PREVIEW
  Widget imagePreview() {
    if (selectedImage == null) {
      return Container(
        height: 180,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(child: Text("No Image Selected")),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.file(
        selectedImage!,
        height: 180,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.animal != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? "Edit Animal" : "Register Animal"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  /// IMAGE
                  imagePreview(),

                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        icon: const Icon(Icons.camera_alt),
                        label: const Text("Camera"),
                        onPressed: () => pickImage(ImageSource.camera),
                      ),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.photo),
                        label: const Text("Gallery"),
                        onPressed: () => pickImage(ImageSource.gallery),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// NAME
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: "Animal Name",
                      prefixIcon: Icon(Icons.pets),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),

                  const SizedBox(height: 12),

                  /// SPECIES
                  TextFormField(
                    controller: speciesController,
                    decoration: const InputDecoration(
                      labelText: "Species",
                      prefixIcon: Icon(Icons.category),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),

                  const SizedBox(height: 12),

                  /// AGE
                  TextFormField(
                    controller: ageController,
                    decoration: const InputDecoration(
                      labelText: "Age",
                      prefixIcon: Icon(Icons.calendar_today),
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (v) => v!.isEmpty || int.tryParse(v) == null
                        ? "Invalid age"
                        : null,
                  ),

                  const SizedBox(height: 12),

                  /// CATEGORY
                  DropdownButtonFormField<String>(
                    value: category,
                    items: categories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) => setState(() => category = v!),
                    decoration: const InputDecoration(
                      labelText: "Category",
                      prefixIcon: Icon(Icons.list),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// SEX
                  DropdownButtonFormField<String>(
                    value: sex,
                    items: sexes
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (v) => setState(() => sex = v!),
                    decoration: const InputDecoration(
                      labelText: "Sex",
                      prefixIcon: Icon(Icons.male),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// SAVE BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: saveAnimal,
                      child: Text(isEdit ? "Update Animal" : "Save Animal"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
