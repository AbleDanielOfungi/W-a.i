// import 'package:flutter/material.dart';
// import '../ml/wildlife_model.dart';
// import '../db/diagnosis_repository.dart';
// import '../db/animal_repository.dart';

// class AnimalDashboard extends StatefulWidget {
//   final String animalId;

//   const AnimalDashboard({super.key, required this.animalId});

//   @override
//   State<AnimalDashboard> createState() => _AnimalDashboardState();
// }

// class _AnimalDashboardState extends State<AnimalDashboard> {
//   final WildlifeModel wildlifeModel = WildlifeModel();
//   final DiagnosisRepository diagnosisRepo = DiagnosisRepository();
//   final AnimalRepository animalRepo = AnimalRepository();

//   final Map<String, TextEditingController> controllers = {
//     'body_temperature': TextEditingController(),
//     'heart_rate': TextEditingController(),
//     'activity_level': TextEditingController(),
//     'feeding_frequency': TextEditingController(),
//     'respiration_rate': TextEditingController(),
//     'ambient_temperature': TextEditingController(),
//     'humidity': TextEditingController(),
//     'movement_speed': TextEditingController(),
//     'hour': TextEditingController(),
//     'temp_rolling_mean': TextEditingController(),
//     'activity_rolling_mean': TextEditingController(),
//   };

//   Map<String, String>? prediction;
//   List<Map<String, dynamic>> diagnosisHistory = [];

//   @override
//   void initState() {
//     super.initState();
//     wildlifeModel.load();
//     _loadHistory();
//   }

//   Future<void> _loadHistory() async {
//     final history = await diagnosisRepo.getDiagnoses(widget.animalId);
//     setState(() {
//       diagnosisHistory = history;
//     });
//   }

//   @override
//   void dispose() {
//     for (var c in controllers.values) {
//       c.dispose();
//     }
//     super.dispose();
//   }

//   void runPrediction() {
//     final input = controllers.values
//         .map((c) => double.tryParse(c.text) ?? 0.0)
//         .toList();

//     final result = wildlifeModel.predict(input);

//     setState(() {
//       prediction = result;
//     });
//   }

//   Future<void> saveDiagnosis() async {
//     if (prediction == null) return;

//     // Save diagnosis with all entered values
//     await diagnosisRepo.insertDiagnosis(
//       animalId: widget.animalId,
//       bodyTemperature: controllers['body_temperature']!.text,
//       heartRate: controllers['heart_rate']!.text,
//       activityLevel: controllers['activity_level']!.text,
//       feedingFrequency: controllers['feeding_frequency']!.text,
//       respirationRate: controllers['respiration_rate']!.text,
//       ambientTemperature: controllers['ambient_temperature']!.text,
//       humidity: controllers['humidity']!.text,
//       movementSpeed: controllers['movement_speed']!.text,
//       hour: controllers['hour']!.text,
//       tempRollingMean: controllers['temp_rolling_mean']!.text,
//       activityRollingMean: controllers['activity_rolling_mean']!.text,
//       healthState: prediction!['health']!,
//       reproductiveState: prediction!['reproductive']!,
//       createdAt: DateTime.now().toIso8601String(),
//     );

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Diagnosis saved successfully")),
//     );

//     await _loadHistory();
//   }

//   Widget buildTextField(String label) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: TextField(
//         controller: controllers[label],
//         keyboardType: TextInputType.number,
//         decoration: InputDecoration(
//           labelText: label.replaceAll('_', ' ').toUpperCase(),
//           border: const OutlineInputBorder(),
//         ),
//       ),
//     );
//   }

//   Widget buildDiagnosisCard(Map<String, dynamic> diag) {
//     return Card(
//       color: Colors.grey[100],
//       margin: const EdgeInsets.symmetric(vertical: 4),
//       child: ListTile(
//         title: Text(
//           "${diag['health_state']} / ${diag['reproductive_state']}",
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         subtitle: Text("Recorded at: ${diag['created_at']}"),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Animal Dashboard')),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           children: [
//             ...controllers.keys.map(buildTextField),
//             const SizedBox(height: 12),
//             ElevatedButton(
//               onPressed: runPrediction,
//               child: const Text('Predict Health & Reproductive State'),
//             ),
//             const SizedBox(height: 20),
//             if (prediction != null)
//               Card(
//                 color: Colors.green[50],
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     children: [
//                       Text(
//                         'Health State: ${prediction!['health']}',
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         'Reproductive State: ${prediction!['reproductive']}',
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 15),
//                       ElevatedButton(
//                         onPressed: saveDiagnosis,
//                         child: const Text("Save Diagnosis"),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             const SizedBox(height: 20),
//             const Divider(),
//             const SizedBox(height: 10),
//             const Text(
//               "Diagnosis History",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             ...diagnosisHistory.map(buildDiagnosisCard),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../ml/wildlife_model.dart';
import '../db/diagnosis_repository.dart';
import '../db/animal_repository.dart';

