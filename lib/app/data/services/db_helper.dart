import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_model.dart';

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
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT,
            email TEXT,
            password TEXT
          )
        ''');

        // Opsional: Buat satu user default agar bisa langsung login
        await db.rawInsert(
          'INSERT INTO users(nama, email, password) VALUES(?, ?, ?)',
          ['Admin Perpus', 'admin@mail.com', 'admin123'],
        );
      },
    );
  }

  // Fungsi Register (Tambah User)
  Future<int> insertUser(Map<String, dynamic> row) async {
    var dbClient = await database;
    return await dbClient.insert('users', row);
  }

  // Fungsi Login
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

  // Fungsi Get User by ID
  Future<UserModel?> getUserById(int id) async {
    var dbClient = await database;
    var res = await dbClient.query('users', where: 'id = ?', whereArgs: [id]);

    if (res.isNotEmpty) {
      return UserModel.fromMap(res.first);
    }
    return null;
  }

  // Fungsi Update Profile (nama dan email)
  Future<int> updateProfile(int id, String nama, String email) async {
    var dbClient = await database;
    return await dbClient.update(
      'users',
      {'nama': nama, 'email': email},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Fungsi Update Password
  Future<int> updatePassword(int id, String newPassword) async {
    var dbClient = await database;
    return await dbClient.update(
      'users',
      {'password': newPassword},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Fungsi Verify Password (untuk validasi password lama)
  Future<bool> verifyPassword(int id, String password) async {
    var dbClient = await database;
    var res = await dbClient.query(
      'users',
      where: 'id = ? AND password = ?',
      whereArgs: [id, password],
    );
    return res.isNotEmpty;
  }

  // Fungsi Check Email Exists (untuk validasi saat edit email)
  Future<bool> emailExists(String email, {int? excludeUserId}) async {
    var dbClient = await database;
    var res = await dbClient.query(
      'users',
      where: excludeUserId != null ? 'email = ? AND id != ?' : 'email = ?',
      whereArgs: excludeUserId != null ? [email, excludeUserId] : [email],
    );
    return res.isNotEmpty;
  }
}
