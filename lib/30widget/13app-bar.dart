import 'package:flutter/material.dart';

class AppBarScreen extends StatefulWidget {
  const AppBarScreen({super.key});

  @override
  State<AppBarScreen> createState() => _AppBarScreenState();
}

class _AppBarScreenState extends State<AppBarScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('App Bar'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: Column(
          children: [
            TabBar(
              tabs: [
                Tab(icon: Icon(Icons.home, color: Colors.deepPurple)),
                Tab(icon: Icon(Icons.people, color: Colors.deepPurple)),
                Tab(icon: Icon(Icons.settings, color: Colors.deepPurple)),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Container(
                    color: Colors.blue,
                    child: Center(child: Text('1st TAB')),
                  ),
                  Container(
                    color: Colors.red,
                    child: Center(child: Text('2st TAB')),
                  ),
                  Container(
                    color: Colors.pink,
                    child: Center(child: Text('3st TAB')),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
