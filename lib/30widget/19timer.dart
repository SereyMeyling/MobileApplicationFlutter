import 'dart:async';

import 'package:flutter/material.dart';

class timerScreen extends StatefulWidget {
  const timerScreen({super.key});

  @override
  State<timerScreen> createState() => _timerScreenState();
}

class _timerScreenState extends State<timerScreen> {
  int timeleft = 5;
  void _startcountdown() {
    Timer.periodic(Duration(seconds: 1), (timer) {
      if (timeleft > 0) {
        setState(() {
          timeleft--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              timeleft == 0 ? 'DONE' : timeleft.toString(),
              style: TextStyle(fontSize: 40),
            ),
            MaterialButton(
              onPressed: _startcountdown,
              child: Text('S T A R T', style: TextStyle(color: Colors.white)),
              color: Colors.deepPurple,
            ),
          ],
        ),
      ),
    );
  }
}
