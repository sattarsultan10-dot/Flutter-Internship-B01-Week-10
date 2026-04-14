import 'package:flutter/material.dart';

class AdaptiveLayout extends StatelessWidget {
  const AdaptiveLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Adaptive Screen")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int count;
          if (constraints.maxWidth > 1200) {
            count = 4;
          } else if (constraints.maxWidth > 800) {
            count = 3;
          } else {
            count = 2;
          }
          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: count,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: 10,
            itemBuilder: (context, index) {
              return Container(color: Colors.black, child: Text("item $index"));
            },
          );
        },
      ),
    );
  }
}
