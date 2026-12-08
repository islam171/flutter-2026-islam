import '../../../../core/result/result.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_data_source.dart';

/// Coordinates data sources (remote, later: local cache) and maps
/// Model -> Entity and Exception -> Failure.
class UserRepositoryImpl implements UserRepository {
  const UserRepositoryImpl(this._remote);
  final UserRemoteDataSource _remote;

  @override
  Future<Result<List<User>>> getUsers() => guard(() async {
        final models = await _remote.getUsers();
        return models.map((m) => m.toEntity()).toList(growable: false);
      });

  @override
  Future<Result<User>> getUserById(int id) => guard(() async {
        final model = await _remote.getUserById(id);
        return model.toEntity();
      });
}
