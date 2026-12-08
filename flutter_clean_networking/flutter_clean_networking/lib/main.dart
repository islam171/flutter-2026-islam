import 'package:flutter/material.dart';

import 'core/di/injection.dart';
import 'features/user/presentation/pages/user_list_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Clean Networking',
        theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
        home: const UserListPage(),
      );
}
