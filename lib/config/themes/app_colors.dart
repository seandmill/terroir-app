import 'package:flutter/material.dart';

/// Color palette for the Terroir app, inspired by the rich world of Burgundy wines
class AppColors {
  // Primary colors
  static const Color burgundyRed = Color(0xFF8E2D2D);
  static const Color sophisticatedBurgundy = Color(0xFF732F2F);
  static const Color deepBurgundy = Color(0xFF6A1B1B);
  static const Color vineyardGreen = Color(0xFF2D5D3D);
  static const Color goldenGrape = Color(0xFFD4AF37);

  // Secondary colors
  static const Color deepPurple = Color(0xFF4A2545);
  static const Color bottleGreen = Color(0xFF2C3E2D);
  static const Color corkBrown = Color(0xFFA67B5B);

  // Background colors
  static const Color agedPaper = Color(0xFFE8E1D9);
  static const Color offWhite = Color(0xFFF8F7F4);
  static const Color pureWhite = Color(0xFFFFFFFF);

  // Text colors
  static const Color darkText = Color(0xFF1A1A1A);
  static const Color mediumText = Color(0xFF4A4A4A);
  static const Color lightText = Color(0xFF8A8A8A);

  /// Extension methods for sophisticated color operations
  static Color withValues({
    required Color color,
    double? alpha,
    double? lightness,
    double? saturation,
  }) {
    final HSLColor hsl = HSLColor.fromColor(color);
    return HSLColor.fromAHSL(
      alpha ?? 1.0,
      hsl.hue,
      saturation ?? hsl.saturation,
      lightness ?? hsl.lightness,
    ).toColor();
  }

  /// Gradient presets for premium UI elements
  static LinearGradient get burgundyGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          burgundyRed,
          withValues(color: deepBurgundy, lightness: 0.15),
        ],
      );

  static LinearGradient get frostedGlassGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          withValues(color: pureWhite, alpha: 0.15),
          withValues(color: pureWhite, alpha: 0.05),
        ],
      );
}
