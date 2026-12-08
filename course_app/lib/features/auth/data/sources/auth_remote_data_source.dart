import 'dart:convert';

import 'package:course_app/core/network/api_client.dart';
import 'package:course_app/features/auth/data/models/user.dart';

class AuthRemoteDataSource {

  AuthRemoteDataSource(this._api);

  final ApiClient _api;

  Future<User?> login(String username, String password) async {
    final response = await _api.get('https://63089f0046372013f5822251.mockapi.io/User');

    if (response.statusCode != 200) {
      throw Exception("Server error ${response.statusCode}");
    }

    final list = jsonDecode(response.body) as List;

    final users = list
        .map((json) => User.fromJson(json as Map<String, dynamic>))
        .toList();

    for (var user in users) {
      if(user.username == username && user.password == password){
        return user;
      }
    }

    return null;
  }
}