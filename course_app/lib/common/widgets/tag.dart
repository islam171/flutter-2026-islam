import 'package:flutter/material.dart';

import '../../core/configs/theme/app_colors.dart';

class Tag extends StatelessWidget {
  const Tag({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 4, 16, 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.secondaryContainer,
      ),
      child: Text("UNT 2026"),
    );
  }
}

