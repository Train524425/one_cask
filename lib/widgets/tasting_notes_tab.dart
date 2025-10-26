import 'package:flutter/material.dart';
import '../models/bottle_detail.dart';
import '../theme/colors.dart';

class TastingNotesTab extends StatelessWidget {
  final BottleDetail bottle;

  const TastingNotesTab({super.key, required this.bottle});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildVideoPlayer(),
          const SizedBox(height: 24),
          _buildTastingNotesHeader(),
          const SizedBox(height: 24),
          _buildTastingSection('Nose', bottle.nose),
          const SizedBox(height: 20),
          _buildTastingSection('Palate', bottle.palate),
          const SizedBox(height: 20),
          _buildTastingSection('Finish', bottle.finishNotes),
          const SizedBox(height: 24),
          _buildYourNotesSection(),
          const SizedBox(height: 100), // Space for the bottom button
        ],
      ),
    );
  }

  Widget _buildVideoPlayer() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surfaceSecondary,
        borderRadius: BorderRadius.zero,
      ),
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                color: AppColors.textPrimary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_arrow,
                color: AppColors.textInverse,
                size: 32,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTastingNotesHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tasting notes',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'by ${bottle.tastingNotesBy}',
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildTastingSection(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildYourNotesSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.surfaceSecondary,
        borderRadius: BorderRadius.zero,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Your notes',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.arrow_back_ios,
                color: AppColors.textSecondary,
                size: 16,
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTastingSection('Nose', 'Description'),
          const SizedBox(height: 16),
          _buildTastingSection('Palate', 'Description'),
          const SizedBox(height: 16),
          _buildTastingSection('Finish', 'Description'),
        ],
      ),
    );
  }
}
