import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/fitness_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('fitness.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
CREATE TABLE fitness(
id INTEGER PRIMARY KEY AUTOINCREMENT,
userName TEXT,
steps INTEGER,
calories INTEGER,
workoutMinutes INTEGER,
date TEXT
)
''');
  }

  Future insertData(FitnessModel model) async {
    final db = await instance.database;

    await db.insert(
      'fitness',
      model.toMap(),
    );
  }

  Future<List<FitnessModel>> getUserData(String userName) async {
    final db = await instance.database;

    final result = await db.query(
      'fitness',
      where: 'userName = ?',
      whereArgs: [userName],
      orderBy: 'id DESC',
    );

    return result.map((e) => FitnessModel.fromMap(e)).toList();
  }
}