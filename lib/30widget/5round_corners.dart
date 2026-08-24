import 'package:flutter/material.dart';

class RoundCornersScreen extends StatefulWidget {
  const RoundCornersScreen({super.key});

  @override
  State<RoundCornersScreen> createState() => _RoundCornersScreenState();
}

class _RoundCornersScreenState extends State<RoundCornersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Container(height: 200, width: 200, color: Colors.purple),
            ),
          ),
          SizedBox(height: 100),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(500),
              child: Container(
                height: 200,
                width: 200,
                color: const Color.fromARGB(255, 220, 119, 237),
              ),
            ),
          ),
          SizedBox(height: 100),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(500),
              child: Container(
                height: 200,
                width: 200,
                // color: const Color.fromARGB(255, 220, 119, 237),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.deepOrange,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
