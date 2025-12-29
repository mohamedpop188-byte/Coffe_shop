import 'package:flutter/material.dart';
import 'package:flutter_module_4/core/theme/style_color.dart';
import 'package:flutter_module_4/core/theme/app_text_styles.dart';
import 'package:flutter_module_4/core/widgets/custome_button.dart';
import 'package:flutter_module_4/features/auth/login/login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Container(
                color: AppColors.scaffoldBackground,
                child: Stack(
                  children: [
                    Image.asset(
                      'assets/Coffee.png',
                      height: height * 0.75, // بدل 600
                      width: width,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black54,
                            Colors.black,
                          ],
                          stops: [0.6, 0.7, 1],
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: height * 0.08, // بدل 60
                      left: 0,
                      right: 0,
                      child: Text(
                        'Fall in Love with\n Coffee in Blissful\n Delight!',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.h1,
                      ),
                    ),

                    Positioned(
                      bottom: height * 0.02, // بدل 10
                      left: 0,
                      right: 0,
                      
                      child: Text(
                        'Welcome to our cozy coffee corner, where\n every cup is a delightful for you.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.04, // بدل 16
                vertical: height * 0.055, // بدل 45
              ),
              child: CustomeButton(
                text: 'Start',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
