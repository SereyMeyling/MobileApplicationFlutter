import 'package:flutter/material.dart';

class PageViewviewScreen extends StatefulWidget {
  const PageViewviewScreen({super.key});

  @override
  State<PageViewviewScreen> createState() => _PageViewviewScreenState();
}

class _PageViewviewScreenState extends State<PageViewviewScreen> {
  final _controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _controller,
        scrollDirection: Axis.vertical,
        children: [Mypost1(), Mypost2(), Mypost3()],
      ),
    );
  }
}

class Mypost1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(backgroundColor: Colors.deepPurple);
  }
}

class Mypost2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(backgroundColor: Colors.deepOrangeAccent);
  }
}

class Mypost3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(backgroundColor: Colors.blue);
  }
}
