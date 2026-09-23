import 'package:coolapp/GetX2/data/models/User_res_model.dart';
import 'package:coolapp/GetX2/data/providors/providor.dart';

class UserRepository {
  final Providor provider;

  UserRepository({required this.provider});

  Future<UserResModel> fetchAllUser() async {
    return provider.getUser();
  }
}
