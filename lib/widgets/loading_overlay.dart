import 'package:flutter/material.dart';

class LoadingOverlay extends StatelessWidget {
  final Widget child;
  final bool isLoading;

  const LoadingOverlay({
    super.key,
    required this.child,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Container(
            color: Colors.black.withValues(alpha: 0.7),
            child: const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF00D4AA),
                strokeWidth: 3,
              ),
            ),
          ),
      ],
    );
  }
}

class LoadingEffect extends StatelessWidget {
  final Widget child;
  final bool isLoading;

  const LoadingEffect({
    super.key,
    required this.child,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF00D4AA),
                strokeWidth: 3,
              ),
            )
          : child,
    );
  }
}

