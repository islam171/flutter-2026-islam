import 'package:course_app/core/api/api_client.dart';
import 'package:course_app/core/env.dart';
import 'package:course_app/core/storage/secure_store.dart';
import 'package:course_app/features/auth_settings/about_screen.dart';
import 'package:course_app/features/auth_settings/auth_notifier.dart';
import 'package:course_app/features/auth_settings/login_screen.dart';
import 'package:course_app/features/auth_settings/settings_notifier.dart';
import 'package:course_app/features/auth_settings/settings_screen.dart';
import 'package:course_app/features/courses/data/repositories/fake_course_repository.dart';
import 'package:course_app/features/courses/data/repositories/http_course_repository.dart';
import 'package:course_app/features/courses/domain/entities/course.dart';
import 'package:course_app/features/courses/domain/repositories/course_repository.dart';
import 'package:course_app/features/courses/presentation/course_detail_screen.dart';
import 'package:course_app/features/courses/presentation/courses_notifier.dart';
import 'package:course_app/features/courses/presentation/courses_screen.dart';
import 'package:course_app/features/enrollments/data/repositories/fake_enrollment_repository.dart';
import 'package:course_app/features/enrollments/data/repositories/http_enrollment_repository.dart';
import 'package:course_app/features/enrollments/domain/repositories/enrollment_repository.dart';
import 'package:course_app/features/enrollments/presentation/enrollments_notifier.dart';
import 'package:course_app/features/enrollments/presentation/enrollments_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final secureStore = FlutterSecureStore(const FlutterSecureStorage());
  final existingToken = await secureStore.readToken();

  final httpClient = http.Client();
  final apiClient = ApiClient(
    httpClient,
    host: Env.catalogueHost,
    store: secureStore,
  );

  final CourseRepository courseRepository = Env.useFakes
      ? FakeCourseRepository()
      : HttpCourseRepository(apiClient);

  final EnrollmentRepository enrollmentRepository = Env.useFakes
      ? FakeEnrollmentRepository()
      : HttpEnrollmentRepository(
          apiClient,
          collectionHost: Env.collectionHost,
          resourcePath: '${Env.collectionBasePath}/enrollments',
        );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthNotifier(secureStore, initialToken: existingToken),
        ),
        ChangeNotifierProvider(
          create: (_) => SettingsNotifier.fromPrefs(prefs),
        ),
        ChangeNotifierProvider(
          create: (_) => CoursesNotifier(courseRepository)..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => EnrollmentsNotifier(enrollmentRepository)..load(),
        ),
      ],
      child: const CourseApp(),
    ),
  );
}

class CourseApp extends StatelessWidget {
  const CourseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.select<SettingsNotifier, bool>((s) => s.darkMode);
    final isSignedIn = context.select<AuthNotifier, bool>((a) => a.isSignedIn);

    return MaterialApp(
      title: 'Course App',
      debugShowCheckedModeBanner: false,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.indigo,
      ),
      onGenerateRoute: (settings) {
        if (settings.name == CourseDetailScreen.routeName) {
          final course = settings.arguments! as Course;
          return MaterialPageRoute<void>(
            builder: (_) => CourseDetailScreen(course: course),
          );
        }
        if (settings.name == AboutScreen.routeName) {
          return MaterialPageRoute<void>(
            builder: (_) => const AboutScreen(),
          );
        }
        return null;
      },
      home: isSignedIn ? const HomeShell() : const LoginScreen(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    // select rebuilds only the badge counter when count changes, not when loading toggles.
    final collectionCount =
        context.select<EnrollmentsNotifier, int>((n) => n.count);

    const pages = <Widget>[
      CoursesScreen(),
      EnrollmentsScreen(),
      SettingsScreen(),
    ];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.school_outlined),
            label: 'Catalogue',
          ),
          NavigationDestination(
            icon: Badge(
              label: Text('$collectionCount'),
              child: const Icon(Icons.bookmarks_outlined),
            ),
            label: 'My Collection',
          ),
          const NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
