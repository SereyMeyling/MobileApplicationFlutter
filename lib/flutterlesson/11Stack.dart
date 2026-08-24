import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class StackExample extends StatefulWidget {
  const StackExample({super.key});

  @override
  State<StackExample> createState() => _StackExampleState();
}

class _StackExampleState extends State<StackExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Stack Example"),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Stack(
          children: [
            // Container(width: 300, height: 100, color: Colors.amber),
            // Container(width: 200, height: 60, color: Colors.green),
            // Container(width: 100, height: 40, color: Colors.red),
            ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Container(
                  width: 220,
                  height: 180,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset("assets/images/img3.jpg"),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircleAvatar(
                          radius: 30,
                          // foregroundImage: NetworkImage("url"),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        child: Text(
                          'Srey meas',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
