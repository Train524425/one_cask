import 'package:flutter/material.dart';
import '../pages/bottle_detail_page.dart';
import '../models/bottle_detail.dart';
import '../theme/colors.dart';

/// Examples demonstrating how to use custom backgrounds with BottleDetailPage.
///
/// This utility class provides various background widgets that can be used
/// with the BottleDetailPage to enhance the visual presentation.
class CustomBackgroundExample {
  CustomBackgroundExample._(); // Prevent instantiation

  /// Example 1: Gradient background with dark theme colors.
  ///
  /// Creates a subtle diagonal gradient using app theme colors.
  static Widget gradientBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.background,
            AppColors.surfaceTertiary,
            AppColors.background,
          ],
        ),
      ),
    );
  }

  /// Example 2: Image background with overlay.
  ///
  /// Creates an image background with a dark overlay for better text visibility.
  ///
  /// [imagePath] - The asset path to the background image
  static Widget imageBackground(String imagePath) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(color: AppColors.background.withOpacity(0.7)),
      ),
    );
  }

  /// Example 3: Custom pattern background.
  ///
  /// Creates a unique background with geometric patterns for visual interest.
  static Widget customPatternBackground() {
    return CustomPaint(painter: CustomPatternPainter());
  }

  /// Example usage: Create a BottleDetailPage with a custom background.
  ///
  /// [bottle] - The bottle details to display
  /// [background] - Optional custom background widget
  static Widget createBottleDetailWithCustomBackground(
    BottleDetail bottle, {
    Widget? background,
  }) {
    return BottleDetailPage(
      bottle: bottle,
      customBackground: background ?? gradientBackground(),
    );
  }
}

/// Custom painter for creating geometric background patterns.
///
/// Creates a decorative pattern with diagonal lines and circles
/// using app theme colors for consistency.
class CustomPatternPainter extends CustomPainter {
  /// The spacing between diagonal lines
  static const double _lineSpacing = 20.0;

  /// The number of circles to draw
  static const int _numberOfCircles = 5;

  /// The base circle radius
  static const double _baseCircleRadius = 30.0;

  @override
  void paint(Canvas canvas, Size size) {
    _drawDiagonalLines(canvas, size);
    _drawCircles(canvas, size);
  }

  /// Draws diagonal lines across the canvas.
  void _drawDiagonalLines(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = AppColors.surfaceTertiary.withOpacity(0.3)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < size.width + size.height; i += _lineSpacing.toInt()) {
      canvas.drawLine(
        Offset(i.toDouble(), 0),
        Offset(i.toDouble() - size.height, size.height),
        linePaint,
      );
    }
  }

  /// Draws decorative circles across the canvas.
  void _drawCircles(Canvas canvas, Size size) {
    final circlePaint = Paint()
      ..color = AppColors.surfaceSecondary.withOpacity(0.2)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < _numberOfCircles; i++) {
      final radius = _baseCircleRadius + (i * 10);
      final xPosition = size.width * (i + 1) / 6;
      final yPosition = size.height * 0.3;

      canvas.drawCircle(Offset(xPosition, yPosition), radius, circlePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
