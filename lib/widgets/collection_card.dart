import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/collection_item.dart';
import '../pages/bottle_detail_page.dart';
import '../models/bottle_detail.dart';
import '../theme/colors.dart';

class CollectionCard extends StatefulWidget {
  final CollectionItem item;
  final int index;

  const CollectionCard({super.key, required this.item, required this.index});

  @override
  State<CollectionCard> createState() => _CollectionCardState();
}

class _CollectionCardState extends State<CollectionCard>
    with TickerProviderStateMixin {
  AnimationController? _controller;
  AnimationController? _tapController;
  Animation<double>? _scaleAnimation;
  Animation<double>? _fadeAnimation;
  Animation<double>? _tapScaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _tapController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller!, curve: Curves.easeOutCubic),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller!,
        curve: const Interval(0.3, 1.0, curve: Curves.easeIn),
      ),
    );

    _tapScaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _tapController!, curve: Curves.easeInOut),
    );

    // Stagger the animation based on index
    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) {
        _controller?.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    _tapController?.dispose();
    super.dispose();
  }

  void _navigateToDetailPage(BuildContext context) async {
    // Show loading overlay
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
          strokeWidth: 3,
        ),
      ),
    );

    // Create a mock BottleDetail from CollectionItem
    final bottleDetail = BottleDetail(
      id: widget.item.id,
      name: widget.item.name,
      year: widget.item.year,
      number: widget.item.number,
      series: widget.item.series,
      imagePath: widget.item.imagePath,
      distillery: 'Springbank Distillery',
      region: 'Campbeltown',
      country: 'Scotland',
      type: 'Single Malt Whisky',
      ageStatement: '18 years',
      filled: '2010',
      bottled: '2023',
      caskNumber: '2504',
      abv: '46%',
      size: '700ml',
      finish: 'American Oak',
      tastingNotesVideo: 'video_url',
      tastingNotesBy: 'Charles MacLean MBE',
      nose:
          'Rich and complex with notes of honey, vanilla, and subtle smoke. The aroma reveals layers of dried fruit and a hint of sea salt.',
      palate:
          'Smooth and full-bodied with flavors of caramel, dark chocolate, and oak. The taste develops into spicy notes with a touch of peat.',
      finishNotes:
          'Long and warming finish with lingering sweetness and a gentle smoky aftertaste that fades beautifully.',
      history: [
        HistoryEvent(
          label: 'Production',
          title: 'Distillation Complete',
          description:
              'The whisky was distilled using traditional methods and aged in carefully selected oak casks.',
          attachments: ['image1.jpg', 'image2.jpg', 'image3.jpg'],
        ),
        HistoryEvent(
          label: 'Aging',
          title: 'Cask Selection',
          description:
              'Selected premium American oak casks for aging to enhance the whisky\'s character and complexity.',
          attachments: ['cask1.jpg', 'cask2.jpg'],
        ),
      ],
    );

    // Simulate loading delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Dismiss loading dialog
    if (context.mounted) {
      Navigator.of(context).pop();
    }

    if (context.mounted) {
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              BottleDetailPage(bottle: bottleDetail),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            // Zoom-in effect with scale and fade
            const curve = Curves.easeInOutCubic;

            // Scale animation - starts small and grows to full size
            final scaleAnimation = Tween<double>(
              begin: 0.0,
              end: 1.0,
            ).chain(CurveTween(curve: curve));

            // Fade animation - starts transparent and becomes opaque
            final fadeAnimation = Tween<double>(
              begin: 0.0,
              end: 1.0,
            ).chain(CurveTween(curve: Curves.easeIn));

            // Scale transition for zoom effect
            final scaleTransition = ScaleTransition(
              scale: animation.drive(scaleAnimation),
              child: child,
            );

            // Fade transition for smooth appearance
            return FadeTransition(
              opacity: animation.drive(fadeAnimation),
              child: scaleTransition,
            );
          },
          transitionDuration: const Duration(milliseconds: 600),
          reverseTransitionDuration: const Duration(milliseconds: 400),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Return a simple container if animations aren't initialized yet
    if (_scaleAnimation == null ||
        _fadeAnimation == null ||
        _tapScaleAnimation == null) {
      return Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.zero,
        ),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    return ScaleTransition(
      scale: _scaleAnimation!,
      child: FadeTransition(
        opacity: _fadeAnimation!,
        child: ScaleTransition(
          scale: _tapScaleAnimation!,
          child: GestureDetector(
            onTapDown: (_) => _tapController?.forward(),
            onTapUp: (_) => _tapController?.reverse(),
            onTapCancel: () => _tapController?.reverse(),
            onTap: () {
              _navigateToDetailPage(context);
            },
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.zero,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceTertiary.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.zero,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.zero,
                        child: Image.asset(
                          widget.item.imagePath,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: AppColors.placeholder,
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
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.item.name,
                          style: GoogleFonts.ebGaramond(
                            color: AppColors.textPrimary,
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0,
                            height:
                                1.2727, // 28px / 22px = 1.2727 (line-height in Flutter is multiplier)
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${widget.item.year} ${widget.item.number}',
                          style: GoogleFonts.ebGaramond(
                            color: AppColors.textSecondary,
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0,
                            height:
                                1.2727, // 28px / 22px = 1.2727 (line-height in Flutter is multiplier)
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.item.series,
                          style: const TextStyle(
                            color: AppColors.textTertiary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
