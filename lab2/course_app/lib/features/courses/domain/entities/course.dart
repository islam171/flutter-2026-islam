import 'package:course_app/features/courses/domain/entities/instructor.dart';

class Course {
  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.urlImage,
    required this.createdAt,
    required this.instructor,
    this.price = 0.0,
    this.lessonsCount = 1,
  });

  final int id;
  final String title;
  final String description;
  final String urlImage;
  final DateTime createdAt;
  final Instructor instructor;
  final double price;
  final int lessonsCount;

  String get formattedPrice =>
      price <= 0 ? 'Free' : '\$${price.toStringAsFixed(2)}';

  Course copyWith({
    int? id,
    String? title,
    String? description,
    String? urlImage,
    DateTime? createdAt,
    Instructor? instructor,
    double? price,
    int? lessonsCount,
  }) {
    return Course(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      urlImage: urlImage ?? this.urlImage,
      createdAt: createdAt ?? this.createdAt,
      instructor: instructor ?? this.instructor,
      price: price ?? this.price,
      lessonsCount: lessonsCount ?? this.lessonsCount,
    );
  }
}
