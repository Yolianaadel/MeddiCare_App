import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // personal data
  String name = "";
  String age = "";
  String bloodType = "";
  String gender = "";
  String weight = "";
  String height = "";
  String emergencyContact = "";
  String email = "";

  // details medical
  String treatment = "";
  String notes = "";

  // details doctor
  String doctorName = "";
  String doctorPhone = "";

  // fetch data from database
  Future<void> _fetchUserData() async {
    try {
      User? currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser != null) {
        String uid = currentUser.uid;

        DocumentSnapshot userDoc =
            await FirebaseFirestore.instance.collection("users").doc(uid).get();

        if (userDoc.exists) {
          setState(() {
            name = userDoc.data().toString().contains("name")
                ? (userDoc["name"] ?? "").toString()
                : "";
            age = userDoc.data().toString().contains("age")
                ? (userDoc["age"] ?? "").toString()
                : "";
            bloodType = userDoc.data().toString().contains("bloodType")
                ? (userDoc["bloodType"] ?? "").toString()
                : "";
            gender = userDoc.data().toString().contains("gender")
                ? (userDoc["gender"] ?? "").toString()
                : "";
            weight = userDoc.data().toString().contains("weight")
                ? (userDoc["weight"] ?? "").toString()
                : "";
            height = userDoc.data().toString().contains("height")
                ? (userDoc["height"] ?? "").toString()
                : "";
            emergencyContact =
                userDoc.data().toString().contains("emergencyContact")
                    ? (userDoc["emergencyContact"] ?? "").toString()
                    : "";
            email = userDoc.data().toString().contains("email")
                ? (userDoc["email"] ?? "").toString()
                : "";

            if (name.isEmpty && email.isNotEmpty) {
              name = email.split('@')[0];
            }
          });
        }

        QuerySnapshot treatmentSnapshot = await FirebaseFirestore.instance
            .collection("treatments")
            .where("uid", isEqualTo: uid)
            .get();

        if (treatmentSnapshot.docs.isNotEmpty) {
          var treatmentData =
              treatmentSnapshot.docs.first.data() as Map<String, dynamic>;
          setState(() {
            treatment = (treatmentData["treatment"] ?? "").toString();
            notes = (treatmentData["notes"] ?? "").toString();
            doctorName = (treatmentData["doctorName"] ?? "").toString();
            doctorPhone = (treatmentData["doctorPhone"] ?? "").toString();
          });
        }
      }
    } catch (e) {
      print("❌ Error in _fetchUserData: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Widget _buildProfileCard(String title, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF6A85F1), size: 22),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
              Text(
                value.isNotEmpty ? value : "Not provided",
                style: const TextStyle(fontSize: 13, color: Colors.black54),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _openEditProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(
          name: name,
          age: age,
          bloodType: bloodType,
          gender: gender,
          weight: weight,
          height: height,
          emergencyContact: emergencyContact,
        ),
      ),
    ).then((_) => _fetchUserData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit,
                color: Color.fromRGBO(234, 232, 232, 1), size: 22),
            onPressed: _openEditProfile,
          )
        ],
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF6A85F1),
                Color(0xFFB7D2EE),
                Color(0xFFFFFFFF),
              ],
              stops: [0.0, 0.6, 1.0],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ),
      body: age.isEmpty && email.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundColor: Color.fromARGB(255, 186, 183, 192),
                    child: Icon(Icons.person,
                        size: 50, color: Color(0xFFE6E5E5)),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    name.isNotEmpty ? name : "No Name",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6A85F1),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ----- User Info Card -----
                  Card(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 2,
                    child: Column(
                      children: [
                        _buildProfileCard("Email", email, Icons.email),
                        _buildProfileCard("Age", age, Icons.cake),
                        _buildProfileCard(
                            "Blood Type", bloodType, Icons.bloodtype),
                        _buildProfileCard("Gender", gender, Icons.wc),
                        _buildProfileCard(
                            "Weight", weight, Icons.monitor_weight),
                        _buildProfileCard("Height", height, Icons.height),
                        _buildProfileCard("Emergency Contact",
                            emergencyContact, Icons.phone_in_talk),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ----- Treatment Info Card -----
                  Card(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 2,
                    child: Column(
                      children: [
                        _buildProfileCard(
                            "Treatment", treatment, Icons.medical_services),
                        _buildProfileCard("Notes", notes, Icons.note),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ----- Doctor Info Card -----
                  Card(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 2,
                    child: Column(
                      children: [
                        _buildProfileCard(
                            "Doctor Name", doctorName, Icons.person_outline),
                        _buildProfileCard(
                            "Doctor Phone", doctorPhone, Icons.phone),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }
}
