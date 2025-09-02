import 'package:flutter/material.dart';
import 'package:MediCare/screens/intro_screen_3.dart';

class IntroScreen2 extends StatelessWidget {
  const IntroScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24), // بادينج أصغر
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),

              Container(
                width: 80,  // أصغر من 120
                height: 80,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 235, 213, 249),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.alarm,
                  size: 40, // أصغر من 60
                  color: Color.fromARGB(255, 79, 47, 108),
                ),
              ),

              const SizedBox(height: 20), // مسافة أصغر

              const Text(
                'Set Custom Schedules',
                style: TextStyle(
                  fontSize: 29,  // أقل من 23 و <= 12 بناء على طلبك، 16 مناسب
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8), // مسافة أقل

              const Text(
                'Create personalized medication schedules that fit your life style.',
                style: TextStyle(fontSize: 18, color: Colors.grey), // 12 أو أقل، خلتها 12 عشان تكون مقروءة
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(false),
                  _buildDot(true),
                  _buildDot(false),
                ],
              ),

              const SizedBox(height: 20), // مسافة أقل

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // العودة
                    },
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: Color.fromRGBO(169, 169, 172, 1), fontSize: 11),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const IntroScreen3(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 103, 89, 228),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6), // صغرت البادينج أكثر
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16), // قللت نصف القطر
                      ),
                      minimumSize: const Size(80, 32), // عرض وارتفاع أصغر
                    ),
                    child: const Text(
                      'Next',
                      style: TextStyle(color: Colors.white, fontSize: 12), // خط أصغر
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
      width: isActive ? 10 : 6, // أصغر من 12 و 8
      height: isActive ? 10 : 6,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF6A62B7) : Colors.grey[300],
        shape: BoxShape.circle,
      ),
    );
  }
}
