import 'package:flutter/material.dart';

class DragDropListScreen extends StatefulWidget {
  const DragDropListScreen({super.key});

  @override
  State<DragDropListScreen> createState() => _DragDropListScreenState();
}

class _DragDropListScreenState extends State<DragDropListScreen> {
  final List myTiles = ["A", "B", "C", "D"];
  void updateMyTile(int oldIndex, int newIndex) {
    setState(() {
      if (oldIndex < newIndex) {
        newIndex--;
      }
      final tile = myTiles.removeAt(oldIndex);
      myTiles.insert(newIndex, tile);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Drag Drop List'),
        foregroundColor: Colors.white,
      ),
      body: ReorderableListView(
        children: [
          for (final tile in myTiles)
            ListTile(key: ValueKey(tile), title: Text(tile)),
        ],
        onReorder: (oldIndex, newIndex) {
          updateMyTile(oldIndex, newIndex);
        },
      ),
    );
  }
}
