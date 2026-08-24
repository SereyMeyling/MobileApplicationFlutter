import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Allwidget extends StatelessWidget {
  const Allwidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // leading: Icon(CupertinoIcons.home),
        title: Text('To Do List'),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => {},
            icon: Icon(CupertinoIcons.viewfinder, color: Colors.white),
          ),
          IconButton(
            onPressed: () => {},
            icon: Icon(CupertinoIcons.add, color: Colors.white),
          ),
          IconButton(
            onPressed: () => {},
            icon: Icon(CupertinoIcons.padlock, color: Colors.white),
          ),
        ],
      ),
      body: Center(child: Text('body')),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () => {},
        child: IconButton(
          onPressed: () => {},
          icon: Icon(
            CupertinoIcons.add,
            color: const Color.fromARGB(255, 197, 42, 42),
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
        ),
      ),
      drawer: Drawer(
        elevation: 2,
        semanticLabel: 'Description',
        child: Column(
          children: <Widget>[
            AppBar(
              title: Text('Menu'),
              automaticallyImplyLeading: false,
              backgroundColor: Colors.red,
              elevation: 0,
            ),
            Container(
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.all(20),
              constraints: BoxConstraints.expand(height: 80),
              child: Text('Home', style: TextStyle(fontSize: 20)),
            ),
            Divider(height: 1),
            Container(
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.all(20),
              constraints: BoxConstraints.expand(height: 80),
              child: Text("Settings", style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}
