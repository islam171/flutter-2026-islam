import 'package:course_app/presentation/home/pages/CourseScope.dart';
import 'package:flutter/material.dart';

import '../../../data/model/course.dart';

class CourseList extends StatefulWidget {
  const CourseList({super.key});

  @override
  State<CourseList> createState() => _CourseListState();
}

class _CourseListState extends State<CourseList> {
  @override
  Widget build(BuildContext context) {
    List<Course> courseList = context
        .dependOnInheritedWidgetOfExactType<CourseScope>()!
        .courseList;
    debugPrint("${courseList.length}" as String?);

    return ListView.builder(
      itemBuilder: (context, index) {
        return ListTile(title: Text(courseList[index].title));
      },
      itemCount: courseList.length,
    );
  }
}
