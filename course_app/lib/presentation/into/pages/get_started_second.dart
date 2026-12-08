import 'package:course_app/common/widgets/button/basic_app_button.dart';
import 'package:course_app/core/configs/assets/app_image.dart';
import 'package:course_app/core/configs/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../features/auth/presentation/pages/signup_or_signin.dart';

class GetStartedSecond extends StatelessWidget {
  const GetStartedSecond({super.key, });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(AppImage.intro),
              ),
            ),
            child: Container(
              padding: EdgeInsets.all(30),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      child: Image.asset(AppImage.logo),
                      width: 100,
                    ),
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          // border: Border.all(color: Colors.black, width: 2),
                        ),
                      ),
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 21),
                  SizedBox(
                    width: 300,
                    child: Text(
                      "Discover courses. Unlock your potential.",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 21),
                  Text(
                    "Learn new skills, Build your future",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 21),
                  BasicAppButton(
                    onPress: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SignupOrSignInPage(),
                        ),
                      );
                    },
                    height: 50.0,
                    title: 'Next',
                  ),
                ],
              ),
            ),
          ),
          // Container(color: Colors.black.withOpacity(0.15)),
        ],
      ),
    );
  }
}
