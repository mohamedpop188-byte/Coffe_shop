import 'package:flutter/material.dart';
import 'package:flutter_module_4/core/theme/style_color.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle h1 = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );
  static const TextStyle h2 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.fontcolor,
  );
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 23,
    fontWeight: FontWeight.bold,
    color: AppColors.bodyText,
  );

  static const TextStyle label = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.fontcolor,
  );

  static const TextStyle button = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  // نص مساعد/رمادي
  static const TextStyle muted = TextStyle(
    fontSize: 16,
    color: AppColors.grey600,
  );
}
