import 'package:get_it/get_it.dart';

import '../../features/user/data/datasources/user_remote_data_source.dart';
import '../../features/user/data/repositories/user_repository_impl.dart';
import '../../features/user/domain/repositories/user_repository.dart';
import '../../features/user/domain/usecases/get_user_by_id.dart';
import '../../features/user/domain/usecases/get_users.dart';
import '../../features/user/presentation/cubit/user_list_cubit.dart';
import '../network/api_client.dart';
import '../network/dio_factory.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  // Core
  sl.registerLazySingleton(
    () => ApiClient(DioFactory.create(tokenProvider: () async => null)),
  );

  // Data
  sl.registerLazySingleton<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(sl()));

  // Domain
  sl.registerLazySingleton(() => GetUsers(sl()));
  sl.registerLazySingleton(() => GetUserById(sl()));

  // Presentation
  sl.registerFactory(() => UserListCubit(sl()));
}
