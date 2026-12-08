import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/configs/assets/app_vector.dart';
import '../../../core/configs/theme/app_colors.dart';

class LinkButton extends StatelessWidget {

  final VoidCallback onPress;
  final String title;
  final double? height;
  final String icon;

  const LinkButton({super.key, required this.onPress,
    required this.height,
    required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPress,
      style: ElevatedButton.styleFrom(
          minimumSize: Size.fromHeight(height ?? 50),
          backgroundColor: AppColors.lightGray,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
          )
      ),
      child: Row(
        spacing: 20,
        children: [
          SizedBox(
            height: 20,
            width: 20,
            child: SvgPicture.asset(icon),
          ),
          Text(title, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.normal)),
        ],
      ),
    );
  }
}
