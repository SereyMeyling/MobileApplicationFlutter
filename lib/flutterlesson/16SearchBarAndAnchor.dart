import 'package:flutter/material.dart';

class SearchBarAndAnchor extends StatefulWidget {
  const SearchBarAndAnchor({super.key});

  @override
  State<SearchBarAndAnchor> createState() => _SearchBarAndAnchorState();
}

class _SearchBarAndAnchorState extends State<SearchBarAndAnchor> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        title: Text('Search Bar And Anchor'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SearchBar(
          leading: const Icon(Icons.search),
          hintText: 'Search',
          backgroundColor: WidgetStateProperty.all(Colors.purple),
          shadowColor: WidgetStateProperty.all(Colors.black),
          elevation: WidgetStateProperty.all(4.0),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
          padding: WidgetStateProperty.all(
            EdgeInsets.symmetric(horizontal: 16),
          ),
        ),
      ),
    );
  }
}
