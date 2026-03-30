import 'dart:ui';
import 'package:flutter/material.dart';
import 'gradient_border.dart';

class TopSection extends StatelessWidget {
  final String userName;
  final double balance;
  final AnimationController controller;

  const TopSection({
    super.key,
    required this.userName,
    required this.balance,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return CustomPaint(
          painter: GradientBorderPainter(
            gradientColors: [
              const Color(0xFF007EF1),
              const Color(0xFF6AF6FF),
              Colors.white,
              const Color(0xFF007EF1),
            ],
            rotationPercent: controller.value,
            strokeWidth: 4.0,
            borderRadius: 30.0,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                       
                        const SizedBox(width: 12),
                        Text(
                          "مرحباً، $userName",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2D3436),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      "الرصيد الحالي للكارت",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      textDirection: TextDirection.ltr,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          balance.toStringAsFixed(2),
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF007EF1),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 10, left: 8),
                          child: Text("EGP"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}