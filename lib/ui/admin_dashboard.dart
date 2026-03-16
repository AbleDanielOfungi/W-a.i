// // admin_dashboard.dart
// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';
// import '../db/user_repository.dart';
// import '../db/animal_repository.dart';
// import 'create_user_screen.dart';
// import 'user_list_screen.dart';
// import 'register_animal_screen.dart';
// import 'animal_list_screen.dart';

// class AdminDashboard extends StatefulWidget {
//   final String adminName;

//   const AdminDashboard({super.key, required this.adminName});

//   @override
//   State<AdminDashboard> createState() => _AdminDashboardState();
// }

// class _AdminDashboardState extends State<AdminDashboard> {
//   final userRepo = UserRepository();
//   final animalRepo = AnimalRepository();

//   Map<String, int> animalCategories = {};
//   Map<String, int> userRoles = {};

//   @override
//   void initState() {
//     super.initState();
//     loadData();
//   }

//   Future<void> loadData() async {
//     final animals = await animalRepo.getAnimals();
//     final users = await userRepo.getUsers();

//     final Map<String, int> animalCounts = {};
//     final Map<String, int> roleCounts = {};

//     for (var a in animals) {
//       animalCounts[a['category']] = (animalCounts[a['category']] ?? 0) + 1;
//     }

//     for (var u in users) {
//       roleCounts[u['role']] = (roleCounts[u['role']] ?? 0) + 1;
//     }

//     setState(() {
//       animalCategories = animalCounts;
//       userRoles = roleCounts;
//     });
//   }

//   String greeting() {
//     final hour = DateTime.now().hour;
//     if (hour < 12) return "Good Morning";
//     if (hour < 18) return "Good Afternoon";
//     return "Good Evening";
//   }

//   @override
//   Widget build(BuildContext context) {
//     final actions = [
//       _DashboardAction(
//         title: "Create User",
//         icon: Icons.person_add,
//         color: Colors.blue,
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => const CreateUserScreen()),
//           );
//         },
//       ),
//       _DashboardAction(
//         title: "List Users",
//         icon: Icons.people,
//         color: Colors.teal,
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => const UserListScreen()),
//           );
//         },
//       ),
//       _DashboardAction(
//         title: "Register Animal",
//         icon: Icons.pets,
//         color: Colors.orange,
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => const RegisterAnimalScreen()),
//           );
//         },
//       ),
//       _DashboardAction(
//         title: "List Animals",
//         icon: Icons.list,
//         color: Colors.green,
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => const AnimalListScreen()),
//           );
//         },
//       ),
//     ];

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Admin Dashboard"),
//         centerTitle: true,
//         backgroundColor: Colors.green[700],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             // Greeting
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 "${greeting()}, ${widget.adminName} 👋",
//                 style: const TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),

//             // Dashboard actions grid
//             GridView.builder(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               itemCount: actions.length,
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16,
//                 mainAxisSpacing: 16,
//                 childAspectRatio: 1.2,
//               ),
//               itemBuilder: (context, index) {
//                 final action = actions[index];
//                 return Card(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   elevation: 4,
//                   child: InkWell(
//                     borderRadius: BorderRadius.circular(16),
//                     onTap: action.onTap,
//                     child: Center(
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(action.icon, size: 48, color: action.color),
//                           const SizedBox(height: 12),
//                           Text(
//                             action.title,
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             textAlign: TextAlign.center,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//             const SizedBox(height: 30),

//             // Animal categories chart
//             if (animalCategories.isNotEmpty) ...[
//               const Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   "Animals by Category",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               SizedBox(
//                 height: 200,
//                 child: BarChart(
//                   BarChartData(
//                     alignment: BarChartAlignment.spaceAround,
//                     titlesData: FlTitlesData(
//                       bottomTitles: AxisTitles(
//                         sideTitles: SideTitles(
//                           showTitles: true,
//                           getTitlesWidget: (value, _) {
//                             final categories = animalCategories.keys.toList();
//                             if (value.toInt() < categories.length) {
//                               return Text(categories[value.toInt()]);
//                             }
//                             return const Text('');
//                           },
//                         ),
//                       ),
//                       leftTitles: AxisTitles(
//                         sideTitles: SideTitles(showTitles: true),
//                       ),
//                     ),
//                     barGroups: List.generate(animalCategories.length, (index) {
//                       final count = animalCategories.values.toList()[index];
//                       return BarChartGroupData(
//                         x: index,
//                         barRods: [
//                           BarChartRodData(
//                             toY: count.toDouble(),
//                             color: Colors.green,
//                           ),
//                         ],
//                       );
//                     }),
//                   ),
//                 ),
//               ),
//             ],

//             const SizedBox(height: 30),

