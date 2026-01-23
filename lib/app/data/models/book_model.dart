class Book {
  final String id;
  final String title;
  final String author;
  final String? coverUrl;
  final String? description;
  final String? publisher;
  final String? publishedDate;
  final double? rating;
  final String? category;
  final String? previewLink;

  Book({
    required this.id,
    required this.title,
    required this.author,
    this.coverUrl,
    this.description,
    this.publisher,
    this.publishedDate,
    this.rating,
    this.category,
    this.previewLink,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    final volumeInfo = json['volumeInfo'] ?? {};
    final authors = volumeInfo['authors'] as List<dynamic>?;
    final imageLinks = volumeInfo['imageLinks'] as Map<String, dynamic>?;
    final categories = volumeInfo['categories'] as List<dynamic>?;

    return Book(
      id: json['id'] ?? '',
      title: volumeInfo['title'] ?? 'Unknown Title',
      author: authors?.isNotEmpty == true
          ? authors!.join(', ')
          : 'Unknown Author',
      coverUrl: imageLinks?['thumbnail']?.toString().replaceAll(
        'http:',
        'https:',
      ),
      description: volumeInfo['description'],
      publisher: volumeInfo['publisher'],
      publishedDate: volumeInfo['publishedDate'],
      rating: volumeInfo['averageRating']?.toDouble(),
      category: categories?.isNotEmpty == true ? categories!.first : null,
      previewLink: volumeInfo['previewLink'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'coverUrl': coverUrl,
      'description': description,
      'publisher': publisher,
      'publishedDate': publishedDate,
      'rating': rating,
      'category': category,
      'previewLink': previewLink,
    };
  }
}
