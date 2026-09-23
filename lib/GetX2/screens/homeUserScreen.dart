// import 'package:coolapp/GetX2/bindings/home_user_binding.dart';
import 'package:coolapp/GetX2/controllers/home_user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Homeuserscreen extends StatelessWidget {
  const Homeuserscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeUserController>(
      init: HomeUserController(
        repository: Get.find<HomeUserController>().repository,
      ),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(title: const Text('Users')),
          body: controller.isLoading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                  itemCount: controller.lstUsers.length,
                  itemBuilder: (context, index) {
                    final user = controller.lstUsers[index];

                    return Card(
                      child: ListTile(
                        title: Text(
                          '${user.firstname ?? ''} ${user.lastname ?? ''}',
                        ),
                        subtitle: Text(user.email ?? ''),
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(user.avatar ?? ''),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
