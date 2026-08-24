import 'package:flutter/material.dart';

class AppNavBarScreen extends StatefulWidget {
  const AppNavBarScreen({super.key});

  @override
  State<AppNavBarScreen> createState() => _AppNavBarScreenState();
}

class _AppNavBarScreenState extends State<AppNavBarScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text('A P P B A R'),
        elevation: 0,
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.share))],
      ),
      body: const Center(child: Text('App Nav Bar Content')),
    );
  }
}
