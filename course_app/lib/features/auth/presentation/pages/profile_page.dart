import 'package:course_app/core/configs/theme/app_colors.dart';
import 'package:course_app/features/auth/data/models/user.dart';
import 'package:course_app/features/auth/domain/entities/user_model.dart';
import 'package:course_app/features/settings/presentation/pages/settings_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          _cartPerson(context),
          SizedBox(height: 20),
          _settingsSection(context),
        ],
      ),
    );
  }

  Widget _cartPerson(BuildContext context) {
    final user = context.watch<UserModel>().user;
    print(user?.imageUrl);

    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 75,

            child: user != null
                ? Image.network(user.imageUrl)
                : null,
          ),
          SizedBox(height: 20),
          Text(
            user != null ? user.username : "",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            user != null ? user.email : "",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _settingsSection(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => SettingsPage())),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Settings", style: Theme.of(context).textTheme.bodyLarge),
            Icon(Icons.arrow_right),
          ],
        ),
      ),
    );
  }
}
