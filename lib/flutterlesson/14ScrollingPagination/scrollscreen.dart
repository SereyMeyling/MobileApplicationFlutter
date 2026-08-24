import 'package:flutter/material.dart';

class ScrollscreenPaginate extends StatefulWidget {
  const ScrollscreenPaginate({super.key});

  @override
  State<ScrollscreenPaginate> createState() => _ScrollscreenPaginateState();
}

class _ScrollscreenPaginateState extends State<ScrollscreenPaginate> {
  final controller = ScrollController();
  List<String> items = ['item1', 'item2', 'item3'];
  bool hasMore = true;
  int page = 1;
  bool isLoading = false;
  Future refresh() async {
    setState(() {
      items = [
        'item4',
        'item5',
        'item6',
        'item4',
        'item5',
        'item6',
        'item4',
        'item5',
        'item6',
        'item4',
        'item5',
        'item6',
        'item4',
        'item5',
        'item6',
        'item4',
        'item5',
        'item6',
        'item4',
        'item5',
        'item6',
        'item4',
        'item5',
        'item6',
        'item4',
        'item5',
        'item6',
        'item4',
        'item5',
        'item6',
        'item4',
        'item5',
        'item6',
        'item4',
        'item5',
        'item6',
      ];
    });
  }

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      if (controller.position.maxScrollExtent == controller.offset) {
        fetch();
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future fetch() async {
    if (isLoading || !hasMore) return;

    setState(() {
      isLoading = true;
    });
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      items.addAll(['itemA', 'itemB', 'itemC', 'itemD']);
      page++;
      if (items.length >= 30) {
        hasMore = false;
      }
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Pull to refresh')),
    body: RefreshIndicator(
      onRefresh: refresh,
      child: ListView.builder(
        controller: controller,
        padding: const EdgeInsets.all(8),
        itemCount: items.length + 1,
        itemBuilder: (context, index) {
          if (index < items.length) {
            final item = items[index];
            return ListTile(title: Text(item));
          } else {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: isLoading
                    ? const CircularProgressIndicator()
                    : hasMore
                    ? const SizedBox()
                    : const Text('No more data'),
              ),
            );
          }
        },
      ),
    ),
  );
}
