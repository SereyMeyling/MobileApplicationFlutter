import 'package:coolapp/flutterlesson/5navigationandcard/home.dart';
import 'package:coolapp/flutterlesson/5navigationandcard/notification.dart';
import 'package:coolapp/flutterlesson/5navigationandcard/profile.dart';
import 'package:flutter/material.dart';

class CardPage extends StatefulWidget {
  const CardPage({super.key});

  @override
  State<CardPage> createState() => _CardPageState();
}

class _CardPageState extends State<CardPage> {
  List<Widget> list = [HomePage(), Profile(), NotificationPage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("CardPage"),
        foregroundColor: Colors.white,
      ),
      bottomNavigationBar: BottomNavigationBar(
        // onTap: {index}(print(home)),
        items: [BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home')],
      ),
      body: Column(
        children: [
          //----------- card--------------
          SizedBox(height: 10),
          Container(
            height: 120,
            // width: MediaQuery.widthOf(),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 200,
                    height: 120,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 229, 206, 116),
                      borderRadius: BorderRadius.circular(20),
                      // boxShadow: BoxShadow(
                      //   color: Colors.black,
                      //   offset: Offset(1.5, 1),
                      // ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 200,
                    height: 120,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 160, 240, 114),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // --------- end card -----------
        ],
      ),
    );
  }
}
