import 'package:flutter/material.dart';

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        backgroundColor: Colors.purple,
        child: Column(
          children: [
            Image.asset(
              "assets/images/img1.png",
              fit: BoxFit.cover,
              width: MediaQuery.of(context).size.width,
              height: 150,
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              textColor: Colors.white,
              iconColor: Colors.white,
            ),
            Divider(color: Colors.purple, height: 10),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'),
              trailing: Icon(Icons.arrow_forward_ios),
              textColor: Colors.white,
              iconColor: Colors.white,
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.notifications),
              title: Text('Notifications'),
              trailing: Icon(Icons.arrow_forward_ios),
              textColor: Colors.white,
              iconColor: Colors.white,
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              trailing: Icon(Icons.arrow_forward_ios),
              textColor: Colors.white,
              iconColor: Colors.white,
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'),
              textColor: Colors.white,
              iconColor: Colors.white,
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text("To Do List"),
        foregroundColor: Colors.white,
        centerTitle: false,

        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
          IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          alignment: Alignment.center,
          color: const Color.fromARGB(255, 239, 190, 226),
          child: Text(
            "container",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
