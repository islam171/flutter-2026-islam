import 'package:course_app/domain/entities/auth/user.dart';

abstract class AuthRepository {
  Future<UserEntity> login(String username, String password);
}