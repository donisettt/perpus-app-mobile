class LibraryBook {
  final int? id;
  final int userId;
  final String bookId;
  final String title;
  final String author;
  final String? coverUrl;
  final String? description;
  final String status;
  final int? totalPages;
  final int? currentPage;
  final String? notes;
  final DateTime addedAt;
  final DateTime? lastReadAt;
  final DateTime? completedAt;
  final String? category;

  LibraryBook({
    this.id,
    required this.userId,
    required this.bookId,
    required this.title,
    required this.author,
    this.coverUrl,
    this.description,
    required this.status,
    this.totalPages,
    this.currentPage,
    this.notes,
    DateTime? addedAt,
    this.lastReadAt,
    this.completedAt,
    this.category,
  }) : addedAt = addedAt ?? DateTime.now();

  double get progress {
    if (totalPages == null || totalPages == 0) return 0.0;
    return (currentPage ?? 0) / totalPages!;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'bookId': bookId,
      'title': title,
      'author': author,
      'coverUrl': coverUrl,
      'description': description,
      'status': status,
      'totalPages': totalPages,
      'currentPage': currentPage,
      'notes': notes,
      'addedAt': addedAt.toIso8601String(),
      'lastReadAt': lastReadAt?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'category': category,
    };
  }

  factory LibraryBook.fromMap(Map<String, dynamic> map) {
    return LibraryBook(
      id: map['id'],
      userId: map['userId'],
      bookId: map['bookId'],
      title: map['title'],
      author: map['author'],
      coverUrl: map['coverUrl'],
      description: map['description'],
      status: map['status'],
      totalPages: map['totalPages'],
      currentPage: map['currentPage'],
      notes: map['notes'],
      addedAt: DateTime.parse(map['addedAt']),
      lastReadAt: map['lastReadAt'] != null
          ? DateTime.parse(map['lastReadAt'])
          : null,
      completedAt: map['completedAt'] != null
          ? DateTime.parse(map['completedAt'])
          : null,
      category: map['category'],
    );
  }
}
