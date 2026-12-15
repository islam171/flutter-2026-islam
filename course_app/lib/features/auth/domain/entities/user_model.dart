import 'package:course_app/core/network/api_exception.dart';
import 'package:course_app/features/auth/data/models/user.dart';
import 'package:course_app/features/auth/domain/repository/auth_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../data/repository/auth_repository_impl.dart';

class UserModel extends ChangeNotifier {
  UserModel(this._repo, {required this._storage});

  final FlutterSecureStorage _storage;
  final AuthRepository _repo;
  User? user;
  bool loading = false;
  ApiException? error;

  Future<User?> login(String username, String password) async {
    try {
      loading = true;
      error = null;
      notifyListeners();
      user = await _repo.login(username, password);

      if(user != null){
        return user;
      }
    } on ApiException catch (e) {
      error = e;
    } finally {
      loading = false;
      notifyListeners();
    }
    return null;
  }

  Future<void> logout() async {
    await _storage.delete(key: 'token');
    notifyListeners();
  }
}
