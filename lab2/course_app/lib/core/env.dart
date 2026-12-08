import 'package:flutter/foundation.dart';

class Env {
  const Env._();

  static const String name = String.fromEnvironment('ENV', defaultValue: 'dev');
  static const String catalogueHost = String.fromEnvironment(
    'CATALOGUE_HOST',
    defaultValue: 'dummyjson.com',
  );
  static const String collectionHost = String.fromEnvironment(
    'COLLECTION_HOST',
    defaultValue: 'mockapi.io',
  );
  static const String collectionBasePath = String.fromEnvironment(
    'COLLECTION_BASE_PATH',
    defaultValue: '/api/v1',
  );
  static const bool useFakes = bool.fromEnvironment(
    'USE_FAKES',
    defaultValue: false,
  );

  static bool get allowDebugHostOverride => kDebugMode;
}
