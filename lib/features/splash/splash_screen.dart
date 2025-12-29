import 'package:flutter/material.dart';
import 'package:flutter_module_4/core/theme/style_color.dart';
import 'package:flutter_module_4/core/theme/app_text_styles.dart';
import 'package:flutter_module_4/features/onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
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
                    bottom: height * 0.17, // بدل 140
                    left: 0,
                    right: 0,
                    child: Text(
                      'Your Coffee',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.h1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
