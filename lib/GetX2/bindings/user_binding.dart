import 'package:coolapp/GetX2/controllers/user_controller.dart';
import 'package:coolapp/GetX2/data/providors/providor.dart';
import 'package:coolapp/GetX2/data/repository/user_repository.dart';
import 'package:get/get.dart';

class UserBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserController>(
      () => UserController(repository: UserRepository(provider: Providor())),
    );
  }
}
