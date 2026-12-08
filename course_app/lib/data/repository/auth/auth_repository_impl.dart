import 'package:course_app/data/model/auth/create_user_request.dart';
import 'package:course_app/domain/repositories/auth/auth.dart';


class AuthRepositoryImpl extends AuthRepository {
  @override
  Future<void> signIn() {
    throw UnimplementedError();
  }

  @override
  Future<void> signUp(CreateUserRequest createUserRequest) {
    throw UnimplementedError();
  }
}
