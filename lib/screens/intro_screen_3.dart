import 'package:flutter/material.dart';
import 'package:MediCare/screens/LoginScreen.dart';

class IntroScreen3 extends StatelessWidget {
  const IntroScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24), // أقل padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),

              Container(
                width: 80,  // أصغر من 120
                height: 80,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 248, 224, 248),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.health_and_safety,
                  size: 40, // أصغر من 60
                  color: Color.fromARGB(255, 247, 62, 207),
                ),
              ),

              const SizedBox(height: 20), // مسافة أقل

              const Text(
                'Monitor Your Health',
                style: TextStyle(
                  fontSize: 29,  // أقل من 23 وأقل من 12 حسب طلبك، 16 مناسب للعنوان
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8), // مسافة أقل

              const Text(
                'keep track of your medication history and health prograss',
                style: TextStyle(fontSize: 18, color: Colors.grey), // 12 للقراءة مريحة
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(false),
                  _buildDot(false),
                  _buildDot(true),
                ],
              ),

              const SizedBox(height: 20), // مسافة أقل

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // العودة للصفحة السابقة
                    },
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: Color.fromRGBO(177, 177, 182, 1), fontSize: 12),
                    ),
                  ),
ElevatedButton(
  onPressed: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color.fromARGB(255, 103, 89, 228),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
  ),
  child: const Text(
    'Get Started',
    style: TextStyle(color: Colors.white, fontSize: 12),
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

  Widget _buildDot(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3), // أقل من 4
      width: isActive ? 10 : 6,  // أصغر من 12 و 8
      height: isActive ? 10 : 6,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF6A62B7) : Colors.grey[300],
        shape: BoxShape.circle,
      ),
    );
  }
}
