import 'package:course_app/core/network/api_exception.dart';

class Course {
  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.urlImage,
    required this.createdAt,
  });

  final int id;
  final String title;
  final String description;
  final DateTime createdAt;
  final String urlImage;

  factory Course.fromJson(Map<String, dynamic?> json) {
    try {
      return Course(
        id: int.parse(json['id'].toString()),
        title: json['title'] as String,
        description: json['description'] as String,
        urlImage: json['imageUrl'] as String,
        createdAt: DateTime.parse(json['createdAt']),
      );
    } on Exception {
      throw BadResponseException("");
    }
  }

  Course toEntity() {
    return Course(
      id: id,
      title: title,
      description: description,
      createdAt: createdAt,
      urlImage: urlImage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'createdAt': createdAt,
      'urlImage': urlImage,
    };
  }

  Course copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? createdAt,
    String? urlImage,
  }) => Course(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    urlImage: urlImage ?? this.urlImage,
    createdAt: createdAt ?? this.createdAt,
  );

  String get titleOne => "$title + 1";
}
