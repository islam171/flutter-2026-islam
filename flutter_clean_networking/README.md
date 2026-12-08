# Flutter clean networking structure

```
lib/
├── main.dart
├── core/
│   ├── di/injection.dart                  # get_it wiring
│   ├── error/
│   │   ├── exceptions.dart                # thrown in data layer
│   │   └── failures.dart                  # returned to domain/presentation
│   ├── network/
│   │   ├── api_client.dart                # Dio wrapper, DioException -> AppException
│   │   ├── api_endpoints.dart
│   │   ├── auth_interceptor.dart
│   │   └── dio_factory.dart
│   ├── result/result.dart                 # Success / Err + guard()
│   └── usecase/usecase.dart               # UseCase<T, P>, NoParams
└── features/user/
    ├── data/
    │   ├── datasources/user_remote_data_source.dart
    │   ├── models/user_model.dart         # JSON <-> Model -> Entity
    │   └── repositories/user_repository_impl.dart
    ├── domain/
    │   ├── entities/user.dart
    │   ├── repositories/user_repository.dart   # abstract contract
    │   └── usecases/{get_users,get_user_by_id}.dart
    └── presentation/
        ├── cubit/{user_list_cubit,user_list_state}.dart
        └── pages/user_list_page.dart
```

Dependency rule: presentation -> domain <- data. Domain imports nothing from Flutter, Dio or JSON.

Flow: Page -> Cubit -> UseCase -> Repository (interface) -> RepositoryImpl -> RemoteDataSource -> ApiClient -> Dio

Run: copy `lib/` and `pubspec.yaml` into a Flutter project (or `flutter create .` inside this folder), then `flutter pub get && flutter run`.

To add a feature: copy `features/user`, rename, then register its classes in `core/di/injection.dart`.
