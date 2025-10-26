import 'package:flutter/material.dart';
import 'dart:math';
import 'package:google_fonts/google_fonts.dart';
import '../models/bottle_detail.dart';
import '../widgets/detail_tabs.dart';
import '../widgets/details_tab.dart';
import '../widgets/tasting_notes_tab.dart';
import '../widgets/history_tab.dart';
import '../theme/colors.dart';

class BottleDetailPage extends StatefulWidget {
  final BottleDetail bottle;
  final Widget? customBackground;

  const BottleDetailPage({
    super.key,
    required this.bottle,
    this.customBackground,
  });

  @override
  State<BottleDetailPage> createState() => _BottleDetailPageState();
}

class _BottleDetailPageState extends State<BottleDetailPage>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _tabController = TabController(length: 3, vsync: this);

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        _pageController.animateToPage(
          _tabController.index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background - use custom background if provided, otherwise use detail_background.png
          Positioned.fill(
            child:
                widget.customBackground ??
                Container(
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                      image: AssetImage('assets/images/detail_background.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
          ),
          // Main content
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeader(),
                  _buildGenuineProductSection(),
                  _buildProductImage(),
                  _buildDetailsCard(),
                  _buildAddToCollectionButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Genesis Collection',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Color(0xFF0B1519),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.close,
                color: AppColors.textPrimary,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductImage() {
    return Container(
      height: 250,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Center(
        child: Image.asset(
          widget.bottle.imagePath,
          height: 230,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 230,
              decoration: const BoxDecoration(
                color: AppColors.placeholder,
                borderRadius: BorderRadius.zero,
              ),
              child: const Center(
                child: Icon(
                  Icons.image_not_supported,
                  color: AppColors.textTertiary,
                  size: 48,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDetailsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.zero,
      ),
      child: Column(
        children: [
          // Product identification
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bottle ${widget.bottle.series}',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: widget.bottle.name,
                        style: GoogleFonts.ebGaramond(
                          color: AppColors.textPrimary,
                          fontSize: 32,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0,
                          height: 1.25, // 40px / 32px = 1.25
                        ),
                      ),
                      const TextSpan(text: ' '),
                      TextSpan(
                        text: '${widget.bottle.ageStatement} old',
                        style: GoogleFonts.ebGaramond(
                          color: AppColors.accent,
                          fontSize: 32,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0,
                          height: 1.25, // 40px / 32px = 1.25
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.bottle.number,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          // Tab navigation
          DetailTabs(
            tabController: _tabController,
            onTabChanged: (index) {
              // Tab changed
            },
          ),
          // Tab content
          Container(
            constraints: BoxConstraints(
              minHeight: 200,
              maxHeight: MediaQuery.of(context).size.height * 0.4,
            ),
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                _tabController.animateTo(index);
              },
              children: [
                DetailsTab(bottle: widget.bottle),
                TastingNotesTab(bottle: widget.bottle),
                HistoryTab(bottle: widget.bottle),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenuineProductSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Color(0xFF0B1519),
        borderRadius: BorderRadius.zero,
      ),
      child: Row(
        children: [
          Image.asset(
            'assets/images/genuine-icon.png',
            width: 16,
            height: 16,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: AppColors.warning,
                  shape: BoxShape.circle,
                ),
              );
            },
          ),
          const SizedBox(width: 8),
          const Text(
            'Genuine Bottle (Unopened)',
            style: TextStyle(color: AppColors.textPrimary, fontSize: 14),
          ),
          const Spacer(),
          const Icon(
            Icons.keyboard_arrow_down,
            color: AppColors.accent,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildAddToCollectionButton() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: ElevatedButton.icon(
        onPressed: () {
          // TODO: Add to collection logic
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: AppColors.textInverse,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
        icon: const Icon(Icons.add, size: 20),
        label: Text(
          'Add to my collection',
          style: GoogleFonts.ebGaramond(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.001, // 0.1%
            height: 1.5, // 24px / 16px = 1.5
          ),
        ),
      ),
    );
  }
}

class BackgroundWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.surfaceTertiary.withValues(alpha: 0.15)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    // Draw subtle background waves
    _drawBackgroundWaves(canvas, size, paint);
  }

  void _drawBackgroundWaves(Canvas canvas, Size size, Paint paint) {
    final lineCount = 8;
    final spacing = size.height / lineCount;

    for (int i = 0; i < lineCount; i++) {
      final y = i * spacing;

      final path = Path();
      path.moveTo(0, y);

      for (double x = 0; x <= size.width; x += 4) {
        final normalizedX = x / size.width;

        // Gentle waves for background
        final wave1 = sin(normalizedX * 2 * pi) * 3;
        final wave2 = sin(normalizedX * 4 * pi) * 1.5;

        final waveY = y + wave1 + wave2;
        path.lineTo(x, waveY);
      }

      // Very subtle opacity
      final opacity = (1.0 - (i / lineCount)) * 0.1;
      paint.color = AppColors.surfaceTertiary.withValues(alpha: opacity);

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
