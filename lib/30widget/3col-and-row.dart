import 'package:flutter/material.dart';

class RowAndColumn extends StatefulWidget {
  const RowAndColumn({super.key});

  @override
  State<RowAndColumn> createState() => _RowAndColumnState();
}

class _RowAndColumnState extends State<RowAndColumn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(height: 100, width: 100, color: Colors.deepPurple),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 179, 149, 232),
              ),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 204, 180, 247),
              ),
            ],
          ),
          SizedBox(width: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(height: 100, width: 100, color: Colors.deepPurple),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 179, 149, 232),
              ),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 204, 180, 247),
              ),
            ],
          ),
          SizedBox(width: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(height: 100, width: 100, color: Colors.deepPurple),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 179, 149, 232),
              ),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 204, 180, 247),
              ),
            ],
          ),
          SizedBox(width: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(height: 100, width: 100, color: Colors.deepPurple),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 179, 149, 232),
              ),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 204, 180, 247),
              ),
            ],
          ),
          SizedBox(width: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(height: 100, width: 100, color: Colors.deepPurple),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 179, 149, 232),
              ),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 204, 180, 247),
              ),
            ],
          ),
          SizedBox(width: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(height: 100, width: 100, color: Colors.deepPurple),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 179, 149, 232),
              ),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 204, 180, 247),
              ),
            ],
          ),
          SizedBox(width: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(height: 100, width: 100, color: Colors.deepPurple),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 179, 149, 232),
              ),
              Container(
                height: 100,
                width: 100,
                color: const Color.fromARGB(255, 204, 180, 247),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
