import 'package:flutter/material.dart';

class ListviewBuilderScreen extends StatefulWidget {
  const ListviewBuilderScreen({super.key});

  @override
  State<ListviewBuilderScreen> createState() => _ListviewBuilderScreenState();
}

class _ListviewBuilderScreenState extends State<ListviewBuilderScreen> {
  final List _post = ["post1", "post2", "post3", "post4"];
  final List _storypost = ["story1", "story2", "story3", "story4"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text("Listview & Builder"),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // instagram stories
          Expanded(
            child: ListView.builder(
              itemCount: _storypost.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return MyCircle(child: _storypost[index]);
              },
            ),
          ),
          // instagram posts
          Expanded(
            child: ListView.builder(
              itemCount: _post.length,
              itemBuilder: (context, index) {
                return MySquare(child: _post[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MySquare extends StatelessWidget {
  final String child;
  MySquare({required this.child});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        height: 500,
        color: const Color.fromARGB(255, 216, 179, 223),
        child: Center(child: Text(child, style: TextStyle(fontSize: 30))),
      ),
    );
  }
}

class MyCircle extends StatelessWidget {
  final String child;
  MyCircle({required this.child});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color.fromARGB(255, 234, 235, 162),
        ),
      ),
    );
  }
}
