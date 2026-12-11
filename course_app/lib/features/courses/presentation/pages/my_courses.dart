import 'package:course_app/common/widgets/loading.dart';
import 'package:course_app/features/courses/domain/entities/course_model.dart';
import 'package:course_app/features/courses/presentation/widgets/CourseList.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyCourses extends StatefulWidget {
  const MyCourses({super.key});

  @override
  State<MyCourses> createState() => _MyCoursesState();
}

class _MyCoursesState extends State<MyCourses> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _headBoard(context),

            Expanded(child: _courseLoad(context)),
          ],
        ),
      ),
    );
  }

  final items = [
    {"name": "name1", "subtitle": "name1"},
    {"name": "name1", "subtitle": "name1"},
    {"name": "name1", "subtitle": "name1"},
    {"name": "name1", "subtitle": "name1"},
    {"name": "name1", "subtitle": "name1"},
    {"name": "name1", "subtitle": "name1"},
    {"name": "1", "subtitle": "name1"},
  ];

  Widget _courseLoad(BuildContext context) {
    final course = context.watch<CourseModel>();
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Active course",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text("${course.items.length} courses", style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        course.loading || course.items.isEmpty
            ? Loading(load: () => context.read<CourseModel>().load())
            : Expanded(
              child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 16, 0, 0),
                  child: CourseList(courses: course.items),
                ),
            ),
      ],
    );
  }

  Widget _headBoard(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(0, 0, 0, 20),
        child: Stack(
          children: <Widget>[
            Container(
              alignment: Alignment.topLeft,
              child: Image(image: AssetImage("assets/image/head.png")),
            ),
            Container(
              alignment: Alignment.bottomCenter,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Hello username",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  Text(
                    "My courses",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
