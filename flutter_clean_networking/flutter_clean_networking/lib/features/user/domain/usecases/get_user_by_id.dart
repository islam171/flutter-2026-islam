import '../../../../core/result/result.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';

class GetUserById implements UseCase<User, int> {
  const GetUserById(this._repository);
  final UserRepository _repository;

  @override
  Future<Result<User>> call(int id) => _repository.getUserById(id);
}
