import 'package:coolapp/flutterlesson/1widget.dart';
import 'package:coolapp/flutterlesson/2RowColumn.dart';
import 'package:flutter/material.dart';

class PageViewScreen extends StatefulWidget {
  const PageViewScreen({super.key});

  @override
  State<PageViewScreen> createState() => _PageViewScreenState();
}

class _PageViewScreenState extends State<PageViewScreen> {
  final controller = PageController(initialPage: 1);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('PageView')),
      body: PageView(
        controller: controller,
        // pull from top
        scrollDirection: Axis.vertical,
        // but if we want to scroll left right remove it
        children: [MyWidget(), RownANDColumn()],
      ),
    );
  }
}
