import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book_model.dart';

class ApiService {
  static const String _baseUrl = 'https://www.googleapis.com/books/v1';

  // Anda bisa mendapatkan API key gratis di https://console.cloud.google.com
  // Untuk demo, kita bisa menggunakan tanpa API key (dengan limit request)
  static const String? _apiKey = null; // Ganti dengan API key Anda jika ada

  // Fetch books by subject/category
  Future<List<Book>> fetchBooksByCategory(
    String category, {
    int maxResults = 10,
  }) async {
    try {
      final queryParams = {
        'q': 'subject:$category',
        'maxResults': maxResults.toString(),
        'langRestrict': 'id', // Prioritas bahasa Indonesia
        'orderBy': 'relevance',
        if (_apiKey != null) 'key': _apiKey!,
      };

      final uri = Uri.parse(
        '$_baseUrl/volumes',
      ).replace(queryParameters: queryParams);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final items = data['items'] as List<dynamic>? ?? [];

        return items.map((item) => Book.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load books: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching books by category: $e');
      return [];
    }
  }

  // Fetch novels by category
  Future<List<Book>> fetchNovelsByCategory(
    String category, {
    int maxResults = 10,
  }) async {
    try {
      final queryParams = {
        'q': '$category+subject:fiction',
        'maxResults': maxResults.toString(),
        'orderBy': 'relevance',
        'printType': 'books',
        if (_apiKey != null) 'key': _apiKey!,
      };

      final uri = Uri.parse(
        '$_baseUrl/volumes',
      ).replace(queryParameters: queryParams);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final items = data['items'] as List<dynamic>? ?? [];

        return items.map((item) => Book.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load novels: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching novels by category: $e');
      return [];
    }
  }

  // Fetch comics by category
  Future<List<Book>> fetchComicsByCategory(
    String category, {
    int maxResults = 10,
  }) async {
    try {
      final queryParams = {
        'q': category,
        'maxResults': maxResults.toString(),
        'orderBy': 'relevance',
        'printType': 'books',
        if (_apiKey != null) 'key': _apiKey!,
      };

      final uri = Uri.parse(
        '$_baseUrl/volumes',
      ).replace(queryParameters: queryParams);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final items = data['items'] as List<dynamic>? ?? [];

        return items.map((item) => Book.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load comics: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching comics by category: $e');
      return [];
    }
  }

  // Fetch books by search query
  Future<List<Book>> searchBooks(String query, {int maxResults = 10}) async {
    try {
      final queryParams = {
        'q': query,
        'maxResults': maxResults.toString(),
        'langRestrict': 'id',
        if (_apiKey != null) 'key': _apiKey!,
      };

      final uri = Uri.parse(
        '$_baseUrl/volumes',
      ).replace(queryParameters: queryParams);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final items = data['items'] as List<dynamic>? ?? [];

        return items.map((item) => Book.fromJson(item)).toList();
      } else {
        throw Exception('Failed to search books: ${response.statusCode}');
      }
    } catch (e) {
      print('Error searching books: $e');
      return [];
    }
  }

  // Fetch trending/popular books
  Future<List<Book>> fetchPopularBooks({int maxResults = 10}) async {
    try {
      final queryParams = {
        'q': 'indonesia',
        'maxResults': maxResults.toString(),
        'orderBy': 'newest',
        'langRestrict': 'id',
        if (_apiKey != null) 'key': _apiKey!,
      };

      final uri = Uri.parse(
        '$_baseUrl/volumes',
      ).replace(queryParameters: queryParams);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final items = data['items'] as List<dynamic>? ?? [];

        return items.map((item) => Book.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load popular books: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching popular books: $e');
      return [];
    }
  }

  // Fetch new releases
  Future<List<Book>> fetchNewBooks({int maxResults = 10}) async {
    try {
      final currentYear = DateTime.now().year;
      final queryParams = {
        'q': 'indonesia',
        'maxResults': maxResults.toString(),
        'orderBy': 'newest',
        'langRestrict': 'id',
        if (_apiKey != null) 'key': _apiKey!,
      };

      final uri = Uri.parse(
        '$_baseUrl/volumes',
      ).replace(queryParameters: queryParams);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final items = data['items'] as List<dynamic>? ?? [];

        return items.map((item) => Book.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load new books: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching new books: $e');
      return [];
    }
  }

  // Fetch book by ID
  Future<Book?> fetchBookById(String bookId) async {
    try {
      final queryParams = {if (_apiKey != null) 'key': _apiKey!};

      final uri = Uri.parse(
        '$_baseUrl/volumes/$bookId',
      ).replace(queryParameters: queryParams);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Book.fromJson(data);
      } else {
        throw Exception('Failed to load book details: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching book details: $e');
      return null;
    }
  }
}
