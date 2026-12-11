import 'package:course_app/core/configs/theme/app_colors.dart';
import 'package:course_app/features/courses/presentation/pages/course_detail.dart';
import 'package:flutter/material.dart';

import '../../data/models/course.dart';

class CourseTile extends StatelessWidget {
  const CourseTile({
    super.key,
    required this.course,
    required this.onTap,
    required this.onFavorite,
  });

  final Course course;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(course.title, style: Theme.of(context).textTheme.titleMedium),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => CourseDetailPage(course: course)),
      ),
      leading: CircleAvatar(child: Image.network(course.urlImage)),
      subtitle: Text(course.category.label),
      trailing: Text("72%", style: Theme.of(context).textTheme.bodySmall),
      contentPadding: EdgeInsets.all(10),
      tileColor: AppColors.white,

    );
  }
}
