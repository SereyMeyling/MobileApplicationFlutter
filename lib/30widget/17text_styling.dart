import 'package:flutter/material.dart';

class text_stylingScreen extends StatefulWidget {
  const text_stylingScreen({super.key});

  @override
  State<text_stylingScreen> createState() => _text_stylingScreenState();
}

class _text_stylingScreenState extends State<text_stylingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text(
              'Text widget ',
              style: TextStyle(
                fontSize: 35,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            Text(
              'Text widget ',
              style: TextStyle(
                fontSize: 25,
                color: const Color.fromARGB(255, 111, 142, 165),
              ),
            ),
            Text(
              'Text widget ',
              style: TextStyle(
                fontSize: 45,
                color: const Color.fromARGB(255, 125, 165, 197),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
