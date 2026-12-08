import 'dart:convert';
import 'dart:io';

import 'package:course_app/core/api/api_client.dart';
import 'package:course_app/core/api/api_exception.dart';
import 'package:course_app/features/courses/data/models/course_dto.dart';
import 'package:course_app/features/courses/domain/entities/course.dart';
import 'package:course_app/features/courses/domain/repositories/course_repository.dart';
import 'package:path_provider/path_provider.dart';

class HttpCourseRepository implements CourseRepository {
  HttpCourseRepository(
    this._client, {
    this.cacheFileName = 'courses_cache.json',
  });

  final ApiClient _client;
  final String cacheFileName;

  @override
  Future<CoursesPageResult> searchCourses({String query = ''}) async {
    try {
      final trimmed = query.trim();
      final decoded = trimmed.isEmpty
          ? await _client.getJson('/products', queryParameters: {'limit': '20'})
          : await _client.getJson(
              '/products/search',
              queryParameters: {'q': trimmed},
            );

      final rawList = decoded is Map<String, dynamic>
          ? decoded['products']
          : decoded;

      if (rawList is! List) {
        throw const BadResponseException('Course list missing in response');
      }

      final items = <Course>[
        for (final entry in rawList)
          if (entry is Map<String, dynamic>)
            CourseDto.fromJson(entry).toEntity()
          else
            throw const BadResponseException('Course item is not a JSON object'),
      ];

      if (trimmed.isEmpty) {
        await _writeCache(
          items.map((e) => CourseDto.fromEntity(e).toJson()).toList(),
        );
      }

      return CoursesPageResult(items: items, fromCache: false);
    } on NoConnectionException {
      final cached = await _readCache();
      if (cached != null) {
        return CoursesPageResult(items: cached, fromCache: true);
      }
      rethrow;
    }
  }

  Future<File> _cacheFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$cacheFileName');
  }

  Future<void> _writeCache(List<Map<String, dynamic>> jsonList) async {
    try {
      final file = await _cacheFile();
      await file.writeAsString(jsonEncode(jsonList));
    } on FileSystemException {
      // Cache write errors should not fail an already-succeeded network load.
    }
  }

  Future<List<Course>?> _readCache() async {
    try {
      final file = await _cacheFile();
      if (!await file.exists()) return null;
      final raw = await file.readAsString();
      final decoded = jsonDecode(raw);
      if (decoded is! List) return null;
      return <Course>[
        for (final item in decoded)
          if (item is Map<String, dynamic>)
            CourseDto.fromJson(item).toEntity(),
      ];
    } on Object {
      return null;
    }
  }
}
