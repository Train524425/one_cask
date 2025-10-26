import 'package:flutter/material.dart';

/// Centralized color system for the app
/// Uses semantic naming for maintainability and theme support
class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  // Primary Colors
  static const Color primary = Color(0xFF00D4AA);
  static const Color primaryLight = Color(0xFF00D4AA);
  static const Color accent = Color(0xFFD49A00);

  // Background Colors
  static const Color background = Color(0xFF0B1519);
  static const Color surface = Color(0xFF122329);
  static const Color surfaceSecondary = Color(0xFF2A2F3E);
  static const Color surfaceTertiary = Color(0xFF1A2F3E);
  static const Color placeholder = Color(0xFF3A3F4E);

  // Text Colors
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB8B8B8); // white70 equivalent
  static const Color textTertiary = Color(0xFF8A8A8A); // white54 equivalent
  static const Color textInverse = Colors.black;

  // Semantic Colors
  static const Color error = Colors.red;
  static const Color warning = Colors.orange;
  static const Color success = Color(0xFF00A86B);

  // Status Colors
  static const Color offlineWarningBackground = Color(
    0x33FF9800,
  ); // orange with alpha
  static const Color offlineWarningBorder = Colors.orange;

  // Component Colors
  static const Color cardBackground = Color(0xFF122329);
  static const Color notificationBadge = Colors.red;
}

/// Theme data for the app
/// Integrates colors with Flutter's theme system
class AppTheme {
  /// Light theme configuration
  static ThemeData get light => ThemeData(
    useMaterial3: false,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.surfaceSecondary,
      surface: AppColors.surfaceSecondary,
      background: AppColors.background,
      error: AppColors.error,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(color: AppColors.textPrimary),
      bodyMedium: TextStyle(color: AppColors.textSecondary),
      bodySmall: TextStyle(color: AppColors.textTertiary),
    ),
  );

  /// Dark theme configuration (currently same as light due to dark app design)
  static ThemeData get dark => light;

  /// Helper to get background color based on context brightness
  static Color getBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.background
        : AppColors.background;
  }

  /// Helper to get surface color based on context brightness
  static Color getSurface(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.surface
        : AppColors.surface;
  }
}
