import 'package:flutter/material.dart';

class ListTileExample extends StatefulWidget {
  const ListTileExample({super.key});

  @override
  State<ListTileExample> createState() => _ListTileExampleState();
}

class _ListTileExampleState extends State<ListTileExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("ListTile Example"),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(10),
            child: Card(
              child: ListTile(
                leading: Image.asset("assets/images/images.jpg"),
                title: Text("Flutter Course 2026"),
                subtitle: Text("Learn Flutter From Stratch"),
                trailing: Icon(Icons.arrow_forward_ios_outlined),
              ),
            ),
          );
        },
      ),
    );
  }
}
