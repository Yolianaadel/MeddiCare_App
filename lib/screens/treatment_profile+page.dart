import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:MediCare/screens/NotificationPreferencesPage.dart';

class TreatmentProfilePage extends StatefulWidget {
  const TreatmentProfilePage({Key? key}) : super(key: key);

  @override
  State<TreatmentProfilePage> createState() => _TreatmentProfilePageState();
}

class _TreatmentProfilePageState extends State<TreatmentProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final treatmentController = TextEditingController();
  final notesController = TextEditingController();
  final doctorNameController = TextEditingController();
  final doctorPhoneController = TextEditingController();
  bool _isLoading = false;

  Future<void> saveData() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {

      final uid = FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance.collection("treatments").add({
        "uid": uid, 
        "treatment": treatmentController.text.trim(),
        "notes": notesController.text.trim(),
        "doctorName": doctorNameController.text.trim(),
        "doctorPhone": doctorPhoneController.text.trim(),
        "createdAt": Timestamp.now(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Data saved successfully")),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("❌ Error: $e")));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Text(
                "Complete Your Profile",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Fill in your treatment and doctor info",
                style: TextStyle(color: Colors.white70, fontSize: 9),
              ),
              const SizedBox(height: 20),

              // Step Indicator
              Row(
                children: [
                  _buildStepIndicator(true),
                  _buildStepIndicator(true),
                  _buildStepIndicator(false),
                ],
              ),

              const SizedBox(height: 30),

              // ====== Form Section ======
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F3F3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ===== Medical Info =====
                      const Text(
                        "Medical Information",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: treatmentController,
                        label: "Treatment Name",
                        icon: Icons.medical_services,
                        
                      ),
                      const SizedBox(height: 10),
                      _buildTextField(
                        controller: notesController,
                        label: "Medical Conditions ",
                        icon: Icons.note,
                        maxLines: 1,
                      ),

                      const SizedBox(height: 20),

                      // ===== Doctor Info =====
                      const Text(
                        "Primary Doctor ",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildTextField(
                        controller: doctorNameController,
                        label: "Doctor Name",
                        icon: Icons.person,
                      ),
                      const SizedBox(height: 10),
                      _buildTextField(
                        controller: doctorPhoneController,
                        label: "Doctor Phone",
                        icon: Icons.phone,
                        keyboardType: TextInputType.phone,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ====== Previous & Next Buttons ======
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 5),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Previous",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 5),
                      ),
                      onPressed: _isLoading
                          ? null
                          : () async {
                              await saveData(); // الأول يحفظ الداتا
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const NotificationPreferencesPage(),
                                ),
                              );
                            },
                      child: _isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.deepPurple,
                            )
                          : const Text(
                              "Next",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.deepPurple,
                              ),
                            ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepIndicator(bool isActive) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        height: 3,
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.white54,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: (value) =>
          value == null || value.trim().isEmpty ? "Required field" : null,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color.fromARGB(255, 74, 40, 133)),
        labelText: label,
        labelStyle: const TextStyle(
          fontSize: 9,
          color: Colors.grey,
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
