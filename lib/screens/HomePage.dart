import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import '../screens/add_medication_page.dart';
import '../screens/profile_screen.dart';
import '../medication_details_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()));
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final Map<String, List<Map<String, dynamic>>> medications = {
    "Morning": [
      {
        "name": "Aspirin",
        "checked": true,
        "icon": Icons.medical_services,
        "details": "100mg",
        "frequency": "Once daily",
        "status": "taken", // taken, pending
      },
      {
        "name": "Vitamin D",
        "checked": false,
        "icon": Icons.local_hospital,
        "details": "1000 IU",
        "frequency": "Once daily",
        "status": "pending",
      },
    ],
    "Evening": [
      {
        "name": "Melatonin",
        "checked": false,
        "icon": Icons.nightlight,
        "details": "3mg",
        "frequency": "Before bedtime",
        "status": "pending",
      },
    ],
    "As Needed": [
      {
        "name": "Ibuprofen",
        "checked": false,
        "icon": Icons.healing,
        "details": "400mg",
        "frequency": "As needed",
        "status": "pending",
      },
    ],
  };

  void _onItemTapped(int index) {
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfileScreen()),
      );
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  Color _getPeriodIconColor(String period) {
    switch (period) {
      case "Morning":
        return const Color(0xFF6A85F1);
      case "Evening":
        return const Color(0xFF6A85F1);
      case "As Needed":
        return const Color(0xFF6A85F1);
      default:
        return const Color(0xFF6A85F1);
    }
  }

  IconData _getPeriodIcon(String period) {
    switch (period) {
      case "Morning":
        return Icons.wb_sunny;
      case "Evening":
        return Icons.nights_stay;
      case "As Needed":
        return Icons.medical_services;
      default:
        return Icons.medical_services;
    }
  }

  Widget _buildStatusIndicator(Map<String, dynamic> med) {
    if (med["status"] == "taken") {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFE8F5E8),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF4CAF50), width: 1),
        ),
        child: const Text(
          "Taken Today",
          style: TextStyle(
            color: Color(0xFF2E7D32),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    } else {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF3E0),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFFF9800), width: 1),
        ),
        child: const Text(
          "Pending",
          style: TextStyle(
            color: Color(0xFFE65100),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Medications by period (removed greeting from here)
          ...medications.entries.map((entry) {
            String period = entry.key;
            List<Map<String, dynamic>> meds = entry.value;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Period header
                Row(
                  children: [
                    Icon(
                      _getPeriodIcon(period),
                      color: _getPeriodIconColor(period),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      period,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6A85F1),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      "${meds.length} medication${meds.length != 1 ? 's' : ''}",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Medications list
                ...meds.map((med) {
                  bool isChecked = med["checked"] ?? false;
                  bool isTaken = med["status"] == "taken";

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: isTaken
                          ? Border.all(color: const Color(0xFF4CAF50), width: 2)
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => MedicationDetailsPage(
                                medName: med["name"] ?? "",
                                period: period,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Status indicator
                              _buildStatusIndicator(med),
                              const SizedBox(height: 12),

                              // Medication info
                              Row(
                                children: [
                                  // Icon
                                  Container(
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE8F0FE),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    padding: const EdgeInsets.all(12),
                                    child: Icon(
                                      med["icon"] ?? Icons.medical_services,
                                      color: const Color(0xFF6A85F1),
                                      size: 24,
                                    ),
                                  ),
                                  const SizedBox(width: 16),

                                  // Medication details
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          med["name"] ?? "",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                            decoration: isChecked
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            color: isChecked
                                                ? Colors.grey
                                                : Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          med["details"] ?? "",
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: isChecked
                                                ? Colors.grey
                                                : const Color(0xFF6A85F1),
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          med["frequency"] ?? "",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: isChecked
                                                ? Colors.grey
                                                : Colors.grey[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Checkbox
                                  Transform.scale(
                                    scale: 1.2,
                                    child: Checkbox(
                                      value: isChecked,
                                      activeColor: const Color(0xFF4CAF50),
                                      checkColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      onChanged: (val) {
                                        setState(() {
                                          med["checked"] = val!;
                                          med["status"] =
                                              val ? "taken" : "pending";
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
                const SizedBox(height: 24),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          "Hello, User!",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: false, // محاذاة النص لليسار
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false, // إزالة السهم
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF6A85F1),
                Color(0xFFB7D2EE),
              ],
              stops: [0.0, 1.0],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        toolbarHeight: 80,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF6A85F1),
              Color(0xFFB7D2EE),
              Color(0xFFF8F9FF),
            ],
            stops: [0.0, 0.3, 1.0],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: _buildHomeContent(),
        ),
      ),

      // Floating Action Button
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6A85F1), Color(0xFF8FA4F3)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6A85F1).withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(Icons.add, color: Colors.white, size: 28),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddMedicationPage(
                  onAdd: (String medName, String dosage, String period,
                      List<String> days) {
                    setState(() {
                      medications[period]?.add({
                        "name": medName,
                        "checked": false,
                        "icon": Icons.medication,
                        "details": dosage,
                        "frequency": "Once daily",
                        "status": "pending",
                      });
                    });
                  },
                ),
              ),
            );
          },
        ),
      ),

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 24),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, size: 24),
              label: "Profile",
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: const Color(0xFF6A85F1),
          unselectedItemColor: Colors.grey[400],
          selectedLabelStyle:
              const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          unselectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
          type: BottomNavigationBarType.fixed,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}