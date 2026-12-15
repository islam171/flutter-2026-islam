import 'dart:convert';

import 'package:course_app/core/network/api_exception.dart';
import 'package:course_app/features/auth/data/models/user.dart';
import 'package:course_app/features/auth/domain/repository/auth_repository.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/network/api_client.dart';

class FakeAuthRepositoryImpl extends AuthRepository {
  FakeAuthRepositoryImpl({required this.fail});

  final bool fail;
  final FlutterSecureStorage _storage = FlutterSecureStorage();

  @override
  Future<User?> login(String username, String password) async {
    Future.delayed(Duration(seconds: 1));
    if (username == "Islam" && password == "Islam") {
      await Future.delayed(Duration(seconds: 1));
      final user = User(
        id: 1,
        username: "Islam",
        email: "ikabden04@gmail.com",
        password: "Islam",
        imageUrl: "url",
      );
      await _storage.write(key: 'token', value: 'rc_live_ddca7194c8484b3ea619a2706bd5f026');
      return user;
    }
    return throw Exception("Wrong username or password");
  }
}
