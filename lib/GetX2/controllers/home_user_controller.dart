import 'package:coolapp/GetX2/data/models/User_res_model.dart';
import 'package:coolapp/GetX2/data/repository/user_repository.dart';
import 'package:get/get.dart';

class HomeUserController extends GetxController {
  final UserRepository repository;

  HomeUserController({required this.repository});

  List<Data> lstUsers = [];

  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    try {
      isLoading = true;
      update();

      final res = await repository.fetchAllUser();

      lstUsers = res.data ?? [];

      isLoading = false;
      update();
    } catch (e) {
      print('Error: $e');

      isLoading = false;
      update();
    }
  }
}
