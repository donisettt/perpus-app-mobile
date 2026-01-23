import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/library_model.dart';
import '../../../theme/app_colors.dart';
import '../controllers/library_controller.dart';
import 'widgets/book_detail_sheet.dart';
import 'widgets/progress_update_sheet.dart';

class LibraryView extends GetView<LibraryController> {
  const LibraryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildStatistics(),
            _buildFilterTabs(),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                return RefreshIndicator(
                  onRefresh: controller.refreshData,
                  child: _buildBooksList(),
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
              Icons.library_books_rounded,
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
                  'My Library',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Your personal collection',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics() {
    return Container(
      margin: const EdgeInsets.all(24),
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
      child: Obx(
        () => Row(
          children: [
            _buildStatItem(
              'Total',
              controller.totalBooks.value.toString(),
              Icons.auto_stories_rounded,
              AppColors.primary,
            ),
            _buildDivider(),
            _buildStatItem(
              'Reading',
              controller.readingCount.value.toString(),
              Icons.menu_book_rounded,
              Colors.blue,
            ),
            _buildDivider(),
            _buildStatItem(
              'Completed',
              controller.completedCount.value.toString(),
              Icons.check_circle_rounded,
              Colors.green,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 40,
      color: Colors.grey.shade200,
      margin: const EdgeInsets.symmetric(horizontal: 8),
    );
  }

  Widget _buildFilterTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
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
            _buildFilterTab('All', 'all'),
            _buildFilterTab('Reading', 'reading'),
            _buildFilterTab('Completed', 'completed'),
            _buildFilterTab('Wishlist', 'wishlist'),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTab(String label, String value) {
    return Obx(() {
      final isActive = controller.currentFilter.value == value;
      return Expanded(
        child: GestureDetector(
          onTap: () => controller.changeFilter(value),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                color: isActive ? Colors.white : Colors.grey.shade600,
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildBooksList() {
    return Obx(() {
      controller.currentFilter.value;
      controller.allBooks.length;

      final books = controller.filteredBooks;

      if (books.isEmpty) {
        return _buildEmptyState();
      }

      return ListView.separated(
        padding: const EdgeInsets.all(24),
        itemCount: books.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          return _buildBookCard(books[index]);
        },
      );
    });
  }

  Widget _buildBookCard(LibraryBook book) {
    return GestureDetector(
      onTap: () => _showBookDetail(book),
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
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Book Cover
                Container(
                  width: 90,
                  height: 130,
                  margin: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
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
                            size: 40,
                            color: Colors.grey.shade400,
                          ),
                        )
                      : null,
                ),

                // Book Info
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 12, 12, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Status Badge
                        _buildStatusBadge(book.status),
                        const SizedBox(height: 8),

                        // Title
                        Text(
                          book.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.text,
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),

                        // Author
                        Text(
                          book.author,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 12),

                        // Progress Bar (if reading)
                        if (book.status == 'reading' && book.totalPages != null)
                          _buildProgressIndicator(book),

                        // Last Read Date
                        if (book.lastReadAt != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.access_time_rounded,
                                  size: 14,
                                  color: Colors.grey.shade500,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _formatDate(book.lastReadAt!),
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // Action Menu
                PopupMenuButton<String>(
                  icon: Icon(
                    Icons.more_vert_rounded,
                    color: Colors.grey.shade600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  onSelected: (value) => _handleMenuAction(value, book),
                  itemBuilder: (context) => [
                    if (book.status == 'reading')
                      const PopupMenuItem(
                        value: 'update_progress',
                        child: Row(
                          children: [
                            Icon(Icons.timeline_rounded, size: 20),
                            SizedBox(width: 12),
                            Text('Update Progress'),
                          ],
                        ),
                      ),
                    if (book.status != 'reading')
                      const PopupMenuItem(
                        value: 'start_reading',
                        child: Row(
                          children: [
                            Icon(Icons.play_arrow_rounded, size: 20),
                            SizedBox(width: 12),
                            Text('Start Reading'),
                          ],
                        ),
                      ),
                    if (book.status != 'completed')
                      const PopupMenuItem(
                        value: 'mark_completed',
                        child: Row(
                          children: [
                            Icon(Icons.check_circle_rounded, size: 20),
                            SizedBox(width: 12),
                            Text('Mark as Completed'),
                          ],
                        ),
                      ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(
                            Icons.delete_outline_rounded,
                            size: 20,
                            color: Colors.red,
                          ),
                          SizedBox(width: 12),
                          Text('Delete', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    String label;
    IconData icon;

    switch (status) {
      case 'reading':
        color = Colors.blue;
        label = 'Reading';
        icon = Icons.menu_book_rounded;
        break;
      case 'completed':
        color = Colors.green;
        label = 'Completed';
        icon = Icons.check_circle_rounded;
        break;
      case 'wishlist':
        color = Colors.orange;
        label = 'Wishlist';
        icon = Icons.bookmark_rounded;
        break;
      default:
        color = Colors.grey;
        label = 'Unknown';
        icon = Icons.help_outline_rounded;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(LibraryBook book) {
    final progress = book.progress;
    final percentage = (progress * 100).toInt();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Page ${book.currentPage ?? 0} of ${book.totalPages}',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '$percentage%',
              style: TextStyle(
                fontSize: 11,
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            minHeight: 6,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Obx(() {
      String message;
      IconData icon;

      switch (controller.currentFilter.value) {
        case 'reading':
          message = 'No books currently reading';
          icon = Icons.menu_book_rounded;
          break;
        case 'completed':
          message = 'No completed books yet';
          icon = Icons.check_circle_outline_rounded;
          break;
        case 'wishlist':
          message = 'Your wishlist is empty';
          icon = Icons.bookmark_outline_rounded;
          break;
        default:
          message = 'Your library is empty';
          icon = Icons.library_books_outlined;
      }

      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 50, color: Colors.grey.shade400),
            ),
            const SizedBox(height: 24),
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Start adding books to your collection',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
      );
    });
  }

  void _handleMenuAction(String action, LibraryBook book) {
    switch (action) {
      case 'update_progress':
        _showProgressUpdate(book);
        break;
      case 'start_reading':
        controller.updateBookStatus(book.id!, 'reading');
        break;
      case 'mark_completed':
        controller.updateBookStatus(book.id!, 'completed');
        break;
      case 'delete':
        controller.showDeleteDialog(book);
        break;
    }
  }

  void _showBookDetail(LibraryBook book) {
    Get.bottomSheet(
      BookDetailSheet(book: book),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  void _showProgressUpdate(LibraryBook book) {
    Get.bottomSheet(
      ProgressUpdateSheet(book: book),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
