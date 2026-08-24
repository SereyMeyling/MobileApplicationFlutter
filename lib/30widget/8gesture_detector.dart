import 'package:flutter/material.dart';

class gesture_detectorScreen extends StatefulWidget {
  const gesture_detectorScreen({super.key});

  @override
  State<gesture_detectorScreen> createState() => _gesture_detectorScreenState();
}

class _gesture_detectorScreenState extends State<gesture_detectorScreen> {
  int numberoftimetapped = 0;
  void _increasedNumber() {
    setState(() {
      numberoftimetapped++;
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
              'Tapped ' + numberoftimetapped.toString() + ' times',
              style: TextStyle(fontSize: 30),
            ),
            GestureDetector(
              onTap: () => {_increasedNumber()},
              child: Container(
                padding: EdgeInsets.all(15),
                color: Colors.green,
                child: Text('TAP HERE', style: TextStyle(fontSize: 20)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
