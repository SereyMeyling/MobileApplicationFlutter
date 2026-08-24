import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BasicListsScreen extends StatefulWidget {
  const BasicListsScreen({super.key});

  @override
  State<BasicListsScreen> createState() => _BasicListsScreenState();
}

class _BasicListsScreenState extends State<BasicListsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Basic List"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: <Widget>[
          ListTile(leading: Icon(Icons.map), title: Text("Map")),
          ListTile(
            leading: Icon(Icons.photo_album),
            title: Text("Photo album"),
          ),
          ListTile(leading: Icon(Icons.phone), title: Text("Phone")),
          ListTile(leading: Icon(Icons.contacts), title: Text("Contact")),
          ListTile(leading: Icon(Icons.settings), title: Text("Settings")),
        ],
      ),
    );
  }
}
