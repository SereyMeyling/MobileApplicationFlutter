import 'package:flutter/material.dart';

class HeroWidgetAnimation extends StatefulWidget {
  const HeroWidgetAnimation({super.key});

  @override
  State<HeroWidgetAnimation> createState() => _HeroWidgetAnimationState();
}

class _HeroWidgetAnimationState extends State<HeroWidgetAnimation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Hero Widget Animations "),
        foregroundColor: Colors.white,
      ),
      body: SizedBox(
        width: 500,
        child: Hero(
          tag: "assets/images/images.jpg",
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => {},
              child: Image.asset(
                "assets/images/images.jpg",
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
