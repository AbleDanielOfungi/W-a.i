// // user_list_screen.dart
// import 'package:flutter/material.dart';
// import '../db/user_repository.dart';

// class UserListScreen extends StatefulWidget {
//   const UserListScreen({super.key});

//   @override
//   State<UserListScreen> createState() => _UserListScreenState();
// }

// class _UserListScreenState extends State<UserListScreen> {
//   final UserRepository userRepo = UserRepository();
//   List<Map<String, dynamic>> users = [];
//   bool _loading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadUsers();
//   }

//   void loadUsers() async {
//     final allUsers = await userRepo.getUsers();
//     setState(() {
//       users = allUsers;
//       _loading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Users List")),
//       body: _loading
//           ? const Center(child: CircularProgressIndicator())
//           : users.isEmpty
//           ? const Center(child: Text("No users found"))
//           : ListView.builder(
//               itemCount: users.length,
//               itemBuilder: (context, index) {
//                 final u = users[index];
//                 return ListTile(
//                   title: Text(u['username']),
//                   subtitle: Text(
//                     "Full Name: ${u['full_name']} | Role: ${u['role']}",
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

// user_list_screen.dart
import 'package:flutter/material.dart';
import '../db/user_repository.dart';
import 'create_user_screen.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final UserRepository userRepo = UserRepository();
  List<Map<String, dynamic>> users = [];
  List<Map<String, dynamic>> filteredUsers = [];
  bool _loading = true;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  void loadUsers() async {
    final allUsers = await userRepo.getUsers();
    setState(() {
      users = allUsers;
      filteredUsers = allUsers;
      _loading = false;
    });
  }

  void filterUsers(String query) {
    final lowerQuery = query.toLowerCase();
    setState(() {
      filteredUsers = users.where((u) {
        final username = u['username'].toLowerCase();
        final fullName = u['full_name'].toLowerCase();
        return username.contains(lowerQuery) || fullName.contains(lowerQuery);
      }).toList();
    });
  }

  void deleteUser(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Delete"),
        content: const Text("Are you sure you want to delete this user?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Delete"),
          ),
        ],
      ),
    );

    if (confirm ?? false) {
      await userRepo.deleteUser(id);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User deleted successfully")),
      );
      loadUsers();
    }
  }

  void editUser(Map<String, dynamic> user) async {
    // Navigate to CreateUserScreen in edit mode
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CreateUserScreen(editUser: user)),
    );

    if (result == true) {
      loadUsers();
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Users"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search bar
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search users...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: filterUsers,
            ),
            const SizedBox(height: 16),

            // User list
            _loading
                ? const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  )
                : filteredUsers.isEmpty
                ? const Expanded(child: Center(child: Text("No users found")))
                : Expanded(
                    child: ListView.builder(
                      itemCount: filteredUsers.length,
                      itemBuilder: (context, index) {
                        final u = filteredUsers[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(
                              u['username'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              "Full Name: ${u['full_name']}\nRole: ${u['role']}",
                            ),
                            isThreeLine: true,
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.blue,
                                  ),
                                  onPressed: () => editUser(u),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () => deleteUser(u['id']),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
