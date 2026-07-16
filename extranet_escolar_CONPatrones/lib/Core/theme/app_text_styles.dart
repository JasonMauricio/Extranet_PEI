import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {

  AppTextStyles._();

  static const title = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );

  static const subtitle = TextStyle(
    fontSize: 18,
    color: AppColors.grey,
  );

  static const cardTitle = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 17,
  );

  static const cardValue = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );
}