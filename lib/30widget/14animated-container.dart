import 'package:flutter/material.dart';

class animatedContainerScreen extends StatefulWidget {
  const animatedContainerScreen({super.key});

  @override
  State<animatedContainerScreen> createState() =>
      _animatedContainerScreenState();
}

class _animatedContainerScreenState extends State<animatedContainerScreen> {
  double boxHeight = 100;
  double boxWidth = 100;
  var boxColor = Colors.deepOrange;
  double boxX = -1;
  double boxY = -1;
  void _expandbox() {
    setState(() {
      boxHeight = 300;
      boxWidth = 300;
    });
  }

  void _changedBoxColor() {
    setState(() {
      boxColor = Colors.pink;
    });
  }

  void _movedBox() {
    setState(() {
      boxX = 1;
      boxY = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _expandbox,
      child: Scaffold(
        backgroundColor: Colors.deepPurple[200],
        body: Center(
          child: AnimatedContainer(
            duration: Duration(seconds: 1),
            alignment: Alignment(boxX, boxY),
            height: boxHeight,
            width: boxWidth,
            color: boxColor,
          ),
        ),
      ),
    );
  }
}
