import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/models/book_model.dart';
import '../../../data/services/api_service.dart';
import '../../../routes/app_routes.dart';

class HomeController extends GetxController {
  final box = GetStorage();
  final apiService = ApiService();

  var currentNavIndex = 0.obs;
  var currentTabIndex = 0.obs;
  var userName = "".obs;
  var isLoading = false.obs;

  // Search related
  var searchQuery = "".obs;
  var searchResults = <Book>[].obs;
  var isSearching = false.obs;

  // Observable lists untuk books
  var classXiBooks = <Book>[].obs;
  var premiumBooks = <Book>[].obs;
  var popularBooks = <Book>[].obs;
  var newBooks = <Book>[].obs;

  // Observable lists untuk novels
  var featuredNovels = <Book>[].obs;
  var premiumNovels = <Book>[].obs;
  var popularNovels = <Book>[].obs;
  var newNovels = <Book>[].obs;

  // Observable lists untuk comics
  var featuredComics = <Book>[].obs;
  var premiumComics = <Book>[].obs;
  var popularComics = <Book>[].obs;
  var newComics = <Book>[].obs;

  // Categories dengan query yang lebih spesifik
  final List<Map<String, dynamic>> booksCategories = [
    {
      "name": "Natural\nScience",
      "icon": 0xe534,
      "query": "natural science physics chemistry biology",
    },
    {
      "name": "Social\nScience",
      "icon": 0xe4fa,
      "query": "social science sociology psychology",
    },
    {"name": "Math", "icon": 0xf686, "query": "mathematics algebra calculus"},
    {
      "name": "English\nLang",
      "icon": 0xe3e3,
      "query": "english language literature",
    },
    {"name": "History", "icon": 0xe88a, "query": "history world historical"},
  ];

  final List<Map<String, dynamic>> novelsCategories = [
    {"name": "Romance", "icon": 0xe87d, "query": "romance novel love story"},
    {
      "name": "Fantasy",
      "icon": 0xf0511,
      "query": "fantasy novel magic adventure",
    },
    {"name": "Mystery", "icon": 0xe8b6, "query": "mystery thriller detective"},
    {"name": "Sci-Fi", "icon": 0xe8f4, "query": "science fiction futuristic"},
    {"name": "Horror", "icon": 0xf02e6, "query": "horror scary supernatural"},
  ];

  final List<Map<String, dynamic>> comicsCategories = [
    {"name": "Action", "icon": 0xe071, "query": "action comic superhero"},
    {"name": "Adventure", "icon": 0xe530, "query": "adventure comic journey"},
    {"name": "Comedy", "icon": 0xe7f2, "query": "comedy comic funny humor"},
    {"name": "Drama", "icon": 0xe8cc, "query": "drama comic emotional"},
    {
      "name": "Slice of\nLife",
      "icon": 0xe7ee,
      "query": "slice of life daily comic",
    },
  ];

  // Getter untuk mendapatkan kategori berdasarkan tab aktif
  List<Map<String, dynamic>> get categories {
    switch (currentTabIndex.value) {
      case 1:
        return novelsCategories;
      case 2:
        return comicsCategories;
      default:
        return booksCategories;
    }
  }

  @override
  void onInit() {
    super.onInit();
    userName.value = box.read('userName') ?? "User";
    loadAllBooks();
  }

