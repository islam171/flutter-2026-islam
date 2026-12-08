import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BasicAppButton extends StatelessWidget {
  final VoidCallback onPress;
  final String title;
  final double? height;

  const BasicAppButton({
    super.key,
    required this.onPress,
    required this.height,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPress,
      style: ElevatedButton.styleFrom(
        minimumSize: Size.fromHeight(height ?? 80),
      ),
      child: Text(title, style: TextStyle(color: Colors.white),),
    );
  }
}
