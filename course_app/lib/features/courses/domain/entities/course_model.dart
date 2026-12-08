import 'package:course_app/core/network/api_exception.dart';
import 'package:course_app/features/courses/data/repository/course_repository_impl.dart';
import 'package:flutter/widgets.dart';

import '../../data/models/course.dart';

class CourseModel extends ChangeNotifier {
  CourseModel(this._repo);

  final CourseRepositoryImpl _repo;
  List<Course> items = const [];
  ApiException? error;
  bool loading = false;

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      items = (await _repo.getAll()).cast<Course>();
    } on ApiException catch (e) {
      error = e;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> create(Course draft) async {
    try{
      final res = await _repo.create(draft);
      items = [res, ...items];
      notifyListeners();
    } on ApiException catch (e){
      throw ApiException;
    }
  }
}
