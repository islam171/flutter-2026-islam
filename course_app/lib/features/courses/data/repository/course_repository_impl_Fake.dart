import 'package:course_app/core/network/api_exception.dart';
import 'package:course_app/features/courses/data/models/category.dart';
import 'package:course_app/features/courses/domain/repository/course_repository.dart';

import '../models/course.dart';

class FakeCourseRepository implements CourseRepository {
  FakeCourseRepository({this.fail = false});

  final bool fail;

  @override
  Future<List<Course>> getAll() async => fail
      ? throw NoConnectionException()
      : [
          Course(
            id: 1,
            title: "Islam",
            description: "",
            createdAt: DateTime.now(),
            urlImage: "",
            category: Category.programming,
            limit: 1,
            favorite: false,
            mode: false,
            topics: [],
          ),
        ];

  @override
  Future<Course> create(Course draft) {
    // TODO: implement create
    throw UnimplementedError();
  }

  @override
  void delete() {
    // TODO: implement delete
  }

  @override
  Future<Course> getById(int id) {
    // TODO: implement getById
    throw UnimplementedError();
  }

  @override
  void update() {
    // TODO: implement update
  }
}
