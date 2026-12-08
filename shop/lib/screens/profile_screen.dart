import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(backgroundImage: AssetImage('assets/Gojo.jpg'), radius: 70,),
              SizedBox(width: 30,),
              Text("Islam", style: Theme.of(context).textTheme.titleMedium,),
            ],
          ),

        ],
      ),
    );
  }
}
