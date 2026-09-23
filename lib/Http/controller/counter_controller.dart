import 'package:coolapp/Http/models/user_res_model.dart';
import 'package:coolapp/Http/services/api.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  final APIService api = APIService();

  RxList<Data> lsUser = <Data>[].obs;

  @override
  void onInit() {
    super.onInit();
    getAllUser();
  }

  Future<void> getAllUser() async {
    try {
      final res = await api.getUsers();

      if (res.data != null) {
        lsUser.assignAll(res.data!);
      }

      print(lsUser.length);
    } catch (e) {
      print('Error: $e');
    }
  }
}
