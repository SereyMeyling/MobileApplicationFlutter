import 'package:flutter/material.dart';

class ExpandedScreen extends StatefulWidget {
  const ExpandedScreen({super.key});

  @override
  State<ExpandedScreen> createState() => _ExpandedScreenState();
}

class _ExpandedScreenState extends State<ExpandedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              height: 200,
              color: const Color.fromARGB(255, 216, 198, 246),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(color: const Color.fromARGB(255, 211, 169, 219)),
          ),
          Expanded(
            flex: 3,
            child: Container(color: const Color.fromARGB(255, 92, 43, 102)),
          ),
        ],
      ),
    );
  }
}
