import 'package:flutter/material.dart';

class PassingDataBetweenScreen extends StatefulWidget {
  const PassingDataBetweenScreen({super.key});

  @override
  State<PassingDataBetweenScreen> createState() =>
      _PassingDataBetweenScreenState();
}

class _PassingDataBetweenScreenState extends State<PassingDataBetweenScreen> {
  String value = "Download Successfully!";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text("Passing Data Between Screen"),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            textStyle: TextStyle(fontSize: 28),
          ),
          child: Text('Download'),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => SecondScreen(value: value),
              ),
            );
          },
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  final String value;
  const SecondScreen({Key? key, required this.value}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Download Page"),
        centerTitle: true,
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Center(child: Text(value, style: TextStyle(fontSize: 28))),
    );
  }
}
