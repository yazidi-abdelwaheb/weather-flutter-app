import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_app/shared/widgets/appbar.dart';
import 'package:my_app/shared/widgets/btn.dart';
import 'package:my_app/shared/widgets/snack_bar.dart';
import 'package:my_app/shared/widgets/txt_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Signin extends StatelessWidget {
  final TextEditingController inputUsername = TextEditingController();
  final TextEditingController inputPassword = TextEditingController();

  Signin({
    super.key,
  });

  Future<void> handelPress(BuildContext context) async {
    final preferences = await SharedPreferences.getInstance();
    if (!context.mounted) return;

    final username = inputUsername.text;
    final password = inputPassword.text;

    final savedUsername = preferences.getString("username");
    final savedPassword = preferences.getString("password");

    if (username.isEmpty || password.isEmpty) {
      customSnackBar(context, "All fields are required!");
    } else if (username != savedUsername || password != savedPassword) {
      customSnackBar(context, "Incorrect username or password!");
    } else {
      await preferences.setBool("isAuthenticated", true);
      if (!context.mounted) return;
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Sign In"),
      body: Center(
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.8,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Sign in to access your account.'),
              const SizedBox(height: 50),
              CustomTxtInput(
                label: "Username",
                controller: inputUsername,
              ),
              const SizedBox(height: 20),
              CustomTxtInput(
                label: "Password",
                controller: inputPassword,
              ),
              const SizedBox(height: 30),
              CustomBtn(
                label: 'Sign In',
                onPressed: () => handelPress(context),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Text("I don't have an account."),
                  TextButton(
                    onPressed: () {
                      context.go('/sign-up');
                    },
                    child: const Text(
                      "Create a new account?",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
