import 'package:flutter/material.dart';
import 'dart:math';

class ClockPainter extends CustomPainter {
  final double value;

  ClockPainter(this.value);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);

    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 4;

    // Clock circle
    canvas.drawCircle(
      center,
      size.width / 2,
      paint..style = PaintingStyle.stroke,
    );

    // Hands
    double angle = 2 * pi * value;

    final hand = Offset(
      center.dx + 60 * cos(angle),
      center.dy + 60 * sin(angle),
    );

    canvas.drawLine(center, hand, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
