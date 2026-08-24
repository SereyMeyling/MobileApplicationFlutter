import 'package:flutter/material.dart';

class ContainerScreen extends StatefulWidget {
  const ContainerScreen({super.key});

  @override
  State<ContainerScreen> createState() => _ContainerScreenState();
}

class _ContainerScreenState extends State<ContainerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    child: Container(
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.orangeAccent,
                      ),
                    ),
                  ),

                  SizedBox(height: 10),
                  Container(
                    child: Container(
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 217, 91, 37),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    child: Container(
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black, width: 3),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    child: Container(
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 20),
              Column(
                children: [
                  Container(
                    child: Container(
                      padding: EdgeInsets.all(20),
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 5),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text("hello"),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    child: Container(
                      alignment: Alignment(-1, 1),
                      padding: EdgeInsets.all(20),
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 5),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text("hello", style: TextStyle(fontSize: 20)),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    child: Container(
                      alignment: Alignment(-1, -1),
                      padding: EdgeInsets.all(20),
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 5),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text("hello", style: TextStyle(fontSize: 20)),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    child: Container(
                      alignment: Alignment(1, -1),
                      padding: EdgeInsets.all(20),
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 5),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text("hello", style: TextStyle(fontSize: 20)),
                    ),
                  ),
                ],
              ),

              SizedBox(width: 20),
              Column(
                children: [
                  Container(
                    child: Container(
                      alignment: Alignment(1, 1),
                      padding: EdgeInsets.all(20),
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 5),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text("hello", style: TextStyle(fontSize: 20)),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    child: Container(
                      alignment: Alignment(0, 0),
                      padding: EdgeInsets.all(20),
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 5),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text("hello", style: TextStyle(fontSize: 20)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
