import 'package:course_app/features/courses/domain/entities/course.dart';

class CoursesPageResult {
  const CoursesPageResult({
    required this.items,
    required this.fromCache,
  });

  final List<Course> items;
  final bool fromCache;
}

abstract interface class CourseRepository {
  Future<CoursesPageResult> searchCourses({String query = ''});
}
