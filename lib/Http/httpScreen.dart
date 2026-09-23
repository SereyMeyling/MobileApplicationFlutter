import 'package:coolapp/Http/controller/counter_controller.dart';
// import 'package:coolapp/Http/models/user_res_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HttpScreen extends StatelessWidget {
  HttpScreen({super.key});

  final CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.lsUser.length,
          itemBuilder: (context, index) {
            final user = controller.lsUser[index];

            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(user.avatar ?? ''),
                ),
                title: Text(user.email ?? ''),
                subtitle: Text(
                  '${user.firstname ?? ''} ${user.lastname ?? ''}',
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
