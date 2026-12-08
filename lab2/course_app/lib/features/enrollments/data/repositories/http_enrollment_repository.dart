import 'package:course_app/core/api/api_client.dart';
import 'package:course_app/core/api/api_exception.dart';
import 'package:course_app/features/enrollments/domain/entities/enrollment.dart';
import 'package:course_app/features/enrollments/domain/repositories/enrollment_repository.dart';

class HttpEnrollmentRepository implements EnrollmentRepository {
  HttpEnrollmentRepository(
    this._client, {
    required this.collectionHost,
    this.resourcePath = '/api/v1/enrollments',
  });

  final ApiClient _client;
  final String collectionHost;
  final String resourcePath;

  Map<String, dynamic> _toJson(Enrollment e) => <String, dynamic>{
        'courseTitle': e.courseTitle,
        'targetDate': e.targetDate.toIso8601String(),
        'status': e.status,
        'progressPercent': e.progressPercent,
        'notes': e.notes,
      };

  Enrollment _fromJson(Map<String, dynamic> json) {
    try {
      final id = json['id'].toString();
      final title = json['courseTitle'] as String;
      final dateStr = json['targetDate'] as String;
      final parsedDate = DateTime.tryParse(dateStr);
      if (parsedDate == null) {
        throw const FormatException('Invalid targetDate');
      }
      final status = json['status'] as String;
      final progress = ((json['progressPercent'] as num?) ?? 0).toInt();
      final notes = (json['notes'] ?? '') as String;

      return Enrollment(
        id: id,
        courseTitle: title,
        targetDate: parsedDate,
        status: status,
        progressPercent: progress,
        notes: notes,
      );
    } on TypeError catch (e) {
      throw BadResponseException('Enrollment cast failed: $e');
    } on FormatException catch (e) {
      throw BadResponseException('Enrollment date failed: $e');
    }
  }

  @override
  Future<List<Enrollment>> getAll() async {
    final decoded = await _client.getJson(
      resourcePath,
      overrideHost: collectionHost,
    );
    if (decoded is! List) {
      throw const BadResponseException('Expected list of enrollments');
    }
    return <Enrollment>[
      for (final item in decoded)
        if (item is Map<String, dynamic>)
          _fromJson(item)
        else
          throw const BadResponseException('Enrollment entry is not an object'),
    ];
  }

  @override
  Future<Enrollment> getById(String id) async {
    final decoded = await _client.getJson(
      '$resourcePath/$id',
      overrideHost: collectionHost,
    );
    if (decoded is! Map<String, dynamic>) {
      throw const BadResponseException('Expected enrollment object');
    }
    return _fromJson(decoded);
  }

  @override
  Future<Enrollment> create(Enrollment draft) async {
    final decoded = await _client.postJson(
      resourcePath,
      _toJson(draft),
      overrideHost: collectionHost,
      acceptedStatuses: const {200, 201},
    );
    if (decoded is! Map<String, dynamic>) {
      throw const BadResponseException('Invalid created enrollment response');
    }
    return _fromJson(decoded);
  }

  @override
  Future<Enrollment> update(Enrollment item) async {
    final decoded = await _client.putJson(
      '$resourcePath/${item.id}',
      _toJson(item),
      overrideHost: collectionHost,
      acceptedStatuses: const {200},
    );
    if (decoded is! Map<String, dynamic>) {
      throw const BadResponseException('Invalid updated enrollment response');
    }
    return _fromJson(decoded);
  }

  @override
  Future<void> delete(String id) async {
    await _client.deletePath(
      '$resourcePath/$id',
      overrideHost: collectionHost,
      acceptedStatuses: const {200, 204},
    );
  }
}
