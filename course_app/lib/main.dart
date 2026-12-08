import 'package:course_app/core/configs/theme/app_theme.dart';
import 'package:course_app/core/network/api_client.dart';
import 'package:course_app/features/courses/data/repository/course_repository_impl.dart';
import 'package:course_app/features/courses/domain/entities/course_model.dart';
import 'package:course_app/presentation/into/pages/get_started.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

Future<void> main() async {
  final storage = FlutterSecureStorage();
  final api = ApiClient(
    http.Client(),
    host: "host",
    storage: storage,
  );
  final CourseRepositoryImpl courseRepositoryImpl = CourseRepositoryImpl(api);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CourseModel(courseRepositoryImpl),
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
