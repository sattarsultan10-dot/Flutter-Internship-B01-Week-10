import 'package:advance_layout_and_responsive_design/complex_layout_app/post_card.dart';
import 'package:flutter/material.dart';

class FeedList extends StatelessWidget {
  const FeedList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, index) {
        return PostCard(index: index);
      },
    );
  }
}
