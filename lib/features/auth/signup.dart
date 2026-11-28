import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_app/shared/widgets/appbar.dart';
import 'package:my_app/shared/widgets/btn.dart';
import 'package:my_app/shared/widgets/snack_bar.dart';
import 'package:my_app/shared/widgets/txt_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Signup extends StatelessWidget {
  final TextEditingController inputUsername = TextEditingController();
  final TextEditingController inputPassword = TextEditingController();
  final TextEditingController inputFirstName = TextEditingController();
  final TextEditingController inputLastName = TextEditingController();

  Signup({super.key});

  Future<void> handelPress(BuildContext context) async {
    final preferences = await SharedPreferences.getInstance();
    if (!context.mounted) return;

    final firstName = inputFirstName.text;
    final lastName = inputLastName.text;
    final username = inputUsername.text;
    final password = inputPassword.text;

    if (firstName.isEmpty ||
        lastName.isEmpty ||
        username.isEmpty ||
        password.isEmpty) {
      customSnackBar(context, "All fields are required!");
    } else {
      await preferences.setString("firstName", firstName);
      await preferences.setString("lastName", lastName);
      await preferences.setString("username", username);
      await preferences.setString("password", password);
      if (!context.mounted) return;
      context.go('/sign-in');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Sign Up"),
      body: Center(
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.8,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Sign Up to Create an new account.'),
              const SizedBox(height: 50),
              CustomTxtInput(
                label: "First Name",
                controller: inputFirstName,
              ),
              const SizedBox(height: 20),
              CustomTxtInput(
                label: "Last Name",
                controller: inputLastName,
              ),
              const SizedBox(height: 20),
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
                  label: 'Sign Up', onPressed: () => handelPress(context)),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Text("I already have an account."),
                  TextButton(
                    onPressed: () {
                      context.go('/sign-in');
                    },
                    child: const Text(
                      "Sign In?",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
