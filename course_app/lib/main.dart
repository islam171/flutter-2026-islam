import 'package:course_app/core/configs/theme/app_theme.dart';
import 'package:course_app/core/network/api_client.dart';
import 'package:course_app/features/auth/data/repository/fake_repository_auth.dart';
import 'package:course_app/features/auth/domain/entities/user_model.dart';
import 'package:course_app/features/settings/domain/entities/settings_model.dart';
import 'package:course_app/features/splash/presentation/get_started.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'features/countries/data/repository/country_repository_impl.dart';
import 'features/countries/domain/entities/country_model.dart';

Future<void> main() async {

  // debugPaintSizeEnabled = true;
  final storage = FlutterSecureStorage();
  final api = ApiClient(
    http.Client(),
    host: "api.restcountries.com",
    storage: storage,
  );
  final CountryRepositoryImpl countryRepositoryImpl = CountryRepositoryImpl(api);
  // final AuthRepositoryImpl authRepositoryImpl = AuthRepositoryImpl(api);
  final FakeAuthRepositoryImpl authRepositoryImpl = FakeAuthRepositoryImpl(fail: false);
  final prefs = await SharedPreferences.getInstance();


  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CountryModel(countryRepositoryImpl)..load(null),
        ),
        ChangeNotifierProvider(
          create: (_) => UserModel(authRepositoryImpl, storage: storage),
        ),
        ChangeNotifierProvider(create: (_) => SettingsModel.fromPrefs(prefs)),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
  final darkMode = context.select<SettingsModel, bool>((s) => s.darkMode);
    return MaterialApp(
      title: "App",
      theme: darkMode ? AppTheme.darkTheme : AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const GetStarted(),
    );
  }
}
