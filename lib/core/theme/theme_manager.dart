import 'package:flutter/material.dart';
import 'package:task/core/constants/app_constants.dart';
import 'package:task/core/constants/app_fonts.dart';
import 'package:task/core/theme/colors_scheme_manager.dart';

class ThemeManager {
  static ThemeData lightTheme() {
    return ThemeData(
      fontFamily: AppConstants.fontFamily,
      colorScheme: ColorsSchemeManager.light,
      scaffoldBackgroundColor: ColorsSchemeManager.light.surface,
      textTheme: TextTheme(
        displaySmall: TextStyle(
          fontSize: AppFonts.t36,
          fontWeight: FontWeight.w700,
          color: ColorsSchemeManager.light.primaryContainer,
        ),
        headlineLarge: TextStyle(
          fontSize: AppFonts.t32,
          fontWeight: FontWeight.w700,
          color: ColorsSchemeManager.light.primaryContainer,
        ),
        headlineMedium: TextStyle(
          fontSize: AppFonts.t28,
          fontWeight: FontWeight.w700,
          color: ColorsSchemeManager.light.primaryContainer,
        ),
        headlineSmall: TextStyle(
          fontSize: AppFonts.t24,
          fontWeight: FontWeight.w600,
          color: ColorsSchemeManager.light.primaryContainer,
        ),
        titleLarge: TextStyle(
          fontSize: AppFonts.t20,
          fontWeight: FontWeight.w500,
          color: ColorsSchemeManager.light.primaryContainer,
        ),
        titleMedium: TextStyle(
          fontSize: AppFonts.t16,
          fontWeight: FontWeight.w500,
          color: ColorsSchemeManager.light.primaryContainer,
        ),
        bodyLarge: TextStyle(
          fontSize: AppFonts.t18,
          fontWeight: FontWeight.w700,
          color: ColorsSchemeManager.light.primaryContainer,
        ),
        bodyMedium: TextStyle(
          fontSize: AppFonts.t14,
          fontWeight: FontWeight.w500,
          color: ColorsSchemeManager.light.primaryContainer,
        ),
        bodySmall: TextStyle(
          fontSize: AppFonts.t12,
          fontWeight: FontWeight.w500,
          color: ColorsSchemeManager.light.primaryContainer,
        ),
        labelSmall: TextStyle(
          fontSize: AppFonts.t10,
          fontWeight: FontWeight.w400,
          color: ColorsSchemeManager.light.primaryContainer,
        ),
        titleSmall: TextStyle(
          fontSize: AppFonts.t8,
          fontWeight: FontWeight.w500,
          color: ColorsSchemeManager.light.inverseSurface,
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      fontFamily: AppConstants.fontFamily,
      colorScheme: ColorsSchemeManager.dark,
      scaffoldBackgroundColor: ColorsSchemeManager.dark.surface,
      textTheme: TextTheme(
        displaySmall: TextStyle(
          fontSize: AppFonts.t36,
          fontWeight: FontWeight.w700,
          color: ColorsSchemeManager.dark.primaryContainer,
        ),
        headlineLarge: TextStyle(
          fontSize: AppFonts.t32,
          fontWeight: FontWeight.w700,
          color: ColorsSchemeManager.dark.primaryContainer,
        ),
        headlineMedium: TextStyle(
          fontSize: AppFonts.t28,
          fontWeight: FontWeight.w700,
          color: ColorsSchemeManager.dark.primaryContainer,
        ),
        headlineSmall: TextStyle(
          fontSize: AppFonts.t24,
          fontWeight: FontWeight.w600,
          color: ColorsSchemeManager.dark.primaryContainer,
        ),
        titleLarge: TextStyle(
          fontSize: AppFonts.t20,
          fontWeight: FontWeight.w500,
          color: ColorsSchemeManager.dark.primaryContainer,
        ),
        titleMedium: TextStyle(
          fontSize: AppFonts.t16,
          fontWeight: FontWeight.w500,
          color: ColorsSchemeManager.dark.primaryContainer,
        ),
        bodyLarge: TextStyle(
          fontSize: AppFonts.t18,
          fontWeight: FontWeight.w700,
          color: ColorsSchemeManager.dark.primaryContainer,
        ),
        bodyMedium: TextStyle(
          fontSize: AppFonts.t14,
          fontWeight: FontWeight.w500,
          color: ColorsSchemeManager.dark.primaryContainer,
        ),
        bodySmall: TextStyle(
          fontSize: AppFonts.t12,
          fontWeight: FontWeight.w500,
          color: ColorsSchemeManager.dark.primaryContainer,
        ),
        labelSmall: TextStyle(
          fontSize: AppFonts.t10,
          fontWeight: FontWeight.w400,
          color: ColorsSchemeManager.dark.primaryContainer,
        ),
        titleSmall: TextStyle(
          fontSize: AppFonts.t8,
          fontWeight: FontWeight.w500,
          color: ColorsSchemeManager.dark.inverseSurface,
        ),
      ),
    );
  }
}
