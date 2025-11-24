import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typography system for the Terroir app, following our premium wine-themed design
class AppTypography {
  // Headings - Playfair Display
  static TextStyle get heading1 => GoogleFonts.playfairDisplay(
        fontSize: 36,
        fontWeight: FontWeight.w300,
        letterSpacing: 1.2,
        height: 1.4,
      );

  static TextStyle get heading2 => GoogleFonts.playfairDisplay(
        fontSize: 28,
        fontWeight: FontWeight.w300,
        letterSpacing: 1.2,
        height: 1.4,
      );

  static TextStyle get heading3 => GoogleFonts.playfairDisplay(
        fontSize: 24,
        fontWeight: FontWeight.w300,
        letterSpacing: 1.1,
        height: 1.3,
      );

  static TextStyle get heading4 => GoogleFonts.playfairDisplay(
        fontSize: 20,
        fontWeight: FontWeight.w300,
        letterSpacing: 1.1,
        height: 1.3,
      );

  // Body text - Montserrat
  static TextStyle get bodyLarge => GoogleFonts.montserrat(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
        height: 1.5,
      );

  static TextStyle get bodyMedium => GoogleFonts.montserrat(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
        height: 1.5,
      );

  static TextStyle get bodySmall => GoogleFonts.montserrat(
        fontSize: 12,
        fontWeight: FontWeight.w300,
        letterSpacing: 0.4,
        height: 1.5,
      );

  // Buttons and interactive elements
  static TextStyle get button => GoogleFonts.montserrat(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        height: 1.0,
      );

  // Navigation and labels
  static TextStyle get navigationLabel => GoogleFonts.montserrat(
        fontSize: 12,
        fontWeight: FontWeight.w300,
        letterSpacing: 0.5,
        height: 1.0,
      );

  // Captions and metadata
  static TextStyle get caption => GoogleFonts.montserrat(
        fontSize: 12,
        fontWeight: FontWeight.w300,
        letterSpacing: 0.4,
        height: 1.3,
      );
}