  // Load semua data berdasarkan tab
  Future<void> loadAllBooks() async {
    isLoading.value = true;

    try {
      switch (currentTabIndex.value) {
        case 1: // Novels
          await loadAllNovels();
          break;
        case 2: // Comics
          await loadAllComics();
          break;
        default: // Books
          await loadAllBooksData();
      }
    } catch (e) {
      print('Error loading content: $e');
      Get.snackbar(
        'Error',
        'Gagal memuat data',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Load data Books
  Future<void> loadAllBooksData() async {
    await Future.wait([
      loadClassXiBooks(),
      loadPremiumBooks(),
      loadPopularBooks(),
      loadNewBooks(),
    ]);
  }

  // Load data Novels
  Future<void> loadAllNovels() async {
    await Future.wait([
      loadFeaturedNovels(),
      loadPremiumNovels(),
      loadPopularNovels(),
      loadNewNovels(),
    ]);
  }

  // Load data Comics
  Future<void> loadAllComics() async {
    await Future.wait([
      loadFeaturedComics(),
      loadPremiumComics(),
      loadPopularComics(),
      loadNewComics(),
    ]);
  }

  // Books Methods
  Future<void> loadClassXiBooks() async {
    try {
      final books = await apiService.fetchBooksByCategory(
        'education',
        maxResults: 6,
      );
      classXiBooks.value = books;
    } catch (e) {
      print('Error loading Class XI books: $e');
    }
  }

  Future<void> loadPremiumBooks() async {
    try {
      final books = await apiService.fetchBooksByCategory(
        'bestseller',
        maxResults: 6,
      );
      premiumBooks.value = books;
    } catch (e) {
      print('Error loading premium books: $e');
    }
  }

  Future<void> loadPopularBooks() async {
    try {
      final books = await apiService.fetchPopularBooks(maxResults: 6);
      popularBooks.value = books;
    } catch (e) {
      print('Error loading popular books: $e');
    }
  }

  Future<void> loadNewBooks() async {
    try {
      final books = await apiService.fetchNewBooks(maxResults: 6);
      newBooks.value = books;
    } catch (e) {
      print('Error loading new books: $e');
    }
  }

  // Novels Methods
  Future<void> loadFeaturedNovels() async {
    try {
      final novels = await apiService.fetchNovelsByCategory(
        'fiction',
        maxResults: 6,
      );
      featuredNovels.value = novels;
    } catch (e) {
      print('Error loading featured novels: $e');
    }
  }

  Future<void> loadPremiumNovels() async {
    try {
      final novels = await apiService.fetchNovelsByCategory(
        'bestseller fiction',
        maxResults: 6,
      );
      premiumNovels.value = novels;
    } catch (e) {
      print('Error loading premium novels: $e');
    }
  }

  Future<void> loadPopularNovels() async {
    try {
      final novels = await apiService.fetchNovelsByCategory(
        'popular fiction',
        maxResults: 6,
      );
      popularNovels.value = novels;
    } catch (e) {
      print('Error loading popular novels: $e');
    }
  }

  Future<void> loadNewNovels() async {
    try {
      final novels = await apiService.fetchNovelsByCategory(
        'new release fiction',
        maxResults: 6,
      );
      newNovels.value = novels;
    } catch (e) {
      print('Error loading new novels: $e');
    }
  }

  // Comics Methods
  Future<void> loadFeaturedComics() async {
    try {
      final comics = await apiService.fetchComicsByCategory(
        'comic',
        maxResults: 6,
      );
      featuredComics.value = comics;
    } catch (e) {
      print('Error loading featured comics: $e');
    }
  }

  Future<void> loadPremiumComics() async {
    try {
      final comics = await apiService.fetchComicsByCategory(
        'graphic novel',
        maxResults: 6,
      );
      premiumComics.value = comics;
    } catch (e) {
      print('Error loading premium comics: $e');
    }
  }

  Future<void> loadPopularComics() async {
    try {
      final comics = await apiService.fetchComicsByCategory(
        'manga',
        maxResults: 6,
      );
      popularComics.value = comics;
    } catch (e) {
      print('Error loading popular comics: $e');
    }
  }

  Future<void> loadNewComics() async {
    try {
      final comics = await apiService.fetchComicsByCategory(
        'manhwa',
        maxResults: 6,
      );
      newComics.value = comics;
    } catch (e) {
      print('Error loading new comics: $e');
    }
  }

  // Search functionality - dipanggil saat user mengetik
  void onSearchChanged(String query) {
    searchQuery.value = query;

    if (query.length >= 3) {
      searchBooks(query);
    } else {
      searchResults.clear();
      isSearching.value = false;
    }
  }

  // Clear search
  void clearSearch() {
    searchQuery.value = "";
    searchResults.clear();
    isSearching.value = false;
  }

  Future<void> searchBooks(String query) async {
    if (query.isEmpty || query.length < 3) return;

    isSearching.value = true;
    try {
      final books = await apiService.searchBooks(query, maxResults: 20);
      searchResults.value = books;
      print('Found ${books.length} books for query: $query');
    } catch (e) {
      print('Error searching books: $e');
      Get.snackbar(
        'Error',
        'Gagal mencari buku',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSearching.value = false;
    }
  }

  Future<void> refreshData() async {
    clearSearch();
    await loadAllBooks();
  }

  void changeTabIndex(int index) {
    currentNavIndex.value = index;
  }

  // Method untuk switch tab (Books, Novel, Comic)
  void changeContentTab(int index) {
    if (currentTabIndex.value == index) return;

    currentTabIndex.value = index;
    clearSearch();
    loadAllBooks();
  }

  // Method untuk navigasi ke halaman kategori
  void navigateToCategory(Map<String, dynamic> category) {
    Get.toNamed(
      Routes.CATEGORY,
      arguments: {
        'name': category['name'].toString().replaceAll('\n', ' '),
        'query': category['query'],
      },
    );
  }

  void logout() {
    box.remove('token');
    box.remove('userName');
    Get.offAllNamed(Routes.LOGIN);
  }

  List<Map<String, String>> booksToMap(List<Book> books) {
    return books
        .map(
          (book) => {
            'id': book.id,
            'title': book.title,
            'author': book.author,
            'cover':
                book.coverUrl ??
                'https://via.placeholder.com/150x200/4285F4/fff?text=${Uri.encodeComponent(book.title.substring(0, 1))}',
          },
        )
        .toList();
  }
}
