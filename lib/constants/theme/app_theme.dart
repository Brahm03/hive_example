import 'package:flutter/material.dart';
import 'package:liny_app/constants/colors/app_colors.dart';

class AppTheme {
  static final ThemeData light = ThemeData(
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(18)
        ),
        backgroundColor: AppColors.primary,
        fixedSize: Size(340, 54),
      ),
    ),
    scaffoldBackgroundColor: AppColors.white,
    colorScheme: ColorScheme.light(primary: AppColors.primary),
  );

  static final ThemeData dark = ThemeData(
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(18)
        ),
        backgroundColor: AppColors.primary,
        fixedSize: Size(340, 54),
      ),
    ),
    scaffoldBackgroundColor: AppColors.black,
    colorScheme: ColorScheme.dark(primary: AppColors.primary),
  );
}
