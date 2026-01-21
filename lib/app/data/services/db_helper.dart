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
}
