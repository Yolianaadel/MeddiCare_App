import 'package:MediCare/screens/HomePage.dart';
import 'package:flutter/material.dart';

class EditMedicationPage extends StatefulWidget {
  final String medName;
  final String dosage;
  final String period;
  final List<String> days;
  final String notes;
  final Function(String, String, String, List<String>, String) onEdit;
  final Future<void> Function() onDelete; // 🔹 Callback للحذف

  const EditMedicationPage({
    super.key,
    required this.medName,
    required this.dosage,
    required this.period,
    required this.days,
    required this.notes,
    required this.onEdit,
    required this.onDelete, // لازم يتبعت من بره
  });

  @override
  State<EditMedicationPage> createState() => _EditMedicationPageState();
}

class _EditMedicationPageState extends State<EditMedicationPage> {
  late TextEditingController medNameController;
  late TextEditingController dosageController;
  late TextEditingController notesController;

  late String selectedTime;
  late List<String> selectedDays;

  @override
  void initState() {
    super.initState();
    medNameController = TextEditingController(text: widget.medName);
    dosageController = TextEditingController(text: widget.dosage);
    notesController = TextEditingController(text: widget.notes);
    selectedTime = widget.period;
    selectedDays = List.from(widget.days);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6A85F1),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Edit Medication",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // اسم الدواء
                TextField(
                  controller: medNameController,
                  style: const TextStyle(fontSize: 12),
                  decoration: const InputDecoration(
                    labelText: "Medical Name",
                    labelStyle: TextStyle(fontSize: 10),
                    prefixIcon: Icon(Icons.medication, size: 16),
                    border: OutlineInputBorder(),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  ),
                ),
                const SizedBox(height: 12),

                // الجرعة
                TextField(
                  controller: dosageController,
                  style: const TextStyle(fontSize: 12),
                  decoration: const InputDecoration(
                    labelText: "Dosage",
                    labelStyle: TextStyle(fontSize: 10),
                    prefixIcon: Icon(Icons.local_hospital, size: 16),
                    border: OutlineInputBorder(),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  ),
                ),
                const SizedBox(height: 12),

                // وقت اليوم
                DropdownButtonFormField<String>(
                  value: selectedTime,
                  decoration: const InputDecoration(
                    labelText: "Time of Day",
                    labelStyle: TextStyle(fontSize: 10),
                    prefixIcon: Icon(Icons.access_time, size: 16),
                    border: OutlineInputBorder(),
                  ),
                  items: ["Morning", "Evening"]
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child:
                                Text(e, style: const TextStyle(fontSize: 10)),
                          ))
                      .toList(),
                  onChanged: (val) => setState(() => selectedTime = val!),
                ),
                const SizedBox(height: 12),

                // أيام الأسبوع
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Days:", style: TextStyle(fontSize: 10)),
                ),
                Wrap(
                  spacing: 4,
                  children: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
                      .map((day) {
                    return FilterChip(
                      label: Text(day, style: const TextStyle(fontSize: 10)),
                      selected: selectedDays.contains(day),
                      selectedColor: const Color(0xFF6A85F1),
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            selectedDays.add(day);
                          } else {
                            selectedDays.remove(day);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),

                // ملاحظات
                TextField(
                  controller: notesController,
                  style: const TextStyle(fontSize: 12),
                  decoration: const InputDecoration(
                    labelText: "Notes",
                    labelStyle: TextStyle(fontSize: 10),
                    prefixIcon: Icon(Icons.note, size: 14),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                // زر الحفظ
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6A85F1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      if (medNameController.text.isNotEmpty &&
                          dosageController.text.isNotEmpty) {
                        widget.onEdit(
                          medNameController.text,
                          dosageController.text,
                          selectedTime,
                          selectedDays,
                          notesController.text,
                        );
                        Navigator.pop(context);
                      }
                    },
                    child: const Text("Save Changes",
                        style: TextStyle(fontSize: 12)),
                  ),
                ),
                const SizedBox(height: 12),

                // 🔴 زر الحذف
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      // تأكيد قبل الحذف
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Delete Medication"),
                          content: const Text(
                              "Are you sure you want to delete this medication?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () async {
                                // 🔹 حذف من Firebase باستخدام onDelete callback
                                await widget.onDelete();

                                // 🔹 ارجع لصفحة معينة بعد الحذف
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => HomePage()),
                                );
                              },
                              child: const Text("Delete",
                                  style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Text("Delete", style: TextStyle(fontSize: 12)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
