import 'package:flutter/material.dart';
import 'progress_painter.dart';
import 'signature_painter.dart';
import 'bar_chart_painter.dart';
import 'clock_painter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  List<Offset> points = []; // store finger touchpoints

  late AnimationController controller; // controls animation for clocks

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    )..repeat();
    super.initState();
  } // used for moving clock hands

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Paint App')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //  Progress Circle
            CustomPaint(
              size: const Size(200, 300),
              painter: CustomProgressPainter(0.7),
            ),

            const SizedBox(height: 20),

            //  Signature Pad
            GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  points.add(details.localPosition);
                });
              },
              onPanEnd: (_) => points.add(Offset.zero),
              child: CustomPaint(
                size: const Size(double.infinity, 200),
                painter: SignaturePainter(points),
              ),
            ),

            const SizedBox(height: 20),

            //  Bar Chart
            CustomPaint(
              size: const Size(double.infinity, 200),
              painter: BarChartPainter(),
            ),

            const SizedBox(height: 20),

            //  Clock
            AnimatedBuilder(
              animation: controller,
              builder: (_, __) {
                return CustomPaint(
                  size: const Size(200, 200),
                  painter: ClockPainter(controller.value),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
