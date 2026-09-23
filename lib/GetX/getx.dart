import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetXScreen extends StatelessWidget {
  GetXScreen({super.key});

  final CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter App')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Presses'),

            Obx(
              () => Text(
                controller.counter.value.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.increment(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class CounterController extends GetxController {
  RxInt counter = 0.obs;

  void increment() {
    counter++;
    print(counter.value);
  }
}
