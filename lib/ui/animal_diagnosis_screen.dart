import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../db/diagnosis_repository.dart';

class AnimalDiagnosisHistoryScreen extends StatefulWidget {
  final String animalId;

  const AnimalDiagnosisHistoryScreen({super.key, required this.animalId});

  @override
  State<AnimalDiagnosisHistoryScreen> createState() =>
      _AnimalDiagnosisHistoryScreenState();
}

class _AnimalDiagnosisHistoryScreenState
    extends State<AnimalDiagnosisHistoryScreen> {
  final DiagnosisRepository diagnosisRepo = DiagnosisRepository();
  List<Map<String, dynamic>> diagnoses = [];

  @override
  void initState() {
    super.initState();
    _loadDiagnoses();
  }

  Future<void> _loadDiagnoses() async {
    final list = await diagnosisRepo.getDiagnoses(widget.animalId);
    setState(() {
      diagnoses = list;
    });
  }

  Color getHealthColor(String healthState) {
    switch (healthState.toLowerCase()) {
      case "healthy":
        return Colors.green;
      case "sick":
        return Colors.orange;
      case "critical":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget buildDiagnosisCard(Map<String, dynamic> diag) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Top: Health & Reproductive state
            Row(
              children: [
                Chip(
                  label: Text(diag['health_state']),
                  backgroundColor: getHealthColor(diag['health_state']),
                  labelStyle: const TextStyle(color: Colors.white),
                ),
                const SizedBox(width: 8),
                if (diag['reproductive_state'] != null &&
                    diag['reproductive_state'].isNotEmpty)
                  Chip(
                    label: Text(diag['reproductive_state']),
                    backgroundColor: Colors.purple,
                    labelStyle: const TextStyle(color: Colors.white),
                  ),
              ],
            ),
            const SizedBox(height: 6),

            /// Timestamp
            Text(
              "Recorded at: ${diag['created_at']}",
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const Divider(),

            /// All entered values
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: diag.entries
                  .where(
                    (e) =>
                        e.key != 'id' &&
                        e.key != 'animal_id' &&
                        e.key != 'health_state' &&
                        e.key != 'reproductive_state' &&
                        e.key != 'created_at',
                  )
                  .map(
                    (e) => Chip(
                      label: Text(
                        "${e.key.replaceAll('_', ' ').toUpperCase()}: ${e.value}",
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  /// Example: Line chart for body temperature
  Widget buildTemperatureChart() {
    if (diagnoses.isEmpty) return const SizedBox();

    final spots = diagnoses
        .asMap()
        .entries
        .map(
          (e) => FlSpot(
            e.key.toDouble(),
            double.tryParse(e.value['body_temperature'].toString()) ?? 0,
          ),
        )
        .toList();

    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true, reservedSize: 40),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  if (value.toInt() < diagnoses.length) {
                    final date = DateTime.parse(
                      diagnoses[value.toInt()]['created_at'],
                    );
                    return Text("${date.hour}:${date.minute}");
                  }
                  return const Text('');
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              barWidth: 3,
              color: Colors.red,
              dotData: FlDotData(show: true),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Diagnosis History")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: buildTemperatureChart(),
            ),
            const SizedBox(height: 12),
            diagnoses.isEmpty
                ? const Center(child: Text("No diagnoses recorded"))
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: diagnoses.length,
                    itemBuilder: (_, index) {
                      return buildDiagnosisCard(diagnoses[index]);
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
