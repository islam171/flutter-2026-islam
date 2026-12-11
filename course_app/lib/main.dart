import 'package:course_app/core/configs/theme/app_theme.dart';
import 'package:course_app/core/network/api_client.dart';
import 'package:course_app/features/auth/domain/entities/user_model.dart';
import 'package:course_app/features/courses/data/repository/course_repository_impl.dart';
import 'package:course_app/features/courses/domain/entities/course_model.dart';
import 'package:course_app/features/splash/presentation/get_started.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'features/auth/data/repository/auth_repository_impl.dart';

Future<void> main() async {
  final storage = FlutterSecureStorage();
  final api = ApiClient(
    http.Client(),
    host: "63089f0046372013f5822251.mockapi.io",
    storage: storage,
  );
  final CourseRepositoryImpl courseRepositoryImpl = CourseRepositoryImpl(api);
  final AuthRepositoryImpl authRepositoryImpl = AuthRepositoryImpl(api);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CourseModel(courseRepositoryImpl)..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => UserModel(authRepositoryImpl, storage: storage),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "App",
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const GetStarted(),

    );
  }
}
