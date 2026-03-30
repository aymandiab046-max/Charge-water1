import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_ayman/login_page/Register_page.dart';
import 'package:flutter_ayman/login_page/login_page.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key,
  
  });

  @override
  State<StartPage> createState() => _StartPageState();
    
}

class _StartPageState extends State<StartPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ويدجت موحدة للأزرار لضمان نفس الحجم واللون والشكل
  Widget _buildUnifiedButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 260, // عرض موحد للأزرار
      height: 55, // طول موحد للأزرار
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white.withOpacity(0.9),
          foregroundColor: const Color(0xFF1A237E),
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. الخلفية المطلوبة (Vibrant Gradients)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1A237E),
                  Color(0xFF00BCD4),
                  Color(0xFF4A148C),
                ],
              ),
            ),
          ),

          // 2. الدوائر الديكورية في الخلفية
          Positioned(
            top: -50,
            right: -50,
            child: CircleAvatar(radius: 100, backgroundColor: Colors.white10),
          ),
          Positioned(
            bottom: 100,
            left: -30,
            child: CircleAvatar(radius: 80, backgroundColor: Colors.white10),
          ),

          // 3. المحتوى الرئيسي بتأثير الـ Glassmorphism
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    padding: const EdgeInsets.all(40),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // أيقونة المياه مع أنيميشن النبض
                        ScaleTransition(
                          scale: _pulseAnimation,
                          child: const Icon(
                            Icons.water_drop_rounded,
                            size: 100,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 25),

                        const Text(
                          "مرحباً بك!",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 40),

                        // زر إنشاء حساب جديد
                        _buildUnifiedButton(
                          text: "إنشاء حساب جديد",
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RegisterPage(),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 20),

                        // زر استعادة الحساب (مطابق تماماً للأول)
                        _buildUnifiedButton(
                          text: "استعادة الحساب",
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
