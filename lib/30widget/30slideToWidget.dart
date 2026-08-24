import 'package:flutter/material.dart';
import 'package:slide_to_act/slide_to_act.dart';

class SlideWidgetScreen extends StatefulWidget {
  const SlideWidgetScreen({super.key});

  @override
  State<SlideWidgetScreen> createState() => _SlideWidgetScreenState();
}

class _SlideWidgetScreenState extends State<SlideWidgetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[100],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: SlideAction(
            borderRadius: 2,
            elevation: 0,
            innerColor: Colors.deepPurple,
            outerColor: Colors.deepPurple[200],
            sliderButtonIcon: Icon(Icons.lock_open),
            text: 'Slide to Unlock',
            textStyle: const TextStyle(color: Colors.white, fontSize: 24),
            sliderRotate: false,
            onSubmit: () {
              //do sth
            },
          ),
        ),
      ),
    );
  }
}
