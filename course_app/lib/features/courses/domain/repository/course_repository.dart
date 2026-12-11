import '../../data/models/course.dart';

abstract class CourseRepository {
  Future<List<Course>> getAll();

  Future<Course> getById(int id);

  Future<Course> create(Course draft);

  void delete();

  void update();
}

