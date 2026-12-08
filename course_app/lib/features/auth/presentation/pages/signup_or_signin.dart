import 'package:course_app/common/widgets/appBar/appBar.dart';
import 'package:course_app/common/widgets/button/basic_app_button.dart';
import 'package:course_app/common/widgets/button/link_button.dart';
import 'package:course_app/common/widgets/link/link.dart';
import 'package:course_app/core/configs/assets/app_vector.dart';
import 'package:course_app/features/auth/presentation/pages/signin/signin.dart';
import 'package:course_app/features/auth/presentation/pages/signup/signup.dart';
import 'package:flutter/material.dart';

class SignupOrSignInPage extends StatelessWidget {
  const SignupOrSignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Stack(
          children: [
            BasicAppBar(),
            Align(
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                spacing: 20,
                children: [
                  SizedBox(height: 100),
                  Text("Lets you in", style: TextStyle(fontSize: 36)),
                  LinkButton(
                    icon: AppVectors.googleIcon,
                    onPress: () {},
                    height: 60,
                    title: "Continuer with Google",
                  ),
                  LinkButton(
                    icon: AppVectors.facebookIcon,
                    onPress: () {},
                    height: 60,
                    title: "Continuer with Facebook",
                  ),
                  LinkButton(
                    icon: AppVectors.phoneIcon,
                    onPress: () {},
                    height: 60,
                    title: "Continue with Phone Number",
                  ),
                  Text("Get the course"),
                  BasicAppButton(
                    onPress: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SignInPage(),
                        ),
                      );
                    },
                    height: 60,
                    title: "Sign in with password",
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don’t have an account? "),
                      Link(
                        title: "Sign up",
                        onPress: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupPage(),
                            ),
                          );
                        },
                      ),
                    ],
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
