import 'package:chat_app/core/routing/app_routs.dart';
import 'package:chat_app/core/validator/validator.dart';
import 'package:chat_app/featuers/auth/log_in/presentation/widgets/custom_button.dart';
import 'package:chat_app/featuers/auth/log_in/presentation/widgets/custom_text_form.dart';
import 'package:chat_app/featuers/auth/log_in/presentation/widgets/icon_log_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/cubit/auth_cubit.dart';
import '../../../../core/cubit/auth_state.dart';

class LogInScreen extends StatelessWidget {
  LogInScreen({super.key});

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(FirebaseAuth.instance),
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          body: Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 60),
                    const IconLogIn(),
                    const Text('chat App', style: TextStyle(fontSize: 40)),
                    const SizedBox(height: 120),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Sign In', style: TextStyle(fontSize: 25)),
                    ),

                    // Email
                    CustomFormField(
                      validator: Validator.emailValidator,
                      controller: _emailController,
                      hintText: 'email',
                    ),
                    const SizedBox(height: 30),

                    // Password
                    CustomFormField(
                      validator: Validator.passwordValidator,
                      controller: _passwordController,
                      hintText: 'password',
                      obscureText: true,
                    ),
                    const SizedBox(height: 30),

                    BlocConsumer<AuthCubit, AuthState>(
                      listener: (context, state) {
                        if (state is AuthSuccess) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Login Success ✅")),
                          );
                          Navigator.pushReplacementNamed(
                            context,
                            AppRouts.chatApp,arguments: _emailController.text
                          );
                          // تقدر توديه للهوم
                          // Navigator.of(context).pushReplacementNamed(AppRouts.home);
                        } else if (state is AuthFailure) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.message)),
                          );
                        }
                      },
                      builder: (context, state) {
                        if (state is AuthLoading) {
                          return const CircularProgressIndicator();
                        }
                        return CustomAuthButton(
                          text: 'Sign In',
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              context.read<AuthCubit>().signIn(
                                _emailController.text.trim(),
                                _passwordController.text.trim(),
                              );
                            }
                          },
                        );
                      },
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('don\'t have an account'),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pushNamed(AppRouts.signUp);
                          },
                          child: const Text(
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
        ),
      ),
    );
  }
}
