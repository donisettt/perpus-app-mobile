import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_colors.dart';
import '../controllers/statistics_controller.dart';
import 'widgets/stat_card.dart';
import 'widgets/reading_chart.dart';
import 'widgets/achievement_badge.dart';

class StatisticsView extends GetView<StatisticsController> {
  const StatisticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                return RefreshIndicator(
                  onRefresh: controller.refreshData,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),
                        _buildOverviewCards(),
                        const SizedBox(height: 32),
                        _buildMonthlyChart(),
                        const SizedBox(height: 32),
                        _buildReadingStreak(),
                        const SizedBox(height: 32),
                        _buildGenreStats(),
                        const SizedBox(height: 32),
                        _buildAchievements(),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.bar_chart_rounded,
              color: AppColors.primary,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Reading Statistics',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Track your reading journey',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Overview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 16),
          Obx(
            () => Row(
              children: [
                Expanded(
                  child: StatCard(
                    icon: Icons.check_circle_rounded,
                    iconColor: Colors.green,
                    title: 'Completed',
                    value: '${controller.totalBooksRead.value}',
                    subtitle: 'Books',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    icon: Icons.menu_book_rounded,
                    iconColor: Colors.blue,
                    title: 'Reading',
                    value: '${controller.totalBooksReading.value}',
                    subtitle: 'Books',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Obx(
            () => Row(
              children: [
                Expanded(
                  child: StatCard(
                    icon: Icons.bookmark_rounded,
                    iconColor: Colors.orange,
                    title: 'Wishlist',
                    value: '${controller.totalBooksWishlist.value}',
                    subtitle: 'Books',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    icon: Icons.auto_stories_rounded,
                    iconColor: Colors.purple,
                    title: 'Pages',
                    value: '${controller.totalPagesRead.value}',
                    subtitle: 'Read',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyChart() {
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Reading Activity',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${controller.booksThisMonth.value} this month',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ReadingChart(),
          ],
        ),
      );
    });
  }

  Widget _buildReadingStreak() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Reading Streak',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 16),
          Obx(
            () => Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.local_fire_department_rounded,
                            color: Colors.orange,
                            size: 32,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '${controller.currentStreak.value}',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Current Streak',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Container(width: 1, height: 80, color: Colors.grey.shade200),
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.emoji_events_rounded,
                            color: Colors.blue,
                            size: 32,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '${controller.longestStreak.value}',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Longest Streak',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenreStats() {
    return Obx(() {
      if (controller.genreStats.isEmpty) {
        return const SizedBox.shrink();
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Favorite Genres',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: controller.genreStats.asMap().entries.map((entry) {
                  final index = entry.key;
                  final genre = entry.value;
                  final colors = [
                    Colors.blue,
                    Colors.purple,
                    Colors.orange,
                    Colors.green,
                    Colors.pink,
                  ];
                  final color = colors[index % colors.length];

                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: index < controller.genreStats.length - 1 ? 16 : 0,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            genre['genre'] ?? 'Unknown',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.text,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${genre['count']} books',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildAchievements() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Achievements',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),
              Obx(
                () => Text(
                  '${controller.unlockedAchievements.length}/9',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Obx(
            () => Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                AchievementBadge(
                  icon: Icons.auto_stories_rounded,
                  title: 'First Book',
                  isUnlocked: controller.unlockedAchievements.contains(
                    'first_book',
                  ),
                ),
                AchievementBadge(
                  icon: Icons.bookmark_rounded,
                  title: '5 Books',
                  isUnlocked: controller.unlockedAchievements.contains(
                    '5_books',
                  ),
                ),
                AchievementBadge(
                  icon: Icons.library_books_rounded,
                  title: '10 Books',
                  isUnlocked: controller.unlockedAchievements.contains(
                    '10_books',
                  ),
                ),
                AchievementBadge(
                  icon: Icons.collections_bookmark_rounded,
                  title: '25 Books',
                  isUnlocked: controller.unlockedAchievements.contains(
                    '25_books',
                  ),
                ),
                AchievementBadge(
                  icon: Icons.stars_rounded,
                  title: '50 Books',
                  isUnlocked: controller.unlockedAchievements.contains(
                    '50_books',
                  ),
                ),
                AchievementBadge(
                  icon: Icons.local_fire_department_rounded,
                  title: '7 Day Streak',
                  isUnlocked: controller.unlockedAchievements.contains(
                    '7_day_streak',
                  ),
                ),
                AchievementBadge(
                  icon: Icons.whatshot_rounded,
                  title: '30 Day Streak',
                  isUnlocked: controller.unlockedAchievements.contains(
                    '30_day_streak',
                  ),
                ),
                AchievementBadge(
                  icon: Icons.speed_rounded,
                  title: 'Speed Reader',
                  isUnlocked: controller.unlockedAchievements.contains(
                    'speed_reader',
                  ),
                ),
                AchievementBadge(
                  icon: Icons.explore_rounded,
                  title: 'Genre Explorer',
                  isUnlocked: controller.unlockedAchievements.contains(
                    'genre_explorer',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
