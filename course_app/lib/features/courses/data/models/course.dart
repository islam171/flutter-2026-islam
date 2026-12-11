import 'dart:convert';

import 'package:course_app/core/network/api_exception.dart';
import 'package:course_app/features/courses/data/models/category.dart';

class Course {
  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.urlImage,
    required this.createdAt,
    required this.category,
    required this.limit,
    required this.favorite,
    required this.mode,
    required this.topics
  });

  final int id;
  final String title;
  final String description;
  final DateTime createdAt;
  final String urlImage;
  final Category category;
  final int limit;
  final bool favorite;
  final bool mode;
  final List<String> topics;

  factory Course.fromJson(Map<String, dynamic> json) {
    
    try {
      return Course(
        id: int.parse(json['id'].toString()),
        title: json['title'] as String,
        description: json['description'] as String,
        urlImage: json['imageUrl'] as String,
        createdAt: DateTime.parse(json['createdAt']),
        category: Category.values.asNameMap()[json['Category']] ?? Category.unt,
        limit: json['limit'],
        favorite: json['favorite'],
        mode: json['mode'],
        topics: List<String>.from(json['topics'])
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
      category: category,
      limit: limit,
      favorite: favorite,
      mode: mode,
      topics: topics
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'createdAt': createdAt,
      'urlImage': urlImage,
      'category': category,
      'limit': limit,
      'favorite': favorite,
      'mode': mode,
      'topics': topics
    };
  }

  Course copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? createdAt,
    String? urlImage,
    int? limit,
    bool? mode,
    bool? favorite,
    Category? category,
    List<String>? topics
  }) => Course(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    urlImage: urlImage ?? this.urlImage,
    createdAt: createdAt ?? this.createdAt,
    mode: mode ?? this.mode,
    limit: limit ?? this.limit,
    favorite: favorite ?? this.favorite,
    category: category ?? this.category,
    topics: topics ?? this.topics
  );

  String get titleOne => "$title + 1";
}
