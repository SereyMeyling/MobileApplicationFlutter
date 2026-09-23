import 'package:coolapp/GetX2/bindings/user_binding.dart';
import 'package:coolapp/GetX2/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeGetxScreen extends StatelessWidget {
  const HomeGetxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: '/home',
      getPages: [
        GetPage(
          name: '/home',
          page: () => const HomeUserView(),
          binding: UserBinding(),
        ),
      ],
    );
  }
}

class HomeUserView extends GetView<UserController> {
  const HomeUserView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: controller.obx(
        (state) {
          final users = state ?? [];

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];

              return Card(
                child: ListTile(
                  title: Text(user.firstname ?? ''),
                  subtitle: Text(user.email ?? ''),
                ),
              );
            },
          );
        },
        onEmpty: const Center(child: Text('Empty data')),
        onError: (error) => Center(child: Text(error ?? 'Has error')),
        onLoading: const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
