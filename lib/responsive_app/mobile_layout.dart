import 'package:flutter/material.dart';

class MobileLayout extends StatelessWidget {
  const MobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mobile Screen")),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1, //number of columns
          mainAxisSpacing: 10, // space between rows
        ),
        itemCount: 10,
        itemBuilder: (context, index) {
          return Container(color: Colors.blue, child: Text("items[$index]"));
        },
      ),
    );
  }
}
