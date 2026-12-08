import 'package:course_app/presentation/home/widgets/course_list.dart';
import 'package:flutter/material.dart';

import '../../../data/model/course.dart';
import 'CourseScope.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Course> course = [
      Course(
        title: "course 1",
        category: Category.programming,
        create_at: DateTime.now(),
        limit: 1,
        mode: false,
        topics: List.empty(),
      ),
    ];

    return CourseScope(
      courseList: course,
      child: Scaffold(body: CourseList(), appBar: AppBar(title: Text("Course List"),),),
    );
  }
}
