import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../db/diagnosis_repository.dart';
import '../db/animal_repository.dart';

class DiagnosisHistoryScreen extends StatefulWidget {
  final String animalId;

  const DiagnosisHistoryScreen({super.key, required this.animalId});

  @override
  State<DiagnosisHistoryScreen> createState() => _DiagnosisHistoryScreenState();
}

class _DiagnosisHistoryScreenState extends State<DiagnosisHistoryScreen> {
  final DiagnosisRepository diagnosisRepo = DiagnosisRepository();
  final AnimalRepository animalRepo = AnimalRepository();

  Map<String, dynamic>? animal;
  List<Map<String, dynamic>> diagnosisHistory = [];

  @override
  void initState() {
    super.initState();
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
      diagnosisHistory = history.reversed.toList(); // newest first
    });
  }

  /// Build a card for a single diagnosis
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
              "Recorded at: ${diag['created_at']}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text("Body Temp: ${diag['body_temperature']} °C"),
            Text("Heart Rate: ${diag['heart_rate']} bpm"),
            Text("Activity Level: ${diag['activity_level']}"),
            Text("Feeding Frequency: ${diag['feeding_frequency']}"),
            Text("Respiration Rate: ${diag['respiration_rate']}"),
            Text("Ambient Temp: ${diag['ambient_temperature']} °C"),
            Text("Humidity: ${diag['humidity']}%"),
            Text("Movement Speed: ${diag['movement_speed']}"),
            Text("Hour: ${diag['hour']}"),
            Text("Temp Rolling Mean: ${diag['temp_rolling_mean']}"),
            Text("Activity Rolling Mean: ${diag['activity_rolling_mean']}"),
            const SizedBox(height: 6),
            Text(
              "Health State: ${diag['health_state']}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            if (isFemale)
              Text(
                "Reproductive State: ${diag['reproductive_state']}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }

  /// Build trend graph for a value over time
  Widget buildTrendChart(String title, String key, Color color) {
    final data = diagnosisHistory
        .asMap()
        .entries
        .map(
          (e) => FlSpot(
            e.key.toDouble(),
            double.tryParse(e.value[key].toString()) ?? 0,
          ),
        )
        .toList();

    if (data.isEmpty) return const SizedBox.shrink();

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  lineBarsData: [
                    LineChartBarData(
                      spots: data,
                      isCurved: true,
                      barWidth: 3,
                      color: color,
                      dotData: FlDotData(show: true),
                    ),
                  ],
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, _) {
                          final index = value.toInt();
                          if (index >= 0 && index < diagnosisHistory.length) {
                            final date = diagnosisHistory[index]['created_at'];
                            return Text(
                              date.split('T')[0],
                              style: const TextStyle(fontSize: 10),
                            );
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                  ),
                  gridData: FlGridData(show: true),
                ),
              ),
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

    return Scaffold(
      appBar: AppBar(title: Text("${animal!['name']} Diagnosis History")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            ...diagnosisHistory.map(buildDiagnosisCard),

            const SizedBox(height: 15),

            /// Trend Charts
            buildTrendChart(
              "Body Temperature Trend",
              "body_temperature",
              Colors.red,
            ),
            buildTrendChart("Heart Rate Trend", "heart_rate", Colors.blue),
            buildTrendChart(
              "Activity Level Trend",
              "activity_level",
              Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}
