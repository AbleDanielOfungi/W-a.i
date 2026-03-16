// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';

// class AppDatabase {
//   static final AppDatabase instance = AppDatabase._init();
//   static Database? _database;

//   AppDatabase._init();

//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDB('wildlife_health.db');
//     return _database!;
//   }

//   Future<Database> _initDB(String filePath) async {
//     final dbPath = await getDatabasesPath();
//     final path = join(dbPath, filePath);

//     return await openDatabase(path, version: 1, onCreate: _createDB);
//   }

//   Future _createDB(Database db, int version) async {
//     /// USERS TABLE
//     await db.execute('''
//     CREATE TABLE users(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       username TEXT UNIQUE,
//       password TEXT,
//       role TEXT,
//       full_name TEXT,
//       created_at TEXT
//     )
//     ''');

//     /// ANIMALS TABLE
//     await db.execute('''
//     CREATE TABLE animals(
//       id TEXT PRIMARY KEY,
//       name TEXT,
//       species TEXT,
//       category TEXT,
//       sex TEXT,
//       age INTEGER,
//       created_at TEXT
//     )
//     ''');

//     /// DIAGNOSIS TABLE
//     await db.execute('''
//     CREATE TABLE diagnosis(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,

//       animal_id TEXT,

//       body_temperature REAL,
//       heart_rate REAL,
//       activity_level REAL,
//       feeding_frequency REAL,
//       respiration_rate REAL,
//       ambient_temperature REAL,
//       humidity REAL,
//       movement_speed REAL,
//       hour REAL,
//       temp_rolling_mean REAL,
//       activity_rolling_mean REAL,

//       health_state TEXT,
//       reproductive_state TEXT,

//       created_at TEXT,

//       FOREIGN KEY (animal_id) REFERENCES animals(id)
//     )
//     ''');

//     /// CREATE DEFAULT ADMIN
//     await db.insert("users", {
//       "username": "admin",
//       "password": "admin123",
//       "role": "admin",
//       "full_name": "System Administrator",
//       "created_at": DateTime.now().toString(),
//     });
//   }
// }

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._init();
  static Database? _database;

  AppDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('wildlife_health.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    /// USERS TABLE
    await db.execute('''
    CREATE TABLE users(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      username TEXT UNIQUE NOT NULL,
      password TEXT NOT NULL,
      role TEXT NOT NULL,
      full_name TEXT NOT NULL,
      created_at TEXT
    )
    ''');

    /// ANIMALS TABLE
    await db.execute('''
    CREATE TABLE animals(
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      species TEXT,
      category TEXT,
      sex TEXT,
      age INTEGER,
      image TEXT,
      created_at TEXT
    )
    ''');

    /// DIAGNOSIS TABLE
    await db.execute('''
    CREATE TABLE diagnosis(
      id INTEGER PRIMARY KEY AUTOINCREMENT,

      animal_id TEXT,

      body_temperature REAL,
      heart_rate REAL,
      activity_level REAL,
      feeding_frequency REAL,
      respiration_rate REAL,
      ambient_temperature REAL,
      humidity REAL,
      movement_speed REAL,
      hour REAL,
      temp_rolling_mean REAL,
      activity_rolling_mean REAL,

      health_state TEXT,
      reproductive_state TEXT,

      created_at TEXT,

      FOREIGN KEY (animal_id) REFERENCES animals(id)
    )
    ''');

    /// DEFAULT ADMIN ACCOUNT
    await db.insert("users", {
      "username": "admin",
      "password": "admin123",
      "role": "admin",
      "full_name": "System Administrator",
      "created_at": DateTime.now().toIso8601String(),
    });
  }
}
