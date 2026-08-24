import 'package:flutter/material.dart';

class ImageAssetScreen extends StatefulWidget {
  const ImageAssetScreen({super.key});

  @override
  State<ImageAssetScreen> createState() => _ImageAssetScreenState();
}

class _ImageAssetScreenState extends State<ImageAssetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 300,
          width: 300,
          color: const Color.fromARGB(255, 214, 136, 62),
          child: Image.asset(
            "assets/images/img2.jpg",
            // fit: BoxFit.contain,
            // fit: BoxFit.fitHeight,
            // fit: BoxFit.fitWidth,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
