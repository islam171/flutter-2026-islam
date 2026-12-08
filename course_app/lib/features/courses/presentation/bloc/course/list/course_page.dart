import 'dart:math';
import 'dart:developer' as develop;
import 'package:flutter/material.dart';
import '../../../../data/models/course.dart';

class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  bool isLoading = true;
  String? error;

  List<Course> courses = [];

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  Future<void> loadUsers() async {

  }

  @override
  Widget build(BuildContext context) {
    
    develop.log("message", name: 'api');
    
    return Scaffold(
      appBar: AppBar(title: Text("Courses")),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (error != null) {
      return Center(child: Text(error!));
    }

    return ListView.builder(
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return ListTile(
          title: Text(course.title),
          subtitle: Text(course.description),
        );
      },
    );
  }
}
