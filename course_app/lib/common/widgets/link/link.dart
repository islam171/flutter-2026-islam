import 'package:course_app/core/configs/theme/app_colors.dart';
import 'package:flutter/material.dart';

class Link extends StatelessWidget {
  const Link({super.key, required this.title, required this.onPress});

  final String title;
  final VoidCallback onPress;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Text(title, style: TextStyle(color: AppColors.primary)),
      onTap: onPress,
    );
  }
}
