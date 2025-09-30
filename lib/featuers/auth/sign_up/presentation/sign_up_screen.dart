import 'package:flutter/material.dart';

import '../../log_in/presentation/widgets/custom_button.dart';
import '../../log_in/presentation/widgets/custom_text_form.dart';
import '../../log_in/presentation/widgets/icon_log_in.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          children: [
            SizedBox(height: 80),
            IconLogIn(),
            Text('Creat New Account..', style: TextStyle(fontSize: 20)),
            SizedBox(height: 120),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Sign up', style: TextStyle(fontSize: 25)),
            ),
            CustomFormField(
              controller: _nameController,
              hintText: 'name',
              obscureText: true,
            ),
            SizedBox(height: 30),
            CustomFormField(controller: _emailController, hintText: 'email'),
            SizedBox(height: 30),
            CustomFormField(
              controller: _passwordController,
              hintText: 'password',
              obscureText: true,
            ),
            SizedBox(height: 30),

            CustomAuthButton(
              text: 'Sign up',
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
