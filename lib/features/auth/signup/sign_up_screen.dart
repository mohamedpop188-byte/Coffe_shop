// lib/features/login/sign_up_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_module_4/core/theme/style_color.dart';
import 'package:flutter_module_4/core/theme/app_text_styles.dart';
import 'package:flutter_module_4/core/widgets/custome_button.dart';
import 'package:flutter_module_4/core/widgets/or_divider.dart';
import 'package:flutter_module_4/features/auth/cubit/logic.dart';
import 'package:flutter_module_4/features/auth/cubit/states.dart';
import 'package:flutter_module_4/features/auth/login/login_screen.dart';
import 'package:flutter_module_4/features/auth/widgets/custome_form_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late TextEditingController emailController;
  late TextEditingController nameController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    nameController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.03,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is AuthSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  } else if (state is AuthFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.error),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: height * 0.08),
                      Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: width * 0.08,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: height * 0.03),

                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Email', style: AppTextStyles.label),
                      ),
                      SizedBox(height: height * 0.01),
                      CustomeFormTextField(
                        controller: emailController,
                        icon: Icons.alternate_email,
                        text: 'Email',
                        isPassword: false,
                      ),
                      SizedBox(height: height * 0.02),

                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Name', style: AppTextStyles.label),
                      ),
                      SizedBox(height: height * 0.01),
                      CustomeFormTextField(
                        controller: nameController,
                        icon: Icons.person_outline,
                        text: 'Name',
                        isPassword: false,
                      ),
                      SizedBox(height: height * 0.02),

                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Password', style: AppTextStyles.label),
                      ),
                      SizedBox(height: height * 0.01),
                      CustomeFormTextField(
                        controller: passwordController,
                        icon: Icons.lock_outline,
                        text: 'Password',
                        isPassword: true,
                      ),
                      SizedBox(height: height * 0.03),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const LoginScreen(),
                                ),
                              );
                            },
                            child: Text(
                              'Already have an account? \nLog in',
                              style: TextStyle(
                                color: AppColors.buttoncolor,
                                fontSize: width * 0.04,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.02),
                      CustomeButton(
                        text: 'Sign-Up',
                        onTap: () {
                          BlocProvider.of<AuthCubit>(context).signUp(
                            emailController.text,
                            passwordController.text,
                            nameController.text,
                          );
                        },
                      ),
                      SizedBox(height: height * 0.03),
                      const OrDivider(),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
