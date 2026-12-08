import 'package:course_app/core/api/api_exception.dart';
import 'package:course_app/features/courses/domain/entities/course.dart';
import 'package:course_app/features/courses/domain/repositories/course_repository.dart';
import 'package:flutter/foundation.dart';

class CoursesNotifier extends ChangeNotifier {
  CoursesNotifier(this._repository);

  final CourseRepository _repository;

  bool loading = false;
  ApiException? error;
  List<Course> items = const [];
  bool isOfflineStale = false;
  String _query = '';

  String get query => _query;

  Future<void> load({String? searchQuery}) async {
    if (searchQuery != null) {
      _query = searchQuery;
    }
    loading = true;
    error = null;
    isOfflineStale = false;
    notifyListeners();

    try {
      final result = await _repository.searchCourses(query: _query);
      items = result.items;
      isOfflineStale = result.fromCache;
    } on ApiException catch (e) {
      error = e;
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
