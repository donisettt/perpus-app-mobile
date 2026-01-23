import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart';
import '../../../data/models/library_model.dart';
import '../../../data/services/db_helper.dart';

class LibraryController extends GetxController {
  final box = GetStorage();
  final dbHelper = DbHelper();

  var isLoading = false.obs;
  var currentFilter = 'all'.obs;

  // Library books lists
  var allBooks = <LibraryBook>[].obs;
  var readingBooks = <LibraryBook>[].obs;
  var completedBooks = <LibraryBook>[].obs;
  var wishlistBooks = <LibraryBook>[].obs;

  // Statistics
  var totalBooks = 0.obs;
  var readingCount = 0.obs;
  var completedCount = 0.obs;
  var wishlistCount = 0.obs;

  int get userId => box.read('userId') ?? 0;

  @override
  void onInit() {
    super.onInit();
    loadLibraryBooks();
    loadStatistics();
  }

  // Load all library books
  Future<void> loadLibraryBooks() async {
    if (userId == 0) return;

    isLoading.value = true;
    try {
      allBooks.value = await dbHelper.getLibraryBooks(userId);

      // Filter books by status
      readingBooks.value = allBooks
          .where((b) => b.status == 'reading')
          .toList();
      completedBooks.value = allBooks
          .where((b) => b.status == 'completed')
          .toList();
      wishlistBooks.value = allBooks
          .where((b) => b.status == 'wishlist')
          .toList();
    } catch (e) {
      print('Error loading library books: $e');
      Get.snackbar(
        'Error',
        'Gagal memuat koleksi buku',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Load statistics
  Future<void> loadStatistics() async {
    if (userId == 0) return;

    try {
      final stats = await dbHelper.getLibraryStats(userId);
      totalBooks.value = stats['total'] ?? 0;
      readingCount.value = stats['reading'] ?? 0;
      completedCount.value = stats['completed'] ?? 0;
      wishlistCount.value = stats['wishlist'] ?? 0;
    } catch (e) {
      print('Error loading statistics: $e');
    }
  }

  // Get filtered books based on current filter
  List<LibraryBook> get filteredBooks {
    switch (currentFilter.value) {
      case 'reading':
        return readingBooks;
      case 'completed':
        return completedBooks;
      case 'wishlist':
        return wishlistBooks;
      default:
        return allBooks;
    }
  }

  // Change filter
  void changeFilter(String filter) {
    currentFilter.value = filter;
  }

  // Add book to library
  Future<bool> addToLibrary({
    required String bookId,
    required String title,
    required String author,
    String? coverUrl,
    String? description,
    String status = 'wishlist',
    int? totalPages,
  }) async {
    if (userId == 0) {
      Get.snackbar(
        'Error',
        'User tidak ditemukan',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    try {
      // Check if book already exists
      final exists = await dbHelper.isBookInLibrary(userId, bookId);
      if (exists) {
        Get.snackbar(
          'Info',
          'Buku sudah ada di koleksi Anda',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange.shade100,
          colorText: Colors.orange.shade900,
        );
        return false;
      }

      final book = LibraryBook(
        userId: userId,
        bookId: bookId,
        title: title,
        author: author,
        coverUrl: coverUrl,
        description: description,
        status: status,
        totalPages: totalPages,
        currentPage: status == 'reading' ? 0 : null,
        category: null,
      );

      await dbHelper.addToLibrary(book);
      await loadLibraryBooks();
      await loadStatistics();

      Get.snackbar(
        'Berhasil',
        'Buku ditambahkan ke koleksi',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green.shade900,
      );
      return true;
    } catch (e) {
      print('Error adding to library: $e');
      Get.snackbar(
        'Error',
        'Gagal menambahkan buku',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
      );
      return false;
    }
  }

  // Update book status
  Future<void> updateBookStatus(int bookId, String newStatus) async {
    try {
      await dbHelper.updateBookStatus(bookId, newStatus);
      await loadLibraryBooks();
      await loadStatistics();

      String message = '';
      switch (newStatus) {
        case 'reading':
          message = 'Mulai membaca buku';
          break;
        case 'completed':
          message = 'Buku selesai dibaca';
          break;
        case 'wishlist':
          message = 'Dipindahkan ke wishlist';
          break;
      }

      Get.snackbar(
        'Berhasil',
        message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green.shade900,
      );
    } catch (e) {
      print('Error updating book status: $e');
      Get.snackbar(
        'Error',
        'Gagal mengubah status buku',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Update reading progress
  Future<void> updateProgress(int bookId, int currentPage) async {
    try {
      final book = await dbHelper.getLibraryBook(bookId);
      if (book == null) return;

      String status = 'reading';
      if (book.totalPages != null && currentPage >= book.totalPages!) {
        status = 'completed';
      }

      await dbHelper.updateReadingProgress(bookId, currentPage, status);
      await loadLibraryBooks();
      await loadStatistics();

      if (status == 'completed') {
        Get.snackbar(
          'Selamat! 🎉',
          'Anda telah menyelesaikan buku ini',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      print('Error updating progress: $e');
    }
  }

  // Update book notes
  Future<void> updateNotes(int bookId, String notes) async {
    try {
      await dbHelper.updateBookNotes(bookId, notes);
      await loadLibraryBooks();

      Get.snackbar(
        'Berhasil',
        'Catatan berhasil disimpan',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green.shade900,
      );
    } catch (e) {
      print('Error updating notes: $e');
      Get.snackbar(
        'Error',
        'Gagal menyimpan catatan',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Remove book from library
  Future<void> removeFromLibrary(int bookId) async {
    try {
      await dbHelper.removeFromLibrary(bookId);
      await loadLibraryBooks();
      await loadStatistics();

      Get.snackbar(
        'Berhasil',
        'Buku dihapus dari koleksi',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green.shade900,
      );
    } catch (e) {
      print('Error removing from library: $e');
      Get.snackbar(
        'Error',
        'Gagal menghapus buku',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Show delete confirmation dialog
  void showDeleteDialog(LibraryBook book) {
    Get.dialog(
      AlertDialog(
        title: const Text('Hapus Buku'),
        content: Text(
          'Apakah Anda yakin ingin menghapus "${book.title}" dari koleksi?',
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Get.back();
              removeFromLibrary(book.id!);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  // Refresh data
  Future<void> refreshData() async {
    await loadLibraryBooks();
    await loadStatistics();
  }
}
