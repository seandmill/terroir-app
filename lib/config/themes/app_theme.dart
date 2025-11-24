import 'package:flutter/material.dart';
import 'package:terroir_vine/config/themes/app_colors.dart';
import 'package:terroir_vine/config/themes/app_typography.dart';

class AppTheme {
  // Primary colors
  static const Color primaryColor = Color(0xFF8E2D2D); // Burgundy red
  static const Color secondaryColor = Color(0xFF4A6741); // Vineyard green
  static const Color accentColor = Color(0xFFE6C17D); // Golden grape
  
  // Background colors
  static const Color scaffoldBackgroundColor = Color(0xFFF8F7F4); // Off-white
  static const Color cardColor = Colors.white;
  
  // Text colors
  static const Color primaryTextColor = Color(0xFF1D1D1D);
  static const Color secondaryTextColor = Color(0xFF6C6C6C);
  static const Color tertiaryTextColor = Color(0xFF9E9E9E);
  
  // Vineyard classification colors
  static const Color grandCruColor = Color(0xFFD32F2F); // Deep red
  static const Color premierCruColor = Color(0xFFE57373); // Lighter red
  static const Color villageColor = Color(0xFFFFCDD2); // Pale red
  static const Color regionalColor = Color(0xFFFFEBEE); // Very pale red
  
  // Soil type colors
  static const Color clayColor = Color(0xFFBF360C);
  static const Color limestoneColor = Color(0xFFE0E0E0);
  static const Color marneColor = Color(0xFFBCAAA4);
  
  // Status colors
  static const Color successColor = Color(0xFF4CAF50);
  static const Color errorColor = Color(0xFFD32F2F);
  static const Color warningColor = Color(0xFFFFA000);
  static const Color infoColor = Color(0xFF2196F3);
  
  // Light theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      primary: AppColors.burgundyRed,
      secondary: AppColors.vineyardGreen,
      tertiary: AppColors.goldenGrape,
      surface: AppColors.offWhite,
      error: errorColor,
      background: AppColors.offWhite,
      onBackground: AppColors.darkText,
      onSurface: AppColors.darkText,
      onPrimary: AppColors.pureWhite,
      onSecondary: AppColors.pureWhite,
    ),
    scaffoldBackgroundColor: scaffoldBackgroundColor,
    cardTheme: const CardThemeData(
      color: AppColors.pureWhite,
      elevation: 4,
      shadowColor: Color.fromARGB(25, 29, 29, 29), // Equivalent to ~0.1 alpha
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryColor,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.withValues(color: AppColors.pureWhite, alpha: 0.9),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: primaryColor),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: errorColor),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
    textTheme: TextTheme(
      displayLarge: AppTypography.heading1.copyWith(color: AppColors.darkText),
      displayMedium: AppTypography.heading2.copyWith(color: AppColors.darkText),
      displaySmall: AppTypography.heading3.copyWith(color: AppColors.darkText),
      headlineMedium: AppTypography.heading4.copyWith(color: AppColors.darkText),
      titleLarge: AppTypography.heading4.copyWith(color: AppColors.darkText),
      bodyLarge: AppTypography.bodyLarge.copyWith(color: AppColors.darkText),
      bodyMedium: AppTypography.bodyMedium.copyWith(color: AppColors.darkText),
      bodySmall: AppTypography.bodySmall.copyWith(color: AppColors.darkText),
      labelLarge: AppTypography.button.copyWith(color: AppColors.darkText),
      labelMedium: AppTypography.navigationLabel.copyWith(color: AppColors.darkText),
      labelSmall: AppTypography.caption.copyWith(color: AppColors.darkText),
    ),
  );
  
  // Dark theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.dark(
      primary: primaryColor,
      secondary: secondaryColor,
      tertiary: accentColor,
      surface: const Color(0xFF121212),
      error: errorColor,
    ),
    scaffoldBackgroundColor: const Color(0xFF121212),
    cardTheme: const CardThemeData(
      color: Color(0xFF1E1E1E),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E1E1E),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryColor,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF2C2C2C),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF3E3E3E)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: primaryColor),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: errorColor),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      displayMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      displaySmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: Colors.white,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: Colors.white,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  );
} 