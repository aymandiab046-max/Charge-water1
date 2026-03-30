import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final Color borderColor;

  const GlassCard({super.key, required this.child, required this.borderColor});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.4),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: borderColor.withOpacity(0.5), width: 2),
            boxShadow: [BoxShadow(color: borderColor.withOpacity(0.1), blurRadius: 15, spreadRadius: 2)],
          ),
          child: child,
        ),
      ),
    );
  }
}