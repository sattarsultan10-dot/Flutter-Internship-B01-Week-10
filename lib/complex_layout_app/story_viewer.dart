import 'package:flutter/material.dart';

class StoryViewer extends StatelessWidget {
  const StoryViewer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: SafeArea(
        child: PageView.builder(
          itemCount: 3,
          itemBuilder: (context, index) {
            return Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.black,
                ),

                Positioned(
                  top: 10,
                  left: 10,
                  right: 10,
                  child: LinearProgressIndicator(
                    value: (index + 1) / 3,
                    backgroundColor: Colors.grey,
                    color: Colors.white,
                  ),
                ),

                Center(
                  child: Text(
                    "Story $index",
                    style: const TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),

                Positioned(
                  top: 10,
                  right: 10,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
