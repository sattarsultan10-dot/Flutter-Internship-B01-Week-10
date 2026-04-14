import 'package:flutter/material.dart';
import 'story_viewer.dart'; // ✅ import this

class StoriesSection extends StatelessWidget {
  const StoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              // ✅ ADD THIS
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StoryViewer()),
                );
              },
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.pink, Colors.orange],
                      ),
                    ),
                    child: const CircleAvatar(radius: 25),
                  ),
                  const SizedBox(height: 5),
                  Text("User $index"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