class AnimalDashboard extends StatefulWidget {
  final String animalId;

  const AnimalDashboard({super.key, required this.animalId});

  @override
  State<AnimalDashboard> createState() => _AnimalDashboardState();
}

class _AnimalDashboardState extends State<AnimalDashboard> {
  final WildlifeModel wildlifeModel = WildlifeModel();
  final DiagnosisRepository diagnosisRepo = DiagnosisRepository();
  final AnimalRepository animalRepo = AnimalRepository();

  Map<String, dynamic>? animal;
  Map<String, String>? prediction;
  List<Map<String, dynamic>> diagnosisHistory = [];

  final Map<String, TextEditingController> controllers = {
    'body_temperature': TextEditingController(),
    'heart_rate': TextEditingController(),
    'activity_level': TextEditingController(),
    'feeding_frequency': TextEditingController(),
    'respiration_rate': TextEditingController(),
    'ambient_temperature': TextEditingController(),
    'humidity': TextEditingController(),
    'movement_speed': TextEditingController(),
    'hour': TextEditingController(),
    'temp_rolling_mean': TextEditingController(),
    'activity_rolling_mean': TextEditingController(),
  };

  @override
  void initState() {
    super.initState();
    wildlifeModel.load();
    loadAnimal();
    loadHistory();
  }

  Future<void> loadAnimal() async {
    final data = await animalRepo.getAnimal(widget.animalId);

    setState(() {
      animal = data;
    });
  }

  Future<void> loadHistory() async {
    final history = await diagnosisRepo.getDiagnoses(widget.animalId);

    setState(() {
      diagnosisHistory = history;
    });
  }

  @override
  void dispose() {
    for (var c in controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  /// RUN AI MODEL
  void runPrediction() {
    final input = controllers.values
        .map((c) => double.tryParse(c.text) ?? 0.0)
        .toList();

    final result = wildlifeModel.predict(input);

    setState(() {
      prediction = result;
    });
  }

  /// SAVE DIAGNOSIS
  Future<void> saveDiagnosis() async {
    if (prediction == null) return;

    final isFemale = animal?['sex'] == "Female";

    await diagnosisRepo.insertDiagnosis(
      animalId: widget.animalId,
      bodyTemperature: controllers['body_temperature']!.text,
      heartRate: controllers['heart_rate']!.text,
      activityLevel: controllers['activity_level']!.text,
      feedingFrequency: controllers['feeding_frequency']!.text,
      respirationRate: controllers['respiration_rate']!.text,
      ambientTemperature: controllers['ambient_temperature']!.text,
      humidity: controllers['humidity']!.text,
      movementSpeed: controllers['movement_speed']!.text,
      hour: controllers['hour']!.text,
      tempRollingMean: controllers['temp_rolling_mean']!.text,
      activityRollingMean: controllers['activity_rolling_mean']!.text,
      healthState: prediction!['health']!,
      reproductiveState: isFemale ? prediction!['reproductive']! : "",
      createdAt: DateTime.now().toIso8601String(),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Diagnosis saved successfully")),
    );

    loadHistory();
  }

  /// INPUT FIELD
  Widget buildTextField(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controllers[label],
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label.replaceAll('_', ' ').toUpperCase(),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  /// HISTORY CARD
  Widget buildDiagnosisCard(Map<String, dynamic> diag) {
    final isFemale = animal?['sex'] == "Female";

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Health State: ${diag['health_state']}",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),

            if (isFemale)
              Text(
                "Reproductive State: ${diag['reproductive_state']}",
                style: const TextStyle(fontSize: 15),
              ),

            const SizedBox(height: 6),

            Text(
              "Date: ${diag['created_at']}",
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (animal == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final isFemale = animal!['sex'] == "Female";

    return Scaffold(
      appBar: AppBar(title: Text("${animal!['name']} Dashboard")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            /// ANIMAL INFO CARD
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.pets, size: 40),
                title: Text(
                  animal!['name'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "Species: ${animal!['species']} | Sex: ${animal!['sex']} | Age: ${animal!['age']}",
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// INPUT FIELDS
            ...controllers.keys.map(buildTextField),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: runPrediction,
              child: const Text('Predict Health'),
            ),

            const SizedBox(height: 20),

            /// PREDICTION RESULT
            if (prediction != null)
              Card(
                color: Colors.green[50],
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Health State: ${prediction!['health']}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      if (isFemale)
                        Text(
                          'Reproductive State: ${prediction!['reproductive']}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                      const SizedBox(height: 15),

                      ElevatedButton(
                        onPressed: saveDiagnosis,
                        child: const Text("Save Diagnosis"),
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 25),

            const Divider(),

            const SizedBox(height: 10),

            const Text(
              "Diagnosis History",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            if (diagnosisHistory.isEmpty)
              const Text("No diagnosis recorded yet"),

            ...diagnosisHistory.map(buildDiagnosisCard),
          ],
        ),
      ),
    );
  }
}
