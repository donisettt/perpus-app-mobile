import 'package:get/get.dart';
import '../../../data/models/book_model.dart';
import '../../../data/services/api_service.dart';

class CategoryController extends GetxController {
  final apiService = ApiService();

  var categoryName = ''.obs;
  var categoryQuery = ''.obs;
  var books = <Book>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Get parameters from navigation
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      categoryName.value = args['name'] ?? 'Category';
      categoryQuery.value = args['query'] ?? '';
      loadBooks();
    }
  }

  Future<void> loadBooks() async {
    if (categoryQuery.value.isEmpty) return;

    isLoading.value = true;
    try {
      final fetchedBooks = await apiService.searchBooks(
        categoryQuery.value,
        maxResults: 20,
      );
      books.value = fetchedBooks;
    } catch (e) {
      print('Error loading category books: $e');
      Get.snackbar(
        'Error',
        'Failed to load books for this category',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshBooks() async {
    await loadBooks();
  }
}
