import 'package:flutter/material.dart';

class GridViewExample extends StatelessWidget {
  const GridViewExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("GridView "),
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: (2),
        ),
        itemCount: 10,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            color: Colors.blueAccent,
            child: Center(child: Text("GridView")),
          );
        },
      ),
    );
  }
}
