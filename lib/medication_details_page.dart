import 'package:flutter/material.dart';
import '../screens/edit_medication_page.dart';

class MedicationDetailsPage extends StatefulWidget {
  final String medName;
  final String period;

  const MedicationDetailsPage({
    super.key,
    required this.medName,
    required this.period,
  });

  @override
  State<MedicationDetailsPage> createState() => _MedicationDetailsPageState();
}

class _MedicationDetailsPageState extends State<MedicationDetailsPage> {
  late String medName;
  late String period;

  @override
  void initState() {
    super.initState();
    medName = widget.medName;
    period = widget.period;
  }

  @override
  Widget build(BuildContext context) {
    double cardHeight = 120;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Medical Details",
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 11,
              color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditMedicationPage(
                    medName: medName,
                    dosage: "1 pill",
                    period: period,
                    days: ["Mon", "Tue"],
                    notes: "",
                    onEdit: (newName, newDosage, newPeriod, newDays, newNotes) {
                      setState(() {
                        medName = newName;
                        period = newPeriod;
                      });
                    },
                    onDelete: () async {
                      // 🔹 هنا ممكن تضيف كود حذف من Firestore لو حابة
                      // await FirebaseFirestore.instance
                      //     .collection('medications')
                      //     .doc(medicationId)
                      //     .delete();

                      // اغلاق الصفحات بعد الحذف
                      Navigator.pop(context); // يغلق صفحة التعديل
                      Navigator.pop(context); // يغلق صفحة التفاصيل
                    },
                  ),
                ),
              );
            },
          )
        ],
        elevation: 0,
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              height: cardHeight,
              child: Card(
                margin: const EdgeInsets.symmetric(vertical: 2),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9)),
                elevation: 2,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: const Color(0xFF6A85F1),
                        child: const Icon(Icons.medication,
                            color: Colors.white, size: 30),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        medName,
                        style: const TextStyle(
                            fontSize: 10, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Take 1 pill after meal",
                        style: TextStyle(fontSize: 8, color: Colors.black54),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(
              width: double.infinity,
              height: cardHeight,
              child: Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                color: Colors.grey[200],
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Details",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.black),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Frequency: Once a day",
                        style: TextStyle(fontSize: 10, color: Colors.black),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Time: ${period == "Morning" ? "08:00 AM" : "08:00 PM"}",
                        style: const TextStyle(fontSize: 10, color: Colors.black),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "Start Date: 18-Aug-2025",
                        style: TextStyle(fontSize: 10, color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(
              width: double.infinity,
              height: cardHeight,
              child: Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                color: Colors.deepPurple[45],
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        "Schedule",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.deepPurple),
                      ),
                      SizedBox(height: 8),
                      Text("Morning: 08:00 AM",
                          style: TextStyle(fontSize: 10, color: Colors.black87)),
                      SizedBox(height: 4),
                      Text("Evening: 09:00 PM",
                          style: TextStyle(fontSize: 10, color: Colors.black87)),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A85F1),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EditMedicationPage(
                        medName: medName,
                        dosage: "1 pill",
                        period: period,
                        days: ["Mon", "Tue"],
                        notes: "",
                        onEdit: (newName, newDosage, newPeriod, newDays, newNotes) {
                          setState(() {
                            medName = newName;
                            period = newPeriod;
                          });
                        },
                        onDelete: () async {
                          Navigator.pop(context); // يغلق صفحة التعديل
                          Navigator.pop(context); // يغلق صفحة التفاصيل
                        },
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.edit, color: Colors.white),
                label: const Text("Edit Medication",
                    style: TextStyle(fontSize: 11, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
