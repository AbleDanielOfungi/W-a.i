import 'package:flutter/material.dart';
import 'db/app_database.dart';
import 'db/user_repository.dart';
import 'ui/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SQLite database
  await AppDatabase.instance.database;

  // Create default admin if database is empty
  await createDefaultAdmin();

  runApp(const WildlifeHealthApp());
}

Future<void> createDefaultAdmin() async {
  final repo = UserRepository();
  final users = await repo.getUsers();

  if (users.isEmpty) {
    await repo.createUser(
      username: "admin",
      password: "admin123", // plain text
      role: "admin",
      fullName: "System Administrator",
    );

    print("Default admin created: admin / admin123");
  } else {
    print("Existing users in DB: $users");
  }
}

class WildlifeHealthApp extends StatelessWidget {
  const WildlifeHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wildlife Health Monitor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.light,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
