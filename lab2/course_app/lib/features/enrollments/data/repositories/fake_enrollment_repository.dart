import 'package:course_app/core/api/api_exception.dart';
import 'package:course_app/features/enrollments/domain/entities/enrollment.dart';
import 'package:course_app/features/enrollments/domain/repositories/enrollment_repository.dart';

class FakeEnrollmentRepository implements EnrollmentRepository {
  FakeEnrollmentRepository({this.shouldFail = false});

  bool shouldFail;
  int _nextId = 3;

  final List<Enrollment> _items = <Enrollment>[
    Enrollment(
      id: '1',
      courseTitle: 'Flutter Architecture & State Management',
      targetDate: DateTime.utc(2026, 12, 20),
      status: 'In Progress',
      progressPercent: 65,
      notes: 'Finish widget tests and release checklist.',
    ),
    Enrollment(
      id: '2',
      courseTitle: 'Relational Databases & Query Tuning',
      targetDate: DateTime.utc(2027, 1, 15),
      status: 'Planned',
      progressPercent: 10,
      notes: 'Review recursive CTEs.',
    ),
  ];

  @override
  Future<List<Enrollment>> getAll() async {
    if (shouldFail) throw const NoConnectionException();
    return List<Enrollment>.unmodifiable(_items);
  }

  @override
  Future<Enrollment> getById(String id) async {
    if (shouldFail) throw const NoConnectionException();
    return _items.firstWhere(
      (e) => e.id == id,
      orElse: () => throw const NotFoundException(),
    );
  }

  @override
  Future<Enrollment> create(Enrollment draft) async {
    if (shouldFail) throw const NoConnectionException();
    final created = draft.copyWith(id: '${_nextId++}');
    _items.insert(0, created);
    return created;
  }

  @override
  Future<Enrollment> update(Enrollment item) async {
    if (shouldFail) throw const NoConnectionException();
    final idx = _items.indexWhere((e) => e.id == item.id);
    if (idx == -1) throw const NotFoundException();
    _items[idx] = item;
    return item;
  }

  @override
  Future<void> delete(String id) async {
    if (shouldFail) throw const NoConnectionException();
    _items.removeWhere((e) => e.id == id);
  }
}
