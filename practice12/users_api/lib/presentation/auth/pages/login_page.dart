import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:users_api/features/auth/auth_model.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _controllerEmail = TextEditingController();
  final _controllerPassword = TextEditingController();

  @override
  void dispose() {
    _controllerPassword.dispose();;
    _controllerEmail.dispose();;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _loginText(),
            SizedBox(height: 20),
            _emailField(context, _controllerEmail),
            SizedBox(height: 20),
            _passwordField(context, _controllerPassword),
            SizedBox(height: 20),
            ElevatedButton(onPressed: (){
              context.read<AuthModel>().login(_controllerEmail.text, _controllerPassword.text);
            }, child: Text("Login"))
          ],
        ),
      ),
    );
  }
}


Widget _loginText() {
  return const Text(
    "Login",
    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
    textAlign: TextAlign.center,
  );
}

Widget _fullNameField(BuildContext context, TextEditingController controller) {
  return TextField(
    decoration: InputDecoration(
      hintText: 'Full Name',
      labelText: "Full Name",
      prefixText: "",
    ).applyDefaults(Theme.of(context).inputDecorationTheme),
    controller: controller,
  );
}

Widget _emailField(BuildContext context, TextEditingController controller) {
  return TextField(
    controller: controller,
    decoration: InputDecoration(labelText: 'Email')
        .applyDefaults(Theme.of(context).inputDecorationTheme),
  );
}

Widget _passwordField(BuildContext context, TextEditingController controller) {
  return TextField(
    controller: controller,
    obscureText: true,
    decoration: InputDecoration(labelText: 'Password')
        .applyDefaults(Theme.of(context).inputDecorationTheme),
  );
}