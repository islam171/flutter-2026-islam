import 'package:flutter/cupertino.dart';

import '../../../data/model/course.dart';

class CourseScope extends InheritedWidget {
  CourseScope({super.key, required this.courseList, required super.child});

  final List<Course> courseList;

  static CourseScope of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CourseScope>()!;

  @override
  bool updateShouldNotify(CourseScope oldWidget) {
    return oldWidget.courseList != courseList;
  }
}