//             // Users pie chart
//             if (userRoles.isNotEmpty) ...[
//               const Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   "Users by Role",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               SizedBox(
//                 height: 200,
//                 child: PieChart(
//                   PieChartData(
//                     sections: userRoles.entries.map((entry) {
//                       final total = userRoles.values.reduce((a, b) => a + b);
//                       final percent = (entry.value / total * 100);
//                       return PieChartSectionData(
//                         value: entry.value.toDouble(),
//                         title: "${entry.key} (${percent.toStringAsFixed(1)}%)",
//                         color: entry.key == 'admin' ? Colors.blue : Colors.teal,
//                         radius: 60,
//                         titleStyle: const TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       );
//                     }).toList(),
//                   ),
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _DashboardAction {
//   final String title;
//   final IconData icon;
//   final Color color;
//   final VoidCallback onTap;

//   _DashboardAction({
//     required this.title,
//     required this.icon,
//     required this.color,
//     required this.onTap,
//   });
// }

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../db/user_repository.dart';
import '../db/animal_repository.dart';
import 'create_user_screen.dart';
import 'user_list_screen.dart';
import 'register_animal_screen.dart';
import 'animal_list_screen.dart';

class AdminDashboard extends StatefulWidget {
  final String adminName;
  const AdminDashboard({super.key, required this.adminName});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final userRepo = UserRepository();
  final animalRepo = AnimalRepository();

  Map<String, int> animalCategories = {};
  Map<String, int> userRoles = {};

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final animals = await animalRepo.getAnimals();
    final users = await userRepo.getUsers();

    final Map<String, int> animalCounts = {};
    final Map<String, int> roleCounts = {};

    for (var a in animals) {
      animalCounts[a['category']] = (animalCounts[a['category']] ?? 0) + 1;
    }

    for (var u in users) {
      roleCounts[u['role']] = (roleCounts[u['role']] ?? 0) + 1;
    }

    setState(() {
      animalCategories = animalCounts;
      userRoles = roleCounts;
    });
  }

  String greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return "Good Morning";
    if (hour < 18) return "Good Afternoon";
    return "Good Evening";
  }

  @override
  Widget build(BuildContext context) {
    final actions = [
      _DashboardAction(
        title: "Create User",
        icon: Icons.person_add,
        color: Colors.green.shade700,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateUserScreen()),
          ).then((_) => loadData());
        },
      ),
      _DashboardAction(
        title: "List Users",
        icon: Icons.people,
        color: Colors.teal.shade700,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const UserListScreen()),
          ).then((_) => loadData());
        },
      ),
      _DashboardAction(
        title: "Register Animal",
        icon: Icons.pets,
        color: Colors.orange.shade700,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const RegisterAnimalScreen()),
          ).then((_) => loadData());
        },
      ),
      _DashboardAction(
        title: "List Animals",
        icon: Icons.list,
        color: Colors.blue.shade700,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AnimalListScreen()),
          ).then((_) => loadData());
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        centerTitle: true,
        backgroundColor: Colors.green.shade800,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            Text(
              "${greeting()}, ${widget.adminName} 👋",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Dashboard actions grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: actions.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, index) {
                final action = actions[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 6,
                  shadowColor: action.color.withOpacity(0.4),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: action.onTap,
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(action.icon, size: 50, color: action.color),
                          const SizedBox(height: 12),
                          Text(
                            action.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 32),

            // Animal Categories Bar Chart
            if (animalCategories.isNotEmpty) ...[
              const Text(
                "Animals by Category",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 220,
                child: BarChart(
                  BarChartData(
                    maxY: (animalCategories.values.isEmpty)
                        ? 0
                        : animalCategories.values
                                  .reduce((a, b) => a > b ? a : b)
                                  .toDouble() +
                              2,
                    alignment: BarChartAlignment.spaceAround,
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, _) {
                            final categories = animalCategories.keys.toList();
                            if (value.toInt() < categories.length) {
                              return Text(
                                categories[value.toInt()],
                                style: const TextStyle(fontSize: 12),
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
                    barGroups: List.generate(animalCategories.length, (index) {
                      final count = animalCategories.values.toList()[index];
                      return BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            toY: count.toDouble(),
                            color: Colors.green.shade600,
                            width: 20,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 32),

            // Users Pie Chart
            if (userRoles.isNotEmpty) ...[
              const Text(
                "Users by Role",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 120,
                child: PieChart(
                  PieChartData(
                    sections: userRoles.entries.map((entry) {
                      final total = userRoles.values.reduce((a, b) => a + b);
                      final percent = (entry.value / total * 100);
                      return PieChartSectionData(
                        value: entry.value.toDouble(),
                        title: "${entry.key} (${percent.toStringAsFixed(1)}%)",
                        color: entry.key == 'admin'
                            ? Colors.blue.shade400
                            : Colors.teal.shade400,
                        radius: 60,
                        titleStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      );
                    }).toList(),
                    sectionsSpace: 4,
                    centerSpaceRadius: 0,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DashboardAction {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  _DashboardAction({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
