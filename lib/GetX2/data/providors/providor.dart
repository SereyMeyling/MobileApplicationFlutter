import 'dart:convert';

import 'package:coolapp/GetX2/data/models/User_res_model.dart';
import 'package:http/http.dart' as http;

class Providor {
  Future<UserResModel> getUser() async {
    final url = Uri.parse('https://reqres.in/api/users');

    final res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception('Failed to load users: ${res.statusCode}');
    }

    final data = jsonDecode(res.body);

    return UserResModel.fromJson(data);
  }
}
