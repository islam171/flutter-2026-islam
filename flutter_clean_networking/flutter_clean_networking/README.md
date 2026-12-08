# Flutter clean networking structure (package:http)

```
lib/
├── main.dart
├── core/
│   ├── di/injection.dart                  # get_it wiring
│   ├── error/
│   │   ├── exceptions.dart                # thrown in data layer
│   │   └── failures.dart                  # returned to domain/presentation
│   ├── network/
│   │   ├── api_client.dart                # http wrapper: URLs, JSON, timeout, error mapping
│   │   ├── api_endpoints.dart
│   │   ├── auth_http_client.dart          # decorator: adds Bearer token
│   │   ├── logging_http_client.dart       # decorator: debug logging
│   │   └── http_client_factory.dart       # Auth( Logging( http.Client ) )
│   ├── result/result.dart                 # Success / Err + guard()
│   └── usecase/usecase.dart               # UseCase<T, P>, NoParams
└── features/user/
    ├── data/
    │   ├── datasources/user_remote_data_source.dart
    │   ├── models/user_model.dart
    │   └── repositories/user_repository_impl.dart
    ├── domain/
    │   ├── entities/user.dart
    │   ├── repositories/user_repository.dart
    │   └── usecases/{get_users,get_user_by_id}.dart
    └── presentation/
        ├── cubit/{user_list_cubit,user_list_state}.dart
        └── pages/user_list_page.dart
```

Dependency rule: presentation -> domain <- data.

Flow: Page -> Cubit -> UseCase -> Repository (interface) -> RepositoryImpl -> RemoteDataSource -> ApiClient -> http.Client

Run: copy `lib/` and `pubspec.yaml` into a Flutter project, then `flutter pub get && flutter run`.
