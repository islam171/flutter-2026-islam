import 'package:course_app/features/courses/presentation/widgets/CourseTile.dart';
import 'package:flutter/material.dart';

import '../../data/models/course.dart';

class CourseList extends StatelessWidget {
  const CourseList({super.key, required this.courses});

  final List<Course> courses;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: courses.length,
      itemBuilder: (context, index) {
        Course item = courses[index];
        return CourseTile(course: item, onTap: () {}, onFavorite: () {});
      },

      separatorBuilder: (BuildContext context, int index) {
        return SizedBox(height: 10, width: double.infinity);
      },
    );
  }
}
