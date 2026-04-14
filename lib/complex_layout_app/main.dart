import 'package:advance_layout_and_responsive_design/complex_layout_app/stories_section.dart';
import 'package:advance_layout_and_responsive_design/complex_layout_app/story_viewer.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Instagram Feed")),
      body: Column(children: [StoriesSection(), StoryViewer()]),
    );
  }
}
