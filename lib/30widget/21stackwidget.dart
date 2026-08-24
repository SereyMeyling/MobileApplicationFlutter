import 'package:flutter/material.dart';

class StackWidgetScreen extends StatefulWidget {
  const StackWidgetScreen({super.key});

  @override
  State<StackWidgetScreen> createState() => _StackWidgetScreenState();
}

class _StackWidgetScreenState extends State<StackWidgetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  children: [
                    Stack(
                      alignment: AlignmentDirectional.center,
                      children: [
                        Container(
                          height: 300,
                          width: 300,
                          color: Colors.blue[200],
                        ),
                        Container(
                          height: 200,
                          width: 200,
                          color: Colors.blue[400],
                        ),
                        Container(
                          height: 100,
                          width: 100,
                          color: Colors.blue[600],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(width: 20),
                Column(
                  children: [
                    Stack(
                      alignment: AlignmentDirectional.bottomCenter,
                      children: [
                        Container(
                          height: 300,
                          width: 300,
                          color: Colors.blue[200],
                        ),
                        Container(
                          height: 200,
                          width: 200,
                          color: Colors.blue[400],
                        ),
                        Container(
                          height: 100,
                          width: 100,
                          color: Colors.blue[600],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Column(
                  children: [
                    Stack(
                      alignment: AlignmentDirectional.bottomEnd,
                      children: [
                        Container(
                          height: 300,
                          width: 300,
                          color: Colors.blue[200],
                        ),
                        Container(
                          height: 200,
                          width: 200,
                          color: Colors.blue[400],
                        ),
                        Container(
                          height: 100,
                          width: 100,
                          color: Colors.blue[600],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(width: 20),
                Column(
                  children: [
                    Stack(
                      alignment: AlignmentDirectional.bottomStart,
                      children: [
                        Container(
                          height: 300,
                          width: 300,
                          color: Colors.blue[200],
                        ),
                        Container(
                          height: 200,
                          width: 200,
                          color: Colors.blue[400],
                        ),
                        Container(
                          height: 100,
                          width: 100,
                          color: Colors.blue[600],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 20),
            Row(
              children: [
                Column(
                  children: [
                    Stack(
                      alignment: AlignmentDirectional.topEnd,
                      children: [
                        Container(
                          height: 300,
                          width: 300,
                          color: Colors.blue[200],
                        ),
                        Container(
                          height: 200,
                          width: 200,
                          color: Colors.blue[400],
                        ),
                        Container(
                          height: 100,
                          width: 100,
                          color: Colors.blue[600],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(width: 20),
                Column(
                  children: [
                    Stack(
                      alignment: AlignmentDirectional.topStart,
                      children: [
                        Container(
                          height: 300,
                          width: 300,
                          color: Colors.blue[200],
                        ),
                        Container(
                          height: 200,
                          width: 200,
                          color: Colors.blue[400],
                        ),
                        Container(
                          height: 100,
                          width: 100,
                          color: Colors.blue[600],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
