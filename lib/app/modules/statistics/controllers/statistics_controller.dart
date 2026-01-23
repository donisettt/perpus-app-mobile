import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/services/db_helper.dart';

class StatisticsController extends GetxController {
  final box = GetStorage();
  final dbHelper = DbHelper();

  var isLoading = false.obs;

  // Statistics Data
  var totalBooksRead = 0.obs;
  var totalBooksReading = 0.obs;
  var totalBooksWishlist = 0.obs;
  var totalPagesRead = 0.obs;
  var currentStreak = 0.obs;
  var longestStreak = 0.obs;

  // Monthly data for chart (last 6 months)
  var monthlyData = <Map<String, dynamic>>[].obs;

  // Genre statistics
  var genreStats = <Map<String, dynamic>>[].obs;

  // Reading speed
  var averagePagesPerDay = 0.0.obs;
  var booksThisYear = 0.obs;
  var booksThisMonth = 0.obs;

  // Achievements
  var unlockedAchievements = <String>[].obs;

  int get userId => box.read('userId') ?? 0;

  @override
  void onInit() {
    super.onInit();
    loadStatistics();
  }

  Future<void> loadStatistics() async {
    if (userId == 0) return;

    isLoading.value = true;
    try {
      await Future.wait([
        loadBasicStats(),
        loadMonthlyData(),
        loadReadingStreak(),
        loadGenreStats(),
        loadReadingSpeed(),
        loadAchievements(),
      ]);
    } catch (e) {
      print('Error loading statistics: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadBasicStats() async {
    try {
      final stats = await dbHelper.getLibraryStats(userId);
      totalBooksRead.value = stats['completed'] ?? 0;
      totalBooksReading.value = stats['reading'] ?? 0;
      totalBooksWishlist.value = stats['wishlist'] ?? 0;

      // Calculate total pages read from completed books
      final completedBooks = await dbHelper.getCompletedBooks(userId);
      int totalPages = 0;
      for (var book in completedBooks) {
        totalPages += book.totalPages ?? 0;
      }
      totalPagesRead.value = totalPages;

      // Books this year
      final now = DateTime.now();
      final yearStart = DateTime(now.year, 1, 1);
      booksThisYear.value = await dbHelper.getBooksCompletedInPeriod(
        userId,
        yearStart,
        now,
      );

      // Books this month
      final monthStart = DateTime(now.year, now.month, 1);
      booksThisMonth.value = await dbHelper.getBooksCompletedInPeriod(
        userId,
        monthStart,
        now,
      );
    } catch (e) {
      print('Error loading basic stats: $e');
    }
  }

  Future<void> loadMonthlyData() async {
    try {
      final now = DateTime.now();
      List<Map<String, dynamic>> data = [];

      for (int i = 5; i >= 0; i--) {
        final month = DateTime(now.year, now.month - i, 1);
        final nextMonth = DateTime(now.year, now.month - i + 1, 1);

        final count = await dbHelper.getBooksCompletedInPeriod(
          userId,
          month,
          nextMonth,
        );

        data.add({'month': _getMonthName(month.month), 'books': count});
      }

      monthlyData.value = data;
    } catch (e) {
      monthlyData.value = [
        {'month': 'Aug', 'books': 0},
        {'month': 'Sep', 'books': 0},
        {'month': 'Oct', 'books': 0},
        {'month': 'Nov', 'books': 0},
        {'month': 'Dec', 'books': 0},
        {'month': 'Jan', 'books': 0},
      ];
    }
  }

  Future<void> loadReadingStreak() async {
    try {
      final streakData = await dbHelper.getReadingStreak(userId);
      currentStreak.value = streakData['current'] ?? 0;
      longestStreak.value = streakData['longest'] ?? 0;
    } catch (e) {
      print('Error loading streak: $e');
      currentStreak.value = 0;
      longestStreak.value = 0;
    }
  }

  Future<void> loadGenreStats() async {
    try {
      final genres = await dbHelper.getTopGenres(userId, limit: 5);
      genreStats.value = genres;
    } catch (e) {
      print('Error loading genre stats: $e');
      genreStats.value = [];
    }
  }

  Future<void> loadReadingSpeed() async {
    try {
      final speed = await dbHelper.getAverageReadingSpeed(userId);
      averagePagesPerDay.value = speed;
    } catch (e) {
      print('Error loading reading speed: $e');
      averagePagesPerDay.value = 0.0;
    }
  }

  Future<void> loadAchievements() async {
    List<String> achievements = [];

    // First Book
    if (totalBooksRead.value >= 1) {
      achievements.add('first_book');
    }

    // 5 Books
    if (totalBooksRead.value >= 5) {
      achievements.add('5_books');
    }

    // 10 Books
    if (totalBooksRead.value >= 10) {
      achievements.add('10_books');
    }

    // 25 Books
    if (totalBooksRead.value >= 25) {
      achievements.add('25_books');
    }

    // 50 Books
    if (totalBooksRead.value >= 50) {
      achievements.add('50_books');
    }

    // 7 Day Streak
    if (currentStreak.value >= 7) {
      achievements.add('7_day_streak');
    }

    // 30 Day Streak
    if (currentStreak.value >= 30) {
      achievements.add('30_day_streak');
    }

    // Speed Reader (100+ pages/day)
    if (averagePagesPerDay.value >= 100) {
      achievements.add('speed_reader');
    }

    // Genre Explorer (read from 3+ genres)
    if (genreStats.length >= 3) {
      achievements.add('genre_explorer');
    }

    unlockedAchievements.value = achievements;
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }

  Future<void> refreshData() async {
    await loadStatistics();
  }

  int getTotalBooks() {
    return totalBooksRead.value +
        totalBooksReading.value +
        totalBooksWishlist.value;
  }

  double getCompletionRate() {
    final total = getTotalBooks();
    if (total == 0) return 0.0;
    return (totalBooksRead.value / total * 100);
  }
}
