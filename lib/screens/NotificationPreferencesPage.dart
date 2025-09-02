import 'package:flutter/material.dart';
import 'package:MediCare/screens/HomePage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const NotificationPreferencesPage(),
    );
  }
}

class NotificationPreferencesPage extends StatefulWidget {
  const NotificationPreferencesPage({Key? key}) : super(key: key);

  @override
  State<NotificationPreferencesPage> createState() =>
      _NotificationPreferencesPageState();
}

class _NotificationPreferencesPageState
    extends State<NotificationPreferencesPage> {
  bool medReminders = true;
  bool dailyHealth = true;
  bool refillAlerts = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(9),
          child: Column(
            children: [
              const SizedBox(height: 20),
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
                "Help us personalize your medication experience",
                style: TextStyle(color: Colors.white70, fontSize: 9),
              ),
              const SizedBox(height: 20),

              // Step Indicator
              Row(
                children: [
                  _buildStepIndicator(true),
                  _buildStepIndicator(true),
                  _buildStepIndicator(true),
                ],
              ),

              const SizedBox(height: 20),

              // 🟢 الكونتينر الأبيض مع الكروت + الرسالة
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Notification Preferences",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 9),

                        // Card 1
                        _buildCard(
                          child: _buildSwitchTile(
                            icon: Icons.alarm,
                            title: "Medication Reminders",
                            subtitle:
                                "Get notified when it's time to take your medication",
                            value: medReminders,
                            onChanged: (val) =>
                                setState(() => medReminders = val),
                          ),
                        ),
                        const SizedBox(height: 13),

                        // Card 2
                        _buildCard(
                          child: _buildSwitchTile(
                            icon: Icons.favorite,
                            title: "Daily Health Check",
                            subtitle:
                                "Receive daily prompts to log your health status",
                            value: dailyHealth,
                            onChanged: (val) =>
                                setState(() => dailyHealth = val),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Card 3
                        _buildCard(
                          child: _buildSwitchTile(
                            icon: Icons.local_pharmacy,
                            title: "Medication Refill Alerts",
                            subtitle:
                                "Get reminded when you're running low on medication",
                            value: refillAlerts,
                            onChanged: (val) =>
                                setState(() => refillAlerts = val),
                          ),
                        ),
                        const SizedBox(height: 15),

                        // 🟣 ✅ الرسالة جوا الكونتينر البنفسجي
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.deepPurple,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // الأيقونة داخل دائرة
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withOpacity(0.2),
                                ),
                                child: const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(height: 8),

                              // النصوص تحت الأيقونة
                              const Text(
                                "Preferences Saved",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "Your notification preferences have been saved successfully.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color.fromARGB(255, 221, 218, 218),
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Previous & Complete Setup Buttons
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
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HomePage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Complete Setup",
                        style: TextStyle(
                          fontSize: 9,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: child,
      ),
    );
  }

  Widget _buildStepIndicator(bool isActive) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        height: 1,
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.white54,
          borderRadius: BorderRadius.circular(5),
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      secondary: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon,
            color: const Color.fromARGB(255, 74, 40, 133), size: 18),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 8),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 7),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      value: value,
      onChanged: onChanged,
    );
  }
}

// // ✅ صفحة HomePage
// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Home Page")),
//       body: const Center(
//         child: Text(
//           "🎉 Welcome to Home Page!",
//           style: TextStyle(fontSize: 16),
//         ),
//       ),
//     );
//   }
// }
