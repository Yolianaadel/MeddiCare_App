import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EditProfileScreen extends StatefulWidget {
  final String name;
  final String age;
  final String bloodType;
  final String gender;
  final String weight;
  final String height;
  final String emergencyContact;

  const EditProfileScreen({
    super.key,
    required this.name,
    required this.age,
    required this.bloodType,
    required this.gender,
    required this.weight,
    required this.height,
    required this.emergencyContact,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _ageController;
  late TextEditingController _bloodTypeController;
  late TextEditingController _genderController;
  late TextEditingController _weightController;
  late TextEditingController _heightController;
  late TextEditingController _emergencyContactController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.name);
    _ageController = TextEditingController(text: widget.age);
    _bloodTypeController = TextEditingController(text: widget.bloodType);
    _genderController = TextEditingController(text: widget.gender);
    _weightController = TextEditingController(text: widget.weight);
    _heightController = TextEditingController(text: widget.height);
    _emergencyContactController = TextEditingController(text: widget.emergencyContact);
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        String uid = currentUser.uid;

        await FirebaseFirestore.instance.collection("users").doc(uid).set({
          "name": _nameController.text.trim(),
          "age": _ageController.text.trim(),
          "bloodType": _bloodTypeController.text.trim(),
          "gender": _genderController.text.trim(),
          "weight": _weightController.text.trim(),
          "height": _heightController.text.trim(),
          "emergencyContact": _emergencyContactController.text.trim(),
          "email": currentUser.email,
        }, SetOptions(merge: true));

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Profile updated successfully")),
        );

        Navigator.pop(context); // ارجع لصفحة البروفايل
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please enter $label";
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: const Color(0xFF6A85F1),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField("Name", _nameController),
              _buildTextField("Age", _ageController),
              _buildTextField("Blood Type", _bloodTypeController),
              _buildTextField("Gender", _genderController),
              _buildTextField("Weight", _weightController),
              _buildTextField("Height", _heightController),
              _buildTextField("Emergency Contact", _emergencyContactController),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A85F1),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Save Changes",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
