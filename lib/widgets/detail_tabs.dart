import 'package:flutter/material.dart';
import '../theme/colors.dart';

class DetailTabs extends StatelessWidget {
  final TabController tabController;
  final Function(int) onTabChanged;

  const DetailTabs({
    super.key,
    required this.tabController,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 311),
      height: 32,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: Color(0xFF0E1C21),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      child: TabBar(
        controller: tabController,
        onTap: onTabChanged,
        indicator: const BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: const EdgeInsets.all(2),
        labelColor: AppColors.textInverse,
        unselectedLabelColor: AppColors.textSecondary,
        labelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.normal,
        ),
        tabs: const [
          Tab(text: 'Details'),
          Tab(text: 'Tasting notes'),
          Tab(text: 'History'),
        ],
      ),
    );
  }
}
