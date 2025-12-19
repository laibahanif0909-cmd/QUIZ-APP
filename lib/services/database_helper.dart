import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'quiz_app.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE quiz_results(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            userId TEXT,
            category TEXT,
            score INTEGER,
            totalQuestions INTEGER,
            date TEXT
          )
        ''');
      },
    );
  }

  // Save Quiz Result
  Future<int> saveQuizResult(String userId, String category, int score, int total) async {
    final db = await database;
    return await db.insert('quiz_results', {
      'userId': userId,
      'category': category,
      'score': score,
      'totalQuestions': total,
      'date': DateTime.now().toIso8601String(),
    });
  }

  // Get All Results
  Future<List<Map<String, dynamic>>> getQuizResults(String userId) async {
    final db = await database;
    return await db.query(
      'quiz_results',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'date DESC',
    );
  }

  // Get Results by Category
  Future<List<Map<String, dynamic>>> getResultsByCategory(String userId, String category) async {
    final db = await database;
    return await db.query(
      'quiz_results',
      where: 'userId = ? AND category = ?',
      whereArgs: [userId, category],
    );
  }

  // Calculate Total Score
  Future<int> getTotalScore(String userId) async {
    final db = await database;
    var result = await db.rawQuery(
      'SELECT SUM(score) as total FROM quiz_results WHERE userId = ?',
      [userId],
    );
    return result.first['total'] as int? ?? 0;
  }
}