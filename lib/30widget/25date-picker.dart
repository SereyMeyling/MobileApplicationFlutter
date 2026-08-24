import 'package:flutter/material.dart';

class DatePickerScreen extends StatefulWidget {
  const DatePickerScreen({super.key});

  @override
  State<DatePickerScreen> createState() => _DatePickerScreenState();
}

class _DatePickerScreenState extends State<DatePickerScreen> {
  void _showDatePicker() {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: MaterialButton(
              onPressed: _showDatePicker,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Choose Date',
                  style: TextStyle(color: Colors.white, fontSize: 25),
                ),
              ),
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}
