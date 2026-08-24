import 'package:flutter/material.dart';

class Example4s extends StatefulWidget {
  const Example4s({super.key});

  @override
  State<Example4s> createState() => _Example4sState();
}

class _Example4sState extends State<Example4s> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Example4"),
        foregroundColor: Colors.white,
      ),
      body: Column(
        // -----------table header----------
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text("Name"), Text("Age"), Text("Role")],
            ),
          ),
          //------------ end table header-----------
          //------------ table row-----------
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text('Daro'), Text('10'), Text('Admin')],
            ),
          ),
          //------------ end table row-----------
        ],
      ),
    );
  }
}
