import 'package:course_app/core/api/api_exception.dart';
import 'package:course_app/features/courses/data/models/instructor_dto.dart';
import 'package:course_app/features/courses/domain/entities/course.dart';

class CourseDto {
  const CourseDto({
    required this.id,
    required this.title,
    required this.description,
    required this.urlImage,
    required this.createdAt,
    required this.instructor,
    required this.price,
    required this.lessonsCount,
  });

  final int id;
  final String title;
  final String description;
  final String urlImage;
  final DateTime createdAt;
  final InstructorDto instructor;
  final double price;
  final int lessonsCount;

  factory CourseDto.fromJson(Map<String, dynamic> json) {
    try {
      final rawId = json['id'] as num;
      final title = json['title'] as String;
      final description = json['description'] as String;
      final urlImage =
          (json['imageUrl'] ?? json['urlImage'] ?? json['thumbnail']) as String;
      final createdAtRaw =
          (json['createdAt'] ?? '2026-01-01T00:00:00.000Z') as String;
      final parsedDate = DateTime.tryParse(createdAtRaw);
      if (parsedDate == null) {
        throw const FormatException('Invalid createdAt date');
      }
      final rawPrice = (json['price'] as num?)?.toDouble() ?? 0.0;
      final rawLessons = (json['lessonsCount'] as num?)?.toInt() ?? 10;

      final instructorMap = json['instructor'] is Map<String, dynamic>
          ? json['instructor'] as Map<String, dynamic>
          : <String, dynamic>{
              'name': (json['brand'] ?? 'Course Staff') as String,
              'email': 'courses@example.edu',
              'websiteUrl': 'https://example.edu',
            };

      return CourseDto(
        id: rawId.toInt(),
        title: title,
        description: description,
        urlImage: urlImage,
        createdAt: parsedDate,
        instructor: InstructorDto.fromJson(instructorMap),
        price: rawPrice,
        lessonsCount: rawLessons,
      );
    } on TypeError catch (e) {
      throw BadResponseException('Course decode error: $e');
    } on FormatException catch (e) {
      throw BadResponseException('Course date/format error: $e');
    }
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'title': title,
        'description': description,
        'imageUrl': urlImage,
        'createdAt': createdAt.toIso8601String(),
        'instructor': instructor.toJson(),
        'price': price,
        'lessonsCount': lessonsCount,
      };

  factory CourseDto.fromEntity(Course entity) => CourseDto(
        id: entity.id,
        title: entity.title,
        description: entity.description,
        urlImage: entity.urlImage,
        createdAt: entity.createdAt,
        instructor: InstructorDto.fromEntity(entity.instructor),
        price: entity.price,
        lessonsCount: entity.lessonsCount,
      );

  Course toEntity() => Course(
        id: id,
        title: title,
        description: description,
        urlImage: urlImage,
        createdAt: createdAt,
        instructor: instructor.toEntity(),
        price: price,
        lessonsCount: lessonsCount,
      );
}
