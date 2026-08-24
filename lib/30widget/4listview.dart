import 'package:flutter/material.dart';

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({super.key});

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(height: 200, color: Colors.deepOrange),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              height: 200,
              color: const Color.fromARGB(255, 225, 178, 163),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(height: 200, color: Colors.deepOrange),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              height: 200,
              color: const Color.fromARGB(255, 225, 178, 163),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(height: 200, color: Colors.deepOrange),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              height: 200,
              color: const Color.fromARGB(255, 225, 178, 163),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(height: 200, color: Colors.deepOrange),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              height: 200,
              color: const Color.fromARGB(255, 225, 178, 163),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(height: 200, color: Colors.deepOrange),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              height: 200,
              color: const Color.fromARGB(255, 225, 178, 163),
            ),
          ),
        ],
      ),
    );
  }
}
