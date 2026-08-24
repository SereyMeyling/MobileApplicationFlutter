import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class GetStorageScreen extends StatefulWidget {
  const GetStorageScreen({super.key});

  @override
  State<GetStorageScreen> createState() => _GetStorageScreenState();
}

class _GetStorageScreenState extends State<GetStorageScreen> {
  final box = GetStorage();

  List<String> lsname = [];

  @override
  void initState() {
    super.initState();

    String? oldValue = box.read('name');

    if (oldValue != null) {
      lsname = List<String>.from(jsonDecode(oldValue));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text('GetX Storage'),
      ),
      body: lsname.isEmpty
          ? const Center(
              child: Text('No data'),
            )
          : ListView.builder(
              itemCount: lsname.length,
              itemBuilder: (context, index) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(lsname[index]),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(
            context,
            'create-data-get-storage',
          );

          // Refresh list after returning from CreateDataScreen
          setState(() {
            String? oldValue = box.read('name');

            if (oldValue != null) {
              lsname = List<String>.from(jsonDecode(oldValue));
            }
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}