import 'package:chat_app/core/routing/app_routs.dart';
import 'package:chat_app/featuers/auth/log_in/presentation/widgets/custom_button.dart';
import 'package:chat_app/featuers/auth/log_in/presentation/widgets/custom_text_form.dart';
import 'package:chat_app/featuers/auth/log_in/presentation/widgets/icon_log_in.dart';
import 'package:flutter/material.dart';

class LogInScreen extends StatelessWidget {
  LogInScreen({super.key});
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 60),
                IconLogIn(),
                Text('chat App', style: TextStyle(fontSize: 40)),
                SizedBox(height: 120),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Sign In', style: TextStyle(fontSize: 25)),
                ),
                CustomFormField(
                  controller: _emailController,
                  hintText: 'email',
                ),
                SizedBox(height: 30),
                CustomFormField(
                  controller: _passwordController,
                  hintText: 'password',
                  obscureText: true,
                ),
                SizedBox(height: 30),
                CustomAuthButton(text: 'Sign In', onPressed: () {}),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('don\'t have an account'),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed(AppRouts.signUp);
                      },
                      child: Text(
                        'Sign up',
                        style: TextStyle(color: Colors.blueGrey),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
