import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AlertDialogScreen extends StatefulWidget {
  const AlertDialogScreen({super.key});

  @override
  State<AlertDialogScreen> createState() => _AlertDialogScreenState();
}

class _AlertDialogScreenState extends State<AlertDialogScreen> {
  void _showDialog1() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Title'),
          content: Text('More info'),
          actions: [
            MaterialButton(onPressed: () {}, child: Text('Button')),
            MaterialButton(onPressed: () {}, child: Text('Button')),
          ],
        );
      },
    );
  }

  void _showDialog2() {
    showDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: Text('Title'),
          content: Text('More info'),
          actions: [
            MaterialButton(onPressed: () {}, child: Text('Button')),
            MaterialButton(onPressed: () {}, child: Text('Button')),
          ],
        );
      },
    );
  }

  void _showDialog3() {
    showDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: Text('Title'),
          content: Text('More info'),
          actions: [
            MaterialButton(onPressed: () {}, child: Text('OK')),
            MaterialButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200],
      body: Center(
        child: MaterialButton(
          color: Colors.deepPurple[100],
          onPressed: _showDialog3,
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Text('SHOW DIALOG', style: TextStyle(fontSize: 30)),
          ),
        ),
      ),
    );
  }
}
