import 'package:coolapp/GetX2/data/repository/user_repository.dart';
import 'package:get/get.dart';

class UserController extends GetxController with StateMixin {
  final UserRepository repository;

  UserController({required this.repository});

  Future<void> fetchUser() async {
    try {
      change(null, status: RxStatus.loading());

      final res = await repository.fetchAllUser();

      if (res.data == null || res.data!.isEmpty) {
        change(null, status: RxStatus.empty());
      } else {
        change(res.data, status: RxStatus.success());
      }
    } catch (e) {
      change(null, status: RxStatus.error(e.toString()));
    }
  }
}
