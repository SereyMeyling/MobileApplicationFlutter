import 'package:flutter/material.dart';

class ListViewSearch extends StatefulWidget {
  const ListViewSearch({super.key});

  @override
  State<ListViewSearch> createState() => _ListViewSearchState();
}

class _ListViewSearchState extends State<ListViewSearch> {
  List<Map<String, dynamic>> _allUsers = [
    {"id": 1, "name": "A", "age": 29},
    {"id": 2, "name": "B", "age": 29},
    {"id": 3, "name": "C", "age": 29},
    {"id": 4, "name": "D", "age": 29},
    {"id": 5, "name": "E", "age": 29},
    {"id": 6, "name": "F", "age": 29},
    {"id": 7, "name": "G", "age": 29},
    {"id": 8, "name": "H", "age": 29},
    {"id": 9, "name": "I", "age": 29},
    {"id": 10, "name": "J", "age": 29},
  ];
  List<Map<String, dynamic>> _foundUsers = [];
  @override
  void initState() {
    // TODO: implement initState
    _foundUsers = _allUsers;
    super.initState();
  }

  void _runFilter(String enteredKeyword) {
    List<Map<String, dynamic>> results = [];
    if (enteredKeyword.isEmpty) {
      results = _allUsers;
    } else {
      results = _allUsers
          .where(
            (user) => user["name"].toLowerCase().contains(
              enteredKeyword.toLowerCase(),
            ),
          )
          .toList();
    }
    setState(() {
      _foundUsers = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ListView Search', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            TextField(
              onChanged: (value) => _runFilter(value),
              decoration: InputDecoration(
                labelText: 'Search',
                suffixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _foundUsers.length,
                itemBuilder: (context, index) => Card(
                  key: ValueKey(_foundUsers[index]["id"]),
                  color: Colors.blue,
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: ListTile(
                    leading: Text(
                      _foundUsers[index]["id"].toString(),
                      style: const TextStyle(fontSize: 24, color: Colors.white),
                    ),
                    title: Text(
                      _foundUsers[index]['name'],
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      '${_foundUsers[index]['age'].toString()} years old',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
