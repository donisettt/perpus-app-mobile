import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/book_model.dart';
import '../../../theme/app_colors.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Column(
          children: [
            // Premium App Bar
            Container(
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
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 16.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary,
                            AppColors.primary.withOpacity(0.7),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.auto_stories_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),

                    Obx(
                      () => Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F1F3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            _tabItem(
                              "Books",
                              controller.currentTabIndex.value == 0,
                              0,
                            ),
                            _tabItem(
                              "Novel",
                              controller.currentTabIndex.value == 1,
                              1,
                            ),
                            _tabItem(
                              "Comic",
                              controller.currentTabIndex.value == 2,
                              2,
                            ),
                          ],
                        ),
                      ),
                    ),

                    Stack(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0F1F3),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.notifications_none_rounded,
                            color: AppColors.text,
                            size: 22,
                          ),
                        ),
                        Positioned(
                          right: 10,
                          top: 10,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Scrollable Content
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                return RefreshIndicator(
                  onRefresh: controller.refreshData,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: _buildContentBasedOnTab(),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentBasedOnTab() {
    return Obx(() {
      switch (controller.currentTabIndex.value) {
        case 1:
          return _buildNovelsContent();
        case 2:
          return _buildComicsContent();
        default:
          return _buildBooksContent();
      }
    });
  }

  Widget _buildBooksContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        _buildBanner(),
        const SizedBox(height: 24),
        _buildSearchBar(),
        const SizedBox(height: 28),
        _sectionHeader("Explore by categories", showSeeAll: true),
        const SizedBox(height: 16),
        _buildCategories(),
        const SizedBox(height: 28),
        _sectionHeader("Class XI books just for you!", showSeeAll: true),
        const SizedBox(height: 16),
        Obx(() => _bookList(controller.classXiBooks)),
        const SizedBox(height: 28),
        _premiumSection(controller.premiumBooks),
        const SizedBox(height: 28),
        _sectionHeader("Most borrowed books", showSeeAll: true),
        const SizedBox(height: 16),
        Obx(() => _bookList(controller.popularBooks)),
        const SizedBox(height: 28),
        _sectionHeader("New books in library", showSeeAll: true),
        const SizedBox(height: 16),
        Obx(() => _bookList(controller.newBooks)),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildNovelsContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        _buildBanner(title: "Explore amazing\nstories", emoji: "📖"),
        const SizedBox(height: 24),
        _buildSearchBar(),
        const SizedBox(height: 28),
        _sectionHeader("Explore by genres", showSeeAll: true),
        const SizedBox(height: 16),
        _buildCategories(),
        const SizedBox(height: 28),
        _sectionHeader("Featured novels for you!", showSeeAll: true),
        const SizedBox(height: 16),
        Obx(() => _bookList(controller.featuredNovels)),
        const SizedBox(height: 28),
        _premiumSection(controller.premiumNovels),
        const SizedBox(height: 28),
        _sectionHeader("Trending novels", showSeeAll: true),
        const SizedBox(height: 16),
        Obx(() => _bookList(controller.popularNovels)),
        const SizedBox(height: 28),
        _sectionHeader("New release novels", showSeeAll: true),
        const SizedBox(height: 16),
        Obx(() => _bookList(controller.newNovels)),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildComicsContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        _buildBanner(title: "Discover visual\nadventures", emoji: "🎨"),
        const SizedBox(height: 24),
        _buildSearchBar(),
        const SizedBox(height: 28),
        _sectionHeader("Explore by genres", showSeeAll: true),
        const SizedBox(height: 16),
        _buildCategories(),
        const SizedBox(height: 28),
        _sectionHeader("Featured comics for you!", showSeeAll: true),
        const SizedBox(height: 16),
        Obx(() => _bookList(controller.featuredComics)),
        const SizedBox(height: 28),
        _premiumSection(controller.premiumComics),
        const SizedBox(height: 28),
        _sectionHeader("Popular comics", showSeeAll: true),
        const SizedBox(height: 16),
        Obx(() => _bookList(controller.popularComics)),
        const SizedBox(height: 28),
        _sectionHeader("New release comics", showSeeAll: true),
        const SizedBox(height: 16),
        Obx(() => _bookList(controller.newComics)),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildBanner({String? title, String? emoji}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24.0),
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "${emoji ?? '📚'} Baca",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title ?? "Explore the world\nthrough books",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _dot(isActive: true, isWhite: true),
                    _dot(isWhite: true),
                    _dot(isWhite: true),
                    _dot(isWhite: true),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Icon(
              Icons.menu_book_rounded,
              size: 90,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          onSubmitted: (value) => controller.searchBooks(value),
          decoration: InputDecoration(
            hintText: "Search any books...",
            hintStyle: TextStyle(color: Colors.grey.shade400),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: Colors.grey.shade400,
              size: 24,
            ),
            suffixIcon: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.tune_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return Obx(
      () => SizedBox(
        height: 110,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          scrollDirection: Axis.horizontal,
          itemCount: controller.categories.length,
          separatorBuilder: (context, index) => const SizedBox(width: 14),
          itemBuilder: (context, index) {
            var cat = controller.categories[index];
            return GestureDetector(
              onTap: () => controller.navigateToCategory(cat),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      IconData(cat['icon'], fontFamily: 'MaterialIcons'),
                      color: AppColors.primary,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: 64,
                    child: Text(
                      cat['name'],
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                        height: 1.2,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _tabItem(String text, bool isActive, int index) {
    return GestureDetector(
      onTap: () => controller.changeContentTab(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            color: isActive ? AppColors.text : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(String title, {bool showSeeAll = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
              letterSpacing: -0.5,
            ),
          ),
          if (showSeeAll)
            Row(
              children: [
                Text(
                  "See All",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 12,
                  color: AppColors.primary,
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _premiumSection(RxList<Book> books) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.workspace_premium_rounded,
                    color: Colors.orange,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Premium for membership",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5D4037),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Unlock exclusive books & features",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.brown.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Colors.orange.shade700,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Obx(() => _bookList(books, isPremium: true)),
      ],
    );
  }

  Widget _bookList(List<Book> books, {bool isPremium = false}) {
    if (books.isEmpty) {
      return SizedBox(
        height: 250,
        child: Center(
          child: Text(
            'No books available',
            style: TextStyle(color: Colors.grey.shade400),
          ),
        ),
      );
    }

    return SizedBox(
      height: 250,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        scrollDirection: Axis.horizontal,
        itemCount: books.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          var book = books[index];
          return Container(
            width: 145,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      height: 180,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                        color: Colors.grey.shade100,
                        image: book.coverUrl != null
                            ? DecorationImage(
                                image: NetworkImage(book.coverUrl!),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: book.coverUrl == null
                          ? Center(
                              child: Icon(
                                Icons.book_rounded,
                                size: 50,
                                color: Colors.grey.shade400,
                              ),
                            )
                          : null,
                    ),
                    if (isPremium)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                            ),
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.orange.withOpacity(0.4),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star_rounded,
                                color: Colors.white,
                                size: 12,
                              ),
                              SizedBox(width: 2),
                              Text(
                                "PRO",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: AppColors.text,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        book.author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _dot({bool isActive = false, bool isWhite = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      width: isActive ? 20 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: isActive
            ? (isWhite ? Colors.white : AppColors.primary)
            : (isWhite
                  ? Colors.white.withOpacity(0.4)
                  : Colors.grey.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
