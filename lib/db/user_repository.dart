// user_repository.dart
import 'app_database.dart';

class UserRepository {
  final dbProvider = AppDatabase.instance;

  /// CREATE USER
  Future<void> createUser({
    required String username,
    required String password,
    required String role,
    required String fullName,
  }) async {
    final db = await dbProvider.database;

    await db.insert("users", {
      "username": username,
      "password": password, // store as plain text
      "role": role,
      "full_name": fullName,
      "created_at": DateTime.now().toIso8601String(),
    });
  }

  /// LOGIN FUNCTION (PLAIN TEXT)
  Future<Map<String, dynamic>?> login(String username, String password) async {
    final db = await dbProvider.database;

    final result = await db.query(
      "users",
      where: "username = ? AND password = ?", // compare plain text
      whereArgs: [username, password],
    );

    if (result.isEmpty) return null;

    return result.first;
  }

  /// GET ALL USERS
  Future<List<Map<String, dynamic>>> getUsers() async {
    final db = await dbProvider.database;
    return await db.query("users");
  }

  /// UPDATE USER PROFILE
  Future<void> updateUser({
    required int id,
    required String fullName,
    required String username,
  }) async {
    final db = await dbProvider.database;

    await db.update(
      "users",
      {"full_name": fullName, "username": username},
      where: "id = ?",
      whereArgs: [id],
    );
  }

  /// DELETE USER
  Future<void> deleteUser(int id) async {
    final db = await dbProvider.database;
    await db.delete("users", where: "id = ?", whereArgs: [id]);
  }
}
