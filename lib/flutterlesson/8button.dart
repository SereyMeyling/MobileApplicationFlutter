// import 'dart:io';

import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  const Button({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Button"),
        foregroundColor: Colors.white,
      ),
      body: SizedBox(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  TextButton(onPressed: () {}, child: Text('TextButton')),
                  MaterialButton(
                    onPressed: () {},
                    child: Column(
                      children: [Icon(Icons.note_add), Text("MaterialButton")],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      print('GestureDetector object');
                    },
                    onDoubleTap: () => print("DoubleTap"),
                    onLongPress: () => print('Long Press'),
                    child: Container(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 100,
                                height: 100,
                                color: Colors.orange,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
