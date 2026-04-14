import 'package:flutter/material.dart';

class BarChartPainter extends CustomPainter {
  final List<double> data = [50, 80, 30, 70, 90];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.blue;

    double barWidth = size.width / (data.length * 2); // width of the bar

    for (int i = 0; i < data.length; i++) {
      double left = i * barWidth * 2; // horizontal position of the bar
      double top = size.height - data[i]; // vertical position of the bar

      canvas.drawRect(Rect.fromLTWH(left, top, barWidth, data[i]), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
