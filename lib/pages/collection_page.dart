import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/collection_bloc.dart';
import '../bloc/collection_event.dart';
import '../bloc/collection_state.dart';
import '../widgets/collection_card.dart';
import '../widgets/bottom_navigation.dart';
import '../theme/colors.dart';

class CollectionPage extends StatefulWidget {
  const CollectionPage({super.key});

  @override
  State<CollectionPage> createState() => _CollectionPageState();
}

class _CollectionPageState extends State<CollectionPage> {
  @override
  void initState() {
    super.initState();
    context.read<CollectionBloc>().add(LoadCollectionEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: BlocBuilder<CollectionBloc, CollectionState>(
                builder: (context, state) {
                  if (state is CollectionLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                        strokeWidth: 3,
                      ),
                    );
                  }

                  if (state is CollectionError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 64,
                            color: AppColors.error,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            state.message,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              context.read<CollectionBloc>().add(
                                LoadCollectionEvent(),
                              );
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is CollectionLoaded) {
                    if (state.items.isEmpty) {
                      return const Center(
                        child: Text(
                          'No items in collection',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 16,
                          ),
                        ),
                      );
                    }

                    return RefreshIndicator(
                      onRefresh: () async {
                        context.read<CollectionBloc>().add(
                          RefreshCollectionEvent(),
                        );
                        await Future.delayed(const Duration(seconds: 1));
                      },
                      color: AppColors.primary,
                      child: CustomScrollView(
                        slivers: [
                          if (state.isOffline)
                            SliverToBoxAdapter(
                              child: Container(
                                margin: const EdgeInsets.all(16),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.offlineWarningBackground,
                                  borderRadius: BorderRadius.zero,
                                  border: Border.all(
                                    color: AppColors.offlineWarningBorder,
                                    width: 1,
                                  ),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(
                                      Icons.cloud_off,
                                      color: AppColors.warning,
                                      size: 20,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Offline mode - showing cached data',
                                      style: TextStyle(
                                        color: AppColors.warning,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          SliverPadding(
                            padding: const EdgeInsets.all(16),
                            sliver: SliverGrid(
                              gridDelegate:
                                  SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 200,
                                    crossAxisSpacing: 16,
                                    mainAxisSpacing: 16,
                                    childAspectRatio: 0.65,
                                  ),
                              delegate: SliverChildBuilderDelegate((
                                context,
                                index,
                              ) {
                                return CollectionCard(
                                  item: state.items[index],
                                  index: index,
                                );
                              }, childCount: state.items.length),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(currentIndex: 1),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'My collection',
            style: GoogleFonts.ebGaramond(
              color: AppColors.textPrimary,
              fontSize: 32,
              fontWeight: FontWeight.w500,
              letterSpacing: 0,
              height:
                  1.25, // 40px / 32px = 1.25 (line-height in Flutter is multiplier)
            ),
          ),
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Image.asset(
                  'images/bell.png',
                  width: 24,
                  height: 24,
                  color: AppColors.textPrimary,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.notifications_outlined,
                      color: AppColors.textPrimary,
                      size: 24,
                    );
                  },
                ),
              ),
              Positioned(
                right: 4,
                top: 4,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.notificationBadge,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
