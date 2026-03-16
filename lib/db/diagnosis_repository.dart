// diagnosis_repository.dart
import 'package:sqflite/sqflite.dart';
import 'app_database.dart';

class DiagnosisRepository {
  final dbProvider = AppDatabase.instance;

  /// Insert a new diagnosis record for an animal
  Future<void> insertDiagnosis({
    required String animalId,
    required String bodyTemperature,
    required String heartRate,
    required String activityLevel,
    required String feedingFrequency,
    required String respirationRate,
    required String ambientTemperature,
    required String humidity,
    required String movementSpeed,
    required String hour,
    required String tempRollingMean,
    required String activityRollingMean,
    required String healthState,
    required String reproductiveState,
    required String createdAt,
  }) async {
    final db = await dbProvider.database;

    await db.insert("diagnosis", {
      "animal_id": animalId,
      "body_temperature": bodyTemperature,
      "heart_rate": heartRate,
      "activity_level": activityLevel,
      "feeding_frequency": feedingFrequency,
      "respiration_rate": respirationRate,
      "ambient_temperature": ambientTemperature,
      "humidity": humidity,
      "movement_speed": movementSpeed,
      "hour": hour,
      "temp_rolling_mean": tempRollingMean,
      "activity_rolling_mean": activityRollingMean,
      "health_state": healthState,
      "reproductive_state": reproductiveState,
      "created_at": createdAt,
    });
  }

  /// Get all diagnosis records for a specific animal, newest first
  Future<List<Map<String, dynamic>>> getDiagnoses(String animalId) async {
    final db = await dbProvider.database;

    final result = await db.query(
      "diagnosis",
      where: "animal_id = ?",
      whereArgs: [animalId],
      orderBy: "created_at DESC",
    );

    return result;
  }
}
