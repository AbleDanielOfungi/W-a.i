// // create_user_screen.dart
// import 'package:flutter/material.dart';
// import '../db/user_repository.dart';

// class CreateUserScreen extends StatefulWidget {
//   const CreateUserScreen({super.key});

//   @override
//   State<CreateUserScreen> createState() => _CreateUserScreenState();
// }

// class _CreateUserScreenState extends State<CreateUserScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final UserRepository userRepo = UserRepository();

//   final usernameController = TextEditingController();
//   final passwordController = TextEditingController();
//   final fullNameController = TextEditingController();
//   String role = "user"; // default role

//   bool _saving = false;
//   String _error = "";
//   bool _obscurePassword = true;

//   final roles = ["admin", "user"];

//   void createUser() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() {
//       _saving = true;
//       _error = "";
//     });

//     try {
//       await userRepo.createUser(
//         username: usernameController.text.trim(),
//         password: passwordController.text,
//         role: role,
//         fullName: fullNameController.text.trim(),
//       );

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("User created successfully"),
//           backgroundColor: Colors.green,
//         ),
//       );

//       usernameController.clear();
//       passwordController.clear();
//       fullNameController.clear();
//       setState(() => role = "user");
//     } catch (e) {
//       setState(() {
//         _error = "Failed to create user: ${e.toString()}";
//       });
//     } finally {
//       setState(() => _saving = false);
//     }
//   }

//   @override
//   void dispose() {
//     usernameController.dispose();
//     passwordController.dispose();
//     fullNameController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Create New User"),
//         backgroundColor: Colors.green[700],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Card(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           elevation: 6,
//           child: Padding(
//             padding: const EdgeInsets.all(20),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 children: [
//                   const Text(
//                     "Create New User",
//                     style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // Username
//                   TextFormField(
//                     controller: usernameController,
//                     decoration: const InputDecoration(
//                       labelText: "Username",
//                       prefixIcon: Icon(Icons.person),
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (v) =>
//                         v == null || v.isEmpty ? "Enter username" : null,
//                   ),
//                   const SizedBox(height: 15),

//                   // Password with toggle
//                   TextFormField(
//                     controller: passwordController,
//                     obscureText: _obscurePassword,
//                     decoration: InputDecoration(
//                       labelText: "Password",
//                       prefixIcon: const Icon(Icons.lock),
//                       border: const OutlineInputBorder(),
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           _obscurePassword
//                               ? Icons.visibility
//                               : Icons.visibility_off,
//                         ),
//                         onPressed: () => setState(
//                           () => _obscurePassword = !_obscurePassword,
//                         ),
//                       ),
//                     ),
//                     validator: (v) =>
//                         v == null || v.isEmpty ? "Enter password" : null,
//                   ),
//                   const SizedBox(height: 15),

//                   // Full Name
//                   TextFormField(
//                     controller: fullNameController,
//                     decoration: const InputDecoration(
//                       labelText: "Full Name",
//                       prefixIcon: Icon(Icons.badge),
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (v) =>
//                         v == null || v.isEmpty ? "Enter full name" : null,
//                   ),
//                   const SizedBox(height: 15),

//                   // Role dropdown
//                   DropdownButtonFormField<String>(
//                     value: role,
//                     items: roles
//                         .map(
//                           (r) => DropdownMenuItem(
//                             value: r,
//                             child: Text(r.toUpperCase()),
//                           ),
//                         )
//                         .toList(),
//                     onChanged: (v) => setState(() => role = v!),
//                     decoration: const InputDecoration(
//                       labelText: "Role",
//                       prefixIcon: Icon(Icons.admin_panel_settings),
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // Error message
//                   if (_error.isNotEmpty)
//                     Text(_error, style: const TextStyle(color: Colors.red)),
//                   if (_error.isNotEmpty) const SizedBox(height: 10),

//                   // Submit button
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: _saving ? null : createUser,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.green[700],
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       child: _saving
//                           ? const CircularProgressIndicator(
//                               valueColor: AlwaysStoppedAnimation<Color>(
//                                 Colors.white,
//                               ),
//                             )
//                           : const Text(
//                               "Create User",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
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

// create_user_screen.dart
import 'package:flutter/material.dart';
import '../db/user_repository.dart';

class CreateUserScreen extends StatefulWidget {
  final Map<String, dynamic>? editUser;

  const CreateUserScreen({super.key, this.editUser});

  @override
  State<CreateUserScreen> createState() => _CreateUserScreenState();
}

class _CreateUserScreenState extends State<CreateUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final UserRepository userRepo = UserRepository();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final fullNameController = TextEditingController();
  String role = "user"; // default role
  bool _showPassword = false;

  bool _saving = false;
  String _error = "";

  final roles = ["admin", "user"];

  @override
  void initState() {
    super.initState();
    if (widget.editUser != null) {
      usernameController.text = widget.editUser!['username'];
      fullNameController.text = widget.editUser!['full_name'];
      role = widget.editUser!['role'];
    }
  }

  void saveUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _saving = true;
      _error = "";
    });

    try {
      if (widget.editUser != null) {
        // Edit user
        await userRepo.updateUser(
          id: widget.editUser!['id'],
          username: usernameController.text.trim(),
          fullName: fullNameController.text.trim(),
        );
      } else {
        // Create user
        await userRepo.createUser(
          username: usernameController.text.trim(),
          password: passwordController.text,
          role: role,
          fullName: fullNameController.text.trim(),
        );
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.editUser != null
                ? "User updated successfully"
                : "User created successfully",
          ),
        ),
      );

      Navigator.pop(context, true); // return true to refresh user list
    } catch (e) {
      setState(() {
        _error = "Failed to save user: ${e.toString()}";
      });
    } finally {
      setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    fullNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditMode = widget.editUser != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? "Edit User" : "Create New User"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: usernameController,
                decoration: const InputDecoration(labelText: "Username"),
                validator: (v) =>
                    v == null || v.isEmpty ? "Enter username" : null,
              ),
              const SizedBox(height: 12),
              if (!isEditMode) // Only allow password input when creating
                TextFormField(
                  controller: passwordController,
                  obscureText: !_showPassword,
                  decoration: InputDecoration(
                    labelText: "Password",
                    suffixIcon: IconButton(
                      icon: Icon(
                        _showPassword ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () =>
                          setState(() => _showPassword = !_showPassword),
                    ),
                  ),
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter password" : null,
                ),
              if (!isEditMode) const SizedBox(height: 12),
              TextFormField(
                controller: fullNameController,
                decoration: const InputDecoration(labelText: "Full Name"),
                validator: (v) =>
                    v == null || v.isEmpty ? "Enter full name" : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: role,
                items: roles
                    .map(
                      (r) => DropdownMenuItem(
                        value: r,
                        child: Text(r.toUpperCase()),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => role = v!),
                decoration: const InputDecoration(labelText: "Role"),
              ),
              const SizedBox(height: 20),
              if (_error.isNotEmpty)
                Text(_error, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saving ? null : saveUser,
                  child: _saving
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(isEditMode ? "Update User" : "Create User"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
