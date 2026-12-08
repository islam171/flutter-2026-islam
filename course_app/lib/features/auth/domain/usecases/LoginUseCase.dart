import 'package:course_app/domain/entities/auth/user.dart';
import 'package:course_app/features/auth/domain/repository/auth_repository.dart';

class LoginUseCase {
  final AuthRepository authRepository;

  LoginUseCase(this.authRepository);

  Future<UserEntity> call(String username, String password) {
    return authRepository.login(username, password);
  }
}
