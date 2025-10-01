import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/cubit/auth_cubit.dart';
import '../../../../core/cubit/auth_state.dart';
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
    return BlocProvider(
      create: (context) => AuthCubit(FirebaseAuth.instance),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
              const SizedBox(height: 80),
              const IconLogIn(),
              const Text(
                'Create New Account..',
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 120),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Sign up', style: TextStyle(fontSize: 25)),
              ),

              // Name field
              CustomFormField(controller: _nameController, hintText: 'Name'),
              const SizedBox(height: 30),

              // Email field
              CustomFormField(controller: _emailController, hintText: 'Email'),
              const SizedBox(height: 30),

              // Password field
              CustomFormField(
                controller: _passwordController,
                hintText: 'Password',
                obscureText: true,
              ),
              const SizedBox(height: 30),

              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is AuthSuccess) {
                    // لو التسجيل نجح
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Account Created ✅")),
                    );
                    Navigator.pop(context); // يرجع لصفحة اللوجين
                  } else if (state is AuthFailure) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.message)));
                  }
                },
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return const CircularProgressIndicator();
                  }
                  return CustomAuthButton(
                    text: 'Sign up',
                    onPressed: () {
                      context.read<AuthCubit>().signUp(
                        _emailController.text.trim(),
                        _passwordController.text.trim(),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
