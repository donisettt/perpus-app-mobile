import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_model.dart';
import '../models/library_model.dart';

class DbHelper {
  static final DbHelper _instance = DbHelper._internal();
  static Database? _database;

  factory DbHelper() => _instance;
  DbHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    String path = join(await getDatabasesPath(), 'perpus.db');
    return await openDatabase(
      path,
      version: 3,
      onCreate: (db, version) async {
        await _createTables(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await _createLibraryTable(db);
        }
        if (oldVersion < 3) {
          await db.execute('ALTER TABLE library ADD COLUMN completedAt TEXT');
          await db.execute('ALTER TABLE library ADD COLUMN category TEXT');
        }
      },
    );
  }

  Future<void> _createTables(Database db) async {
    // Tabel users
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT,
        email TEXT,
        password TEXT
      )
    ''');

    // Tabel library
    await _createLibraryTable(db);

    // Insert default user
    await db.rawInsert(
      'INSERT INTO users(nama, email, password) VALUES(?, ?, ?)',
      ['Admin Perpus', 'admin@mail.com', 'admin123'],
    );
  }

  Future<void> _createLibraryTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS library (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        bookId TEXT NOT NULL,
        title TEXT NOT NULL,
        author TEXT NOT NULL,
        coverUrl TEXT,
        description TEXT,
        status TEXT DEFAULT 'wishlist',
        currentPage INTEGER,
        totalPages INTEGER,
        notes TEXT,
        addedAt TEXT NOT NULL,
        lastReadAt TEXT,
        completedAt TEXT,
        category TEXT,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_library_userId ON library(userId)
    ''');

    await db.execute('''
      CREATE INDEX IF NOT EXISTS idx_library_status ON library(status)
    ''');
  }

  // USER FUNCTIONS

  Future<int> insertUser(Map<String, dynamic> row) async {
    var dbClient = await database;
    return await dbClient.insert('users', row);
  }

  Future<UserModel?> login(String email, String password) async {
    var dbClient = await database;
    var res = await dbClient.rawQuery(
      "SELECT * FROM users WHERE email = ? AND password = ?",
      [email, password],
    );

    if (res.isNotEmpty) {
      return UserModel.fromMap(res.first);
    }
    return null;
  }

  Future<UserModel?> getUserById(int id) async {
    var dbClient = await database;
    var res = await dbClient.query('users', where: 'id = ?', whereArgs: [id]);

    if (res.isNotEmpty) {
      return UserModel.fromMap(res.first);
    }
    return null;
  }

  Future<int> updateProfile(int id, String nama, String email) async {
    var dbClient = await database;
    return await dbClient.update(
      'users',
      {'nama': nama, 'email': email},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> updatePassword(int id, String newPassword) async {
    var dbClient = await database;
    return await dbClient.update(
      'users',
      {'password': newPassword},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<bool> verifyPassword(int id, String password) async {
    var dbClient = await database;
    var res = await dbClient.query(
      'users',
      where: 'id = ? AND password = ?',
      whereArgs: [id, password],
    );
    return res.isNotEmpty;
  }

  Future<bool> emailExists(String email, {int? excludeUserId}) async {
    var dbClient = await database;
    var res = await dbClient.query(
      'users',
      where: excludeUserId != null ? 'email = ? AND id != ?' : 'email = ?',
      whereArgs: excludeUserId != null ? [email, excludeUserId] : [email],
    );
    return res.isNotEmpty;
  }

  // LIBRARY FUNCTIONS

  // CREATE: Add book to library
  Future<int> addToLibrary(LibraryBook book) async {
    var dbClient = await database;
    return await dbClient.insert('library', book.toMap());
  }

  // READ: Get all library books by user
  Future<List<LibraryBook>> getLibraryBooks(int userId) async {
    var dbClient = await database;
    var res = await dbClient.query(
      'library',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'addedAt DESC',
    );

    return res.map((map) => LibraryBook.fromMap(map)).toList();
  }

  // READ: Get library books by status
  Future<List<LibraryBook>> getLibraryBooksByStatus(
    int userId,
    String status,
  ) async {
    var dbClient = await database;
    var res = await dbClient.query(
      'library',
      where: 'userId = ? AND status = ?',
      whereArgs: [userId, status],
      orderBy: 'lastReadAt DESC, addedAt DESC',
    );

    return res.map((map) => LibraryBook.fromMap(map)).toList();
  }

  // READ: Check if book exists in library
  Future<bool> isBookInLibrary(int userId, String bookId) async {
    var dbClient = await database;
    var res = await dbClient.query(
      'library',
      where: 'userId = ? AND bookId = ?',
      whereArgs: [userId, bookId],
    );
    return res.isNotEmpty;
  }

  // READ: Get single library book
  Future<LibraryBook?> getLibraryBook(int id) async {
    var dbClient = await database;
    var res = await dbClient.query('library', where: 'id = ?', whereArgs: [id]);

    if (res.isNotEmpty) {
      return LibraryBook.fromMap(res.first);
    }
    return null;
  }

  // UPDATE: Update library book
  Future<int> updateLibraryBook(LibraryBook book) async {
    var dbClient = await database;
    return await dbClient.update(
      'library',
      book.toMap(),
      where: 'id = ?',
      whereArgs: [book.id],
    );
  }

  // UPDATE: Update reading progress
  Future<int> updateReadingProgress(
    int id,
    int currentPage,
    String status, {
    DateTime? completedAt,
  }) async {
    var dbClient = await database;

    Map<String, dynamic> updateData = {
      'currentPage': currentPage,
      'status': status,
      'lastReadAt': DateTime.now().toIso8601String(),
    };

    // Add completedAt if provided
    if (completedAt != null) {
      updateData['completedAt'] = completedAt.toIso8601String();
    }

    return await dbClient.update(
      'library',
      updateData,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // UPDATE: Update book status
  Future<int> updateBookStatus(int id, String status) async {
    var dbClient = await database;

    Map<String, dynamic> updateData = {
      'status': status,
      'lastReadAt': DateTime.now().toIso8601String(),
    };

    // Set completedAt if status is completed
    if (status == 'completed') {
      updateData['completedAt'] = DateTime.now().toIso8601String();
    }

    return await dbClient.update(
      'library',
      updateData,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // UPDATE: Update notes
  Future<int> updateBookNotes(int id, String notes) async {
    var dbClient = await database;
    return await dbClient.update(
      'library',
      {'notes': notes},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE: Remove book from library
  Future<int> removeFromLibrary(int id) async {
    var dbClient = await database;
    return await dbClient.delete('library', where: 'id = ?', whereArgs: [id]);
  }

  // STATISTICS: Get library statistics
  Future<Map<String, int>> getLibraryStats(int userId) async {
    var dbClient = await database;
    var res = await dbClient.rawQuery(
      '''
      SELECT 
        COUNT(*) as total,
        SUM(CASE WHEN status = 'reading' THEN 1 ELSE 0 END) as reading,
        SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) as completed,
        SUM(CASE WHEN status = 'wishlist' THEN 1 ELSE 0 END) as wishlist
      FROM library
      WHERE userId = ?
    ''',
      [userId],
    );

    if (res.isNotEmpty) {
      var data = res.first;
      return {
        'total': data['total'] as int? ?? 0,
        'reading': data['reading'] as int? ?? 0,
        'completed': data['completed'] as int? ?? 0,
        'wishlist': data['wishlist'] as int? ?? 0,
      };
    }

    return {'total': 0, 'reading': 0, 'completed': 0, 'wishlist': 0};
  }

  // STATISTICS FUNCTIONS

  // Get completed books
  Future<List<LibraryBook>> getCompletedBooks(int userId) async {
    var dbClient = await database;
    var res = await dbClient.query(
      'library',
      where: 'userId = ? AND status = ?',
      whereArgs: [userId, 'completed'],
    );
    return res.map((map) => LibraryBook.fromMap(map)).toList();
  }

  // Get books completed in a period
  Future<int> getBooksCompletedInPeriod(
    int userId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    var dbClient = await database;

    final result = await dbClient.rawQuery(
      '''
      SELECT COUNT(*) as count FROM library 
      WHERE userId = ? 
      AND status = 'completed'
      AND completedAt IS NOT NULL
      AND completedAt >= ? 
      AND completedAt < ?
    ''',
      [userId, startDate.toIso8601String(), endDate.toIso8601String()],
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  // Get reading streak
  Future<Map<String, int>> getReadingStreak(int userId) async {
    var dbClient = await database;

    // Get all reading dates (lastReadAt) sorted
    final maps = await dbClient.query(
      'library',
      columns: ['lastReadAt'],
      where: 'userId = ? AND lastReadAt IS NOT NULL',
      whereArgs: [userId],
      orderBy: 'lastReadAt DESC',
    );

    if (maps.isEmpty) {
      return {'current': 0, 'longest': 0};
    }

    // Convert to dates
    final dates =
        maps
            .map((map) => DateTime.parse(map['lastReadAt'] as String))
            .map((date) => DateTime(date.year, date.month, date.day))
            .toSet()
            .toList()
          ..sort((a, b) => b.compareTo(a));

    // Calculate current streak
    int currentStreak = 0;
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    if (dates.isNotEmpty) {
      // Check if last read was today or yesterday
      final lastRead = dates.first;
      final daysDiff = todayDate.difference(lastRead).inDays;

      if (daysDiff <= 1) {
        currentStreak = 1;
        for (int i = 1; i < dates.length; i++) {
          final diff = dates[i - 1].difference(dates[i]).inDays;
          if (diff == 1) {
            currentStreak++;
          } else {
            break;
          }
        }
      }
    }

    // Calculate longest streak
    int longestStreak = 0;
    int tempStreak = 1;

    for (int i = 1; i < dates.length; i++) {
      final diff = dates[i - 1].difference(dates[i]).inDays;
      if (diff == 1) {
        tempStreak++;
        if (tempStreak > longestStreak) {
          longestStreak = tempStreak;
        }
      } else {
        tempStreak = 1;
      }
    }

    if (dates.isNotEmpty && longestStreak < 1) {
      longestStreak = 1;
    }

    return {
      'current': currentStreak,
      'longest': longestStreak > currentStreak ? longestStreak : currentStreak,
    };
  }

  // Get top genres
  Future<List<Map<String, dynamic>>> getTopGenres(
    int userId, {
    int limit = 5,
  }) async {
    var dbClient = await database;

    final result = await dbClient.rawQuery(
      '''
      SELECT 
        COALESCE(category, 'Uncategorized') as genre,
        COUNT(*) as count
      FROM library 
      WHERE userId = ?
      AND status = 'completed'
      GROUP BY category
      ORDER BY count DESC
      LIMIT ?
    ''',
      [userId, limit],
    );

    return result;
  }

  // Get average reading speed (pages per day)
  Future<double> getAverageReadingSpeed(int userId) async {
    var dbClient = await database;

    // Get completed books with pages and completion dates
    final maps = await dbClient.query(
      'library',
      columns: ['totalPages', 'addedAt', 'completedAt'],
      where: '''
        userId = ? 
        AND status = 'completed' 
        AND totalPages IS NOT NULL 
        AND totalPages > 0
        AND addedAt IS NOT NULL
        AND completedAt IS NOT NULL
      ''',
      whereArgs: [userId],
    );

    if (maps.isEmpty) return 0.0;

    double totalPagesPerDay = 0;
    int validBooks = 0;

    for (var map in maps) {
      final totalPages = map['totalPages'] as int;
      final addedAt = DateTime.parse(map['addedAt'] as String);
      final completedAt = DateTime.parse(map['completedAt'] as String);

      final daysToComplete = completedAt.difference(addedAt).inDays;

      if (daysToComplete > 0) {
        totalPagesPerDay += totalPages / daysToComplete;
        validBooks++;
      }
    }

    return validBooks > 0 ? totalPagesPerDay / validBooks : 0.0;
  }
}
