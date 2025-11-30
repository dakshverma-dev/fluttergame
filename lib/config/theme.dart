import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// Dark theme configuration for the game
class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppConstants.deepBlack,
      primaryColor: AppConstants.neonCyan,
      colorScheme: ColorScheme.dark(
        primary: AppConstants.neonCyan,
        secondary: AppConstants.neonMagenta,
        surface: AppConstants.richBlack,
        background: AppConstants.deepBlack,
        error: AppConstants.warningRed,
      ),
      
      // Text Theme
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontFamily: 'sans-serif',
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: AppConstants.neonCyan,
          letterSpacing: 2.0,
        ),
        displayMedium: TextStyle(
          fontFamily: 'sans-serif',
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: 1.5,
        ),
        bodyLarge: TextStyle(
          fontFamily: 'monospace',
          fontSize: 16,
          color: AppConstants.textGray,
          height: 1.6,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'monospace',
          fontSize: 14,
          color: AppConstants.textGray,
          height: 1.5,
        ),
        labelLarge: TextStyle(
          fontFamily: 'sans-serif',
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: 1.2,
        ),
      ),
      
      // Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConstants.neonCyan,
          foregroundColor: AppConstants.deepBlack,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontFamily: 'sans-serif',
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),
      
      // Card Theme
      // cardTheme: CardTheme(
      //   color: AppConstants.subtleGray,
      //   elevation: 0,
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(12),
      //     side: BorderSide(color: AppConstants.neonCyan.withOpacity(0.3), width: 1),
      //   ),
      // ),
    );
  }
}
