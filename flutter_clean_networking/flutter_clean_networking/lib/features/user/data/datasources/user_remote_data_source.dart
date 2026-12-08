import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../models/user_model.dart';

abstract interface class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
  Future<UserModel> getUserById(int id);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  const UserRemoteDataSourceImpl(this._client);
  final ApiClient _client;

  @override
  Future<List<UserModel>> getUsers() async {
    final data = await _client.get(ApiEndpoints.users);
    if (data is! List) throw const ParsingException();
    return data
        .cast<Map<String, dynamic>>()
        .map(UserModel.fromJson)
        .toList(growable: false);
  }

  @override
  Future<UserModel> getUserById(int id) async {
    final data = await _client.get(ApiEndpoints.userById(id));
    if (data is! Map<String, dynamic>) throw const ParsingException();
    return UserModel.fromJson(data);
  }
}
