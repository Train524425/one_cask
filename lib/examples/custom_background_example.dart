import 'package:flutter/material.dart';
import '../pages/bottle_detail_page.dart';
import '../models/bottle_detail.dart';

/// Example demonstrating how to use custom backgrounds with BottleDetailPage
class CustomBackgroundExample {
  /// Example 1: Using a gradient background
  static Widget gradientBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0B1519), Color(0xFF1A2F4F), Color(0xFF0B1519)],
        ),
      ),
    );
  }

  /// Example 2: Using an image background
  static Widget imageBackground(String imagePath) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0B1519).withOpacity(0.7),
        ),
      ),
    );
  }

  /// Example 3: Using a custom pattern
  static Widget customPatternBackground() {
    return CustomPaint(painter: CustomPatternPainter());
  }

  /// Example usage in a page
  static Widget createBottleDetailWithCustomBackground(BottleDetail bottle) {
    return BottleDetailPage(
      bottle: bottle,
      customBackground: gradientBackground(), // or any other custom background
    );
  }
}

/// Custom painter for creating unique background patterns
class CustomPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1A2F4F).withOpacity(0.3)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    // Draw diagonal lines pattern
    for (int i = 0; i < size.width + size.height; i += 20) {
      canvas.drawLine(
        Offset(i.toDouble(), 0),
        Offset(i.toDouble() - size.height, size.height),
        paint,
      );
    }

    // Draw circles
    final circlePaint = Paint()
      ..color = const Color(0xFF2A4F6F).withOpacity(0.2)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 5; i++) {
      canvas.drawCircle(
        Offset(size.width * (i + 1) / 6, size.height * 0.3),
        30 + i * 10,
        circlePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
