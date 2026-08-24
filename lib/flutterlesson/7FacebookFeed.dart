import 'package:flutter/material.dart';

class FacebookFeed extends StatefulWidget {
  const FacebookFeed({super.key});

  @override
  State<FacebookFeed> createState() => _FacebookFeedState();
}

class _FacebookFeedState extends State<FacebookFeed> {
  final List<Map<String, String>> textPosts = [
    {
      'image': 'assets/images/images.jpg',
      'title': 'Flutter Course 2026',
      'subtitle': 'Learn Flutter From Scratch',
      'hour': '1 hr',
    },
    {
      'image': 'assets/images/images.jpg',
      'title': 'Flutter Course 2026',
      'subtitle': 'Learn Flutter From Scratch',
      'hour': '2 hr',
    },
    {
      'image': 'assets/images/images.jpg',
      'title': 'Flutter Course 2026',
      'subtitle': 'Learn Flutter From Scratch',
      'hour': '3 hr',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Facebook Feed Example"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: textPosts.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(10),
            child: Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          backgroundImage: AssetImage(
                            textPosts[index]['image']!,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                textPosts[index]['title']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                children: [
                                  Text(textPosts[index]['hour']!),
                                  const SizedBox(width: 5),
                                  const Icon(Icons.public, size: 16),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.more_horiz),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(textPosts[index]['subtitle']!),
                    const SizedBox(height: 10),
                    Image.asset(
                      textPosts[index]['image']!,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}