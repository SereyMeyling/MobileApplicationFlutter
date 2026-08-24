
import 'package:flutter/material.dart';

class GridListScreen extends StatelessWidget {
  const GridListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Grid List"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: GridView.count(
        crossAxisCount: 3,
        children: List.generate(
          choices.length,
          (index) {
            return Center(
              child: SelectCard(
                choice: choices[index],
              ),
            );
          },
        ),
      ),
    );
  }
}

class Choice {
  const Choice({
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;
}

const List<Choice> choices = <Choice>[
  Choice(
    title: 'Home',
    icon: Icons.home,
  ),
  Choice(
    title: 'Favorite',
    icon: Icons.favorite,
  ),
  Choice(
    title: 'Settings',
    icon: Icons.settings,
  ),
  Choice(
    title: 'Person',
    icon: Icons.person,
  ),
  Choice(
    title: 'Search',
    icon: Icons.search,
  ),
  Choice(
    title: 'Message',
    icon: Icons.message,
  ),
];

class SelectCard extends StatelessWidget {
  const SelectCard({
    super.key,
    required this.choice,
  });

  final Choice choice;

  @override
  Widget build(BuildContext context) {
    final TextStyle textStyle =
        Theme.of(context).textTheme.titleLarge!;

    return Card(
      color: Colors.lightGreenAccent,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              choice.icon,
              size: 50.0,
              color: textStyle.color,
            ),
            const SizedBox(height: 10),
            Text(
              choice.title,
              style: textStyle,
            ),
          ],
        ),
      ),
    );
  }
}

