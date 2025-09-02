import 'package:flutter/material.dart';
import 'package:MediCare/screens/intro_screen_2.dart';

class IntroScreen1 extends StatelessWidget {
  const IntroScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),

              // أيقونة دائرية بحجم أصغر مع ديزاين محسّن
              Container(
                width: 80,  // صغرت الحجم
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8E7F5),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.medication_liquid,
                  size: 40,  // قللت حجم الأيقونة
                  color: Color.fromARGB(255, 78, 63, 210),
                ),
              ),

              const SizedBox(height: 16),  // قللت المسافة

              const Text(
                'Track Your Medications',
                style: TextStyle(
                  fontSize: 29, // قللت الخط شوية عن السابق
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 6),

              const Text(
                'Never miss a dose with our smart reminder system',
                style: TextStyle(fontSize: 18, color: Colors.grey),
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              // نقاط التقدم
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(true),
                  _buildDot(false),
                  _buildDot(false),
                ],
              ),

              const SizedBox(height: 16),

              // أزرار التحكم (تخطي و التالي) بحجم أصغر
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      // يمكن تنفيذ تخطي هنا
                    },
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: Color.fromRGBO(149, 149, 151, 1), fontSize: 11),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const IntroScreen2(),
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
      margin: const EdgeInsets.symmetric(horizontal: 3),
      width: isActive ? 10 : 6,
      height: isActive ? 10 : 6,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF6A62B7) : Colors.grey[300],
        shape: BoxShape.circle,
      ),
    );
  }
}
