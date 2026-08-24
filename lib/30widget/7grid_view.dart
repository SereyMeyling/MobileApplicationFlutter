import 'package:flutter/material.dart';

class gridViewScreen extends StatefulWidget {
  const gridViewScreen({super.key});

  @override
  State<gridViewScreen> createState() => _gridViewScreenState();
}

class _gridViewScreenState extends State<gridViewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //------------------gridview.count vs gridview.builder------------------------
      // body: GridView.count(
      //   crossAxisCount: 3,
      //   children: [
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(height: 50, width: 50, color: Colors.blueAccent),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(
      //         height: 50,
      //         width: 50,
      //         color: const Color.fromARGB(255, 148, 181, 239),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(height: 50, width: 50, color: Colors.blueAccent),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(
      //         height: 50,
      //         width: 50,
      //         color: const Color.fromARGB(255, 148, 181, 239),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(height: 50, width: 50, color: Colors.blueAccent),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(
      //         height: 50,
      //         width: 50,
      //         color: const Color.fromARGB(255, 148, 181, 239),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(height: 50, width: 50, color: Colors.blueAccent),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(
      //         height: 50,
      //         width: 50,
      //         color: const Color.fromARGB(255, 148, 181, 239),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(height: 50, width: 50, color: Colors.blueAccent),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(
      //         height: 50,
      //         width: 50,
      //         color: const Color.fromARGB(255, 148, 181, 239),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(height: 50, width: 50, color: Colors.blueAccent),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(
      //         height: 50,
      //         width: 50,
      //         color: const Color.fromARGB(255, 148, 181, 239),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(height: 50, width: 50, color: Colors.blueAccent),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(
      //         height: 50,
      //         width: 50,
      //         color: const Color.fromARGB(255, 148, 181, 239),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(height: 50, width: 50, color: Colors.blueAccent),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(
      //         height: 50,
      //         width: 50,
      //         color: const Color.fromARGB(255, 148, 181, 239),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(height: 50, width: 50, color: Colors.blueAccent),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.all(8.0),
      //       child: Container(
      //         height: 50,
      //         width: 50,
      //         color: const Color.fromARGB(255, 148, 181, 239),
      //       ),
      //     ),
      //   ],
      // ),
      body: GridView.builder(
        //if we don't want it can be scroll
        // physics: NeverScrollableScrollPhysics(),
        itemCount: 19,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(width: 200, height: 200, color: Colors.blueAccent),
          );
        },
      ),
    );
  }
}
