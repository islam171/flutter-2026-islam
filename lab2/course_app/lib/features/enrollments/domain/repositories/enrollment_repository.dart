import 'package:course_app/features/enrollments/domain/entities/enrollment.dart';

abstract interface class EnrollmentRepository {
  Future<List<Enrollment>> getAll();
  Future<Enrollment> getById(String id);
  Future<Enrollment> create(Enrollment draft);
  Future<Enrollment> update(Enrollment item);
  Future<void> delete(String id);
}
