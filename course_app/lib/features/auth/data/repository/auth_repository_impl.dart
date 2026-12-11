import 'dart:convert';

import 'package:course_app/core/network/api_exception.dart';
import 'package:course_app/features/auth/data/models/user.dart';
import 'package:course_app/features/auth/domain/repository/auth_repository.dart';

import '../../../../core/network/api_client.dart';

class AuthRepositoryImpl extends AuthRepository {

  AuthRepositoryImpl(this._client);

  final ApiClient _client;

  @override
  Future<User?> login(String username, String password) async {
    final response = await _client.get('/User');

    if (response.statusCode != 200) {
      throw Exception("Server error ${response.statusCode}");
    }

    final list = jsonDecode(response.body) as List;

    final users = list
        .map((json) => User.fromJson(json as Map<String, dynamic>))
        .toList();

    for (var user in users) {
      if (user.username == username && user.password == password) {

        return user;
      }
    }
    throw Exception("Wrong username or password");
  }
}