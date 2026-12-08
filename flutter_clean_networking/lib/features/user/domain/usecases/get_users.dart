import '../../../../core/result/result.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';

class GetUsers implements UseCase<List<User>, NoParams> {
  const GetUsers(this._repository);
  final UserRepository _repository;

  @override
  Future<Result<List<User>>> call(NoParams params) => _repository.getUsers();
}
