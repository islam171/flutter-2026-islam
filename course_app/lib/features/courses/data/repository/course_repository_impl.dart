import 'dart:convert';

import 'package:course_app/core/network/api_client.dart';
import 'package:course_app/core/network/api_exception.dart';
import 'package:course_app/features/courses/domain/repository/course_repository.dart';

import '../models/course.dart';

class CourseRepositoryImpl extends CourseRepository {
  CourseRepositoryImpl(this._client, {this.host = ''});

  final ApiClient _client;
  String host;

  @override
  Future<List<Course>> getAll() async {
    final res = await _client.get('/Course');
    final map = _client.decode(res) as List;
    return [for (final e in map) Course.fromJson(e as Map<String, dynamic>)];
  }

  @override
  Future<Course> create(Course draft) async {
    Uri uri = Uri.http(host, '/Course');
    final res = await _client.post(uri, body: jsonEncode(draft.toJson()));
    if (res.statusCode != 200) {
      throw BadResponseException('course: expected 201, got ${res.statusCode}');
    }
    return Course.fromJson(_client.decode(res) as Map<String, dynamic>);
  }

  @override
  Future<Course> getById(int id) async {
    final res = await _client.get('Course/$id');
    if (res.statusCode != 200) {
      throw BadResponseException('course: expected 201, got ${res.statusCode}');
    }
    return Course.fromJson(_client.decode(res) as Map<String, dynamic>);
  }

  @override
  void delete() {
    // TODO: implement delete
  }

  @override
  void update() {
    // TODO: implement update
  }
}
