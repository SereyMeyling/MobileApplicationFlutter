import 'package:coolapp/GetX2/controllers/home_user_controller.dart';
import 'package:coolapp/GetX2/data/repository/user_repository.dart';
import 'package:coolapp/GetX2/data/providors/providor.dart';
import 'package:get/get.dart';

class HomeUserBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeUserController>(
      () =>
          HomeUserController(repository: UserRepository(provider: Providor())),
    );
  }
}
