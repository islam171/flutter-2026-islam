import 'package:course_app/core/api/api_exception.dart';
import 'package:course_app/features/courses/domain/entities/course.dart';
import 'package:course_app/features/courses/domain/entities/instructor.dart';
import 'package:course_app/features/courses/domain/repositories/course_repository.dart';

class FakeCourseRepository implements CourseRepository {
  FakeCourseRepository({
    this.shouldFail = false,
    this.delay = Duration.zero,
  });

  bool shouldFail;
  final Duration delay;

  static final List<Course> _seed = <Course>[
    Course(
      id: 1,
      title: 'Flutter Architecture & State Management',
      description:
          'Build resilient mobile clients with ChangeNotifier, sealed exceptions, and repository seams.',
      urlImage: 'https://picsum.photos/seed/flutter1/400/240',
      createdAt: DateTime.utc(2026, 2, 10),
      instructor: const Instructor(
        name: 'Dr. Amina Kassymova',
        email: 'amina.kassymova@university.edu',
        websiteUrl: 'https://flutter.dev',
      ),
      price: 0.0,
      lessonsCount: 14,
    ),
    Course(
      id: 2,
      title: 'RESTful APIs & Resilient Networking',
      description:
          'Design timeout-safe clients, offline document caches, and deterministic integration tests.',
      urlImage: 'https://picsum.photos/seed/api2/400/240',
      createdAt: DateTime.utc(2026, 3, 15),
      instructor: const Instructor(
        name: 'Timur Suleimenov',
        email: 't.suleimenov@university.edu',
        websiteUrl: 'https://dart.dev',
      ),
      price: 29.99,
      lessonsCount: 18,
    ),
    Course(
      id: 3,
      title: 'Relational Databases & Query Tuning',
      description:
          'Master indexing, window functions, and schema normalization for high-throughput apps.',
      urlImage: 'https://picsum.photos/seed/db3/400/240',
      createdAt: DateTime.utc(2026, 4, 2),
      instructor: const Instructor(
        name: 'Dana Nurlan',
        email: 'dana.nurlan@university.edu',
        websiteUrl: 'https://www.postgresql.org',
      ),
      price: 19.50,
      lessonsCount: 12,
    ),
  ];

  @override
  Future<CoursesPageResult> searchCourses({String query = ''}) async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (shouldFail) {
      throw const NoConnectionException();
    }
    final q = query.trim().toLowerCase();
    final filtered = q.isEmpty
        ? _seed
        : _seed
            .where(
              (c) =>
                  c.title.toLowerCase().contains(q) ||
                  c.description.toLowerCase().contains(q),
            )
            .toList();
    return CoursesPageResult(items: filtered, fromCache: false);
  }
}
