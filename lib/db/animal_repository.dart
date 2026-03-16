// import 'app_database.dart';

// class AnimalRepository {
//   final dbProvider = AppDatabase.instance;

//   /// GENERATE UNIQUE ANIMAL ID
//   Future<String> generateAnimalId(String category) async {
//     final db = await dbProvider.database;

//     final result = await db.rawQuery(
//       "SELECT COUNT(*) as count FROM animals WHERE category = ?",
//       [category],
//     );

//     int count = result.first["count"] as int;

//     count++;

//     final prefix = category.substring(0, 3).toUpperCase();

//     return "$prefix-${count.toString().padLeft(3, '0')}";
//   }

//   /// REGISTER ANIMAL
//   Future<void> registerAnimal({
//     required String id,
//     required String name,
//     required String species,
//     required String category,
//     required String sex,
//     required int age,
//   }) async {
//     final db = await dbProvider.database;

//     await db.insert("animals", {
//       "id": id,
//       "name": name,
//       "species": species,
//       "category": category,
//       "sex": sex,
//       "age": age,
//       "created_at": DateTime.now().toIso8601String(),
//     });
//   }

//   /// GET ALL ANIMALS
//   Future<List<Map<String, dynamic>>> getAnimals() async {
//     final db = await dbProvider.database;

//     return await db.query("animals", orderBy: "created_at DESC");
//   }

//   /// GET ONE ANIMAL
//   Future<Map<String, dynamic>?> getAnimal(String id) async {
//     final db = await dbProvider.database;

//     final result = await db.query("animals", where: "id=?", whereArgs: [id]);

//     if (result.isEmpty) return null;

//     return result.first;
//   }

//   /// DELETE ANIMAL
//   Future<void> deleteAnimal(String id) async {
//     final db = await dbProvider.database;

//     await db.delete("animals", where: "id=?", whereArgs: [id]);
//   }
// }

import 'app_database.dart';

class AnimalRepository {
  final dbProvider = AppDatabase.instance;

  /// GENERATE UNIQUE ANIMAL ID
  Future<String> generateAnimalId(String category) async {
    final db = await dbProvider.database;

    final result = await db.rawQuery(
      "SELECT COUNT(*) as count FROM animals WHERE category = ?",
      [category],
    );

    int count = result.first["count"] as int;

    count++;

    final prefix = category.substring(0, 3).toUpperCase();

    return "$prefix-${count.toString().padLeft(3, '0')}";
  }

  /// REGISTER ANIMAL
  Future<void> registerAnimal({
    required String id,
    required String name,
    required String species,
    required String category,
    required String sex,
    required int age,
    String? image,
  }) async {
    final db = await dbProvider.database;

    await db.insert("animals", {
      "id": id,
      "name": name,
      "species": species,
      "category": category,
      "sex": sex,
      "age": age,
      "image": image,
      "created_at": DateTime.now().toIso8601String(),
    });
  }

  /// UPDATE ANIMAL
  Future<void> updateAnimal({
    required String id,
    required String name,
    required String species,
    required String category,
    required String sex,
    required int age,
    String? image,
  }) async {
    final db = await dbProvider.database;

    await db.update(
      "animals",
      {
        "name": name,
        "species": species,
        "category": category,
        "sex": sex,
        "age": age,
        "image": image,
      },
      where: "id = ?",
      whereArgs: [id],
    );
  }

  /// GET ALL ANIMALS
  Future<List<Map<String, dynamic>>> getAnimals() async {
    final db = await dbProvider.database;

    return await db.query("animals", orderBy: "created_at DESC");
  }

  /// GET ONE ANIMAL
  Future<Map<String, dynamic>?> getAnimal(String id) async {
    final db = await dbProvider.database;

    final result = await db.query("animals", where: "id = ?", whereArgs: [id]);

    if (result.isEmpty) return null;

    return result.first;
  }

  /// DELETE ANIMAL
  Future<void> deleteAnimal(String id) async {
    final db = await dbProvider.database;

    await db.delete("animals", where: "id = ?", whereArgs: [id]);
  }
}
