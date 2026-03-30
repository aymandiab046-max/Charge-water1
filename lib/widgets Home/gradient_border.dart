import 'package:flutter/material.dart';
import 'dart:math' as math;

class GradientBorderPainter extends CustomPainter {
  final List<Color> gradientColors;
  final double rotationPercent;
  final double strokeWidth;
  final double borderRadius;

  GradientBorderPainter({
    required this.gradientColors,
    required this.rotationPercent,
    required this.strokeWidth,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final RRect rrect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(borderRadius),
    );

    final Paint paint = Paint()
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..shader = SweepGradient(
        colors: gradientColors,
        stops: _generateStops(gradientColors.length),
        transform: GradientRotation(rotationPercent * 2 * math.pi),
      ).createShader(rect);

    canvas.drawRRect(rrect, paint);
  }

  List<double> _generateStops(int count) {
    return List.generate(count, (index) => index / (count - 1));
  }

  @override
  bool shouldRepaint(covariant GradientBorderPainter oldDelegate) {
    return oldDelegate.rotationPercent != rotationPercent;
  }
}