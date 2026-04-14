import 'package:flutter/material.dart';
import 'dart:math';

class CustomProgressPainter extends CustomPainter {
  final double progress;

  CustomProgressPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);

    final bgPaint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke;

    final progressPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke;

    // Background circle
    canvas.drawCircle(center, size.width / 2, bgPaint);

    // Progress arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: size.width / 2),
      -pi / 2,
      2 * pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
