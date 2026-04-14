import 'package:flutter/material.dart';

class PostCard extends StatefulWidget {
  final int index;
  const PostCard({super.key, required this.index});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool showComments = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 HEADER (Stack + Positioned)
          SizedBox(
            height: 60,
            child: Stack(
              children: [
                Container(color: Colors.grey[200], width: double.infinity),
                const Positioned(
                  left: 10,
                  top: 10,
                  child: CircleAvatar(radius: 20),
                ),
                Positioned(
                  left: 60,
                  top: 20,
                  child: Text(
                    "User ${widget.index}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          // 🔹 IMAGE (AspectRatio)
          AspectRatio(
            aspectRatio: 1,
            child: Container(color: Colors.grey[300], width: double.infinity),
          ),

          // 🔹 ACTION BUTTONS
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.favorite_border),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.comment),
                onPressed: () {
                  setState(() {
                    showComments = !showComments;
                  });
                },
              ),
            ],
          ),

          // 🔹 COMMENTS SECTION
          if (showComments)
            SizedBox(
              height: 100,
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.person),
                    title: Text("Comment $index"),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
