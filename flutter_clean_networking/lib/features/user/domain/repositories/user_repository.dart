import '../../../../core/result/result.dart';
import '../entities/user.dart';

/// Contract only. Implemented in the data layer.
abstract interface class UserRepository {
  Future<Result<List<User>>> getUsers();
  Future<Result<User>> getUserById(int id);
}
