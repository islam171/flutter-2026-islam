import 'package:course_app/features/courses/domain/entities/instructor.dart';

class InstructorDto {
  const InstructorDto({
    required this.name,
    required this.email,
    this.websiteUrl,
  });

  final String name;
  final String email;
  final String? websiteUrl;

  factory InstructorDto.fromJson(Map<String, dynamic> json) {
    final name = json['name'] as String;
    final email = json['email'] as String;
    final websiteUrl = json['websiteUrl'] as String?;
    return InstructorDto(
      name: name,
      email: email,
      websiteUrl: websiteUrl,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'name': name,
        'email': email,
        if (websiteUrl != null) 'websiteUrl': websiteUrl,
      };

  factory InstructorDto.fromEntity(Instructor entity) => InstructorDto(
        name: entity.name,
        email: entity.email,
        websiteUrl: entity.websiteUrl,
      );

  Instructor toEntity() => Instructor(
        name: name,
        email: email,
        websiteUrl: websiteUrl,
      );
}
