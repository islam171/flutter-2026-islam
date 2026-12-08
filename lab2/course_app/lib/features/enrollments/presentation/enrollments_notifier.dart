import 'package:course_app/core/api/api_exception.dart';
import 'package:course_app/features/enrollments/domain/entities/enrollment.dart';
import 'package:course_app/features/enrollments/domain/repositories/enrollment_repository.dart';
import 'package:flutter/foundation.dart';

class EnrollmentsNotifier extends ChangeNotifier {
  EnrollmentsNotifier(this._repository);

  final EnrollmentRepository _repository;

  bool loading = false;
  ApiException? error;
  List<Enrollment> items = const [];

  int get count => items.length;

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      items = await _repository.getAll();
    } on ApiException catch (e) {
      error = e;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<Enrollment> addEnrollment(Enrollment draft) async {
    final created = await _repository.create(draft);
    items = <Enrollment>[created, ...items];
    notifyListeners();
    return created;
  }

  Future<Enrollment> editEnrollment(Enrollment updated) async {
    final saved = await _repository.update(updated);
    items = <Enrollment>[
      for (final e in items) if (e.id == saved.id) saved else e,
    ];
    notifyListeners();
    return saved;
  }

  Future<void> removeEnrollment(String id) async {
    await _repository.delete(id);
    items = items.where((e) => e.id != id).toList();
    notifyListeners();
  }
}
