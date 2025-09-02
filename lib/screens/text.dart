  // return Padding(
  //           padding: MediaQuery.of(context).viewInsets,
  //           child: Center(
  //             child: Container(
  //               width: 200, // عرض صغير
  //               margin: const EdgeInsets.only(top: 100, left: 12, right: 12, bottom: 20), // مسافة من فوق
  //               padding: const EdgeInsets.all(12),
  //               decoration: BoxDecoration(
  //                 color: Colors.white,
  //                 borderRadius: BorderRadius.circular(16),
  //                 boxShadow: [
  //                   BoxShadow(
  //                     color: Colors.black26,
  //                     blurRadius: 8,
  //                     offset: const Offset(0, 3),
  //                   ),
  //                 ],
  //               ),
  //               child: SingleChildScrollView(
  //                 child: Column(
  //                   mainAxisSize: MainAxisSize.min,
  //                   children: [
  //                     // العنوان
  //                     const Text(
  //                       "Add Medication",
  //                       style: TextStyle(
  //                         fontSize: 12,
  //                         fontWeight: FontWeight.bold,
  //                         color: Color(0xFF6A85F1),
  //                       ),
  //                     ),
  //                     const SizedBox(height: 10),

  //                     // اسم الدواء
  //                     TextField(
  //                       style: const TextStyle(fontSize: 10),
  //                       decoration: const InputDecoration(
  //                         labelText: "Medical Name",
  //                         labelStyle: TextStyle(fontSize: 10),
  //                         prefixIcon: Icon(Icons.medication, size: 14),
  //                         contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
  //                         border: OutlineInputBorder(),
  //                       ),
  //                       onChanged: (val) => medName = val,
  //                     ),
  //                     const SizedBox(height: 8),

  //                     // الجرعة
  //                     TextField(
  //                       style: const TextStyle(fontSize: 10),
  //                       decoration: const InputDecoration(
  //                         labelText: "Dosage",
  //                         labelStyle: TextStyle(fontSize: 10),
  //                         prefixIcon: Icon(Icons.local_hospital, size: 14),
  //                         contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
  //                         border: OutlineInputBorder(),
  //                       ),
  //                       onChanged: (val) => dosage = val,
  //                     ),
  //                     const SizedBox(height: 8),

  //                     // وقت اليوم
  //                     DropdownButtonFormField<String>(
  //                       decoration: const InputDecoration(
  //                         labelText: "Time of Day",
  //                         labelStyle: TextStyle(fontSize: 10),
  //                         prefixIcon: Icon(Icons.access_time, size: 14),
  //                         contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
  //                         border: OutlineInputBorder(),
  //                       ),
  //                       value: selectedTime,
  //                       items: ["Morning", "Evening"]
  //                           .map((e) => DropdownMenuItem(
  //                                 value: e,
  //                                 child: Text(e, style: const TextStyle(fontSize: 10)),
  //                               ))
  //                           .toList(),
  //                       onChanged: (val) {
  //                         selectedTime = val!;
  //                       },
  //                     ),
  //                     const SizedBox(height: 8),

  //                     // أيام الأسبوع
  //                     const Align(
  //                       alignment: Alignment.centerLeft,
  //                       child: Text(
  //                         "Days:",
  //                         style: TextStyle(fontSize: 10),
  //                       ),
  //                     ),
  //                     Wrap(
  //                       spacing: 4,
  //                       children: [
  //                         "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"
  //                       ].map((day) {
  //                         return FilterChip(
  //                           label: Text(day, style: const TextStyle(fontSize: 10)),
  //                           selected: selectedDays.contains(day),
  //                           selectedColor: Colors.purple.shade200, // لما يختار Purple
  //                           onSelected: (selected) {
  //                             setState(() {
  //                               if (selected) {
  //                                 selectedDays.add(day);
  //                               } else {
  //                                 selectedDays.remove(day);
  //                               }
  //                             });
  //                           },
  //                         );
  //                       }).toList(),
  //                     ),
  //                     const SizedBox(height: 8),

  //                     // ملاحظات
  //                     TextField(
  //                       style: const TextStyle(fontSize: 10),
  //                       decoration: const InputDecoration(
  //                         labelText: "Notes",
  //                         labelStyle: TextStyle(fontSize: 8),
  //                         prefixIcon: Icon(Icons.note, size: 10),
  //                         contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
  //                         border: OutlineInputBorder(),
  //                       ),
  //                     ),
  //                     const SizedBox(height: 12),

  //                     // زر الإضافة
  //                     SizedBox(
  //                       width: double.infinity,
  //                       height: 20,
  //                       child: ElevatedButton(
  //                         style: ElevatedButton.styleFrom(
  //                           backgroundColor: const Color(0xFF6A85F1),
  //                           padding: EdgeInsets.zero,
  //                           shape: RoundedRectangleBorder(
  //                             borderRadius: BorderRadius.circular(8),
  //                           ),
  //                         ),
  //                         onPressed: () {
  //                           if (medName != null && dosage != null) {
  //                             setState(() {
  //                               medications[selectedTime]!.add({
  //                                 "name": medName,
  //                                 "details": dosage,
  //                                 "checked": false,
  //                                 "icon": Icons.medical_services,
  //                               });
  //                             });
  //                             Navigator.pop(context);
  //                           }
  //                         },
  //                         child: const Text(
  //                           "Add",
  //                           style: TextStyle(fontSize: 9, color: Colors.white),
  //                         ),
  //                       ),
  //                     )
  //                   ],
  //                 ),
  //               ),
  //             ),