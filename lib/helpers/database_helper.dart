import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'newprojectdatbasesql.db');
    return await openDatabase(
      path,
      version: 4,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE progress(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        trainer TEXT,
        exercise TEXT,
        duration INTEGER,
        date TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE video_progress(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId TEXT,
        trainer TEXT,
        exercise TEXT,
        videoUrl TEXT,
        progressPercent INTEGER,
        watchedDuration INTEGER,
        totalDuration INTEGER,
        isCompleted INTEGER,
        lastWatched TEXT,
        createdAt TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    await db.execute('''
      CREATE TABLE workout_progress(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId TEXT,
        trainer TEXT,
        exercise TEXT,
        completionPercent INTEGER,
        status TEXT,
        duration INTEGER,
        date TEXT,
        createdAt TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId TEXT UNIQUE,
        name TEXT,
        email TEXT,
        createdAt TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    await db.execute('''
      CREATE TABLE trainers(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        trainerId TEXT UNIQUE,
        name TEXT,
        email TEXT,
        expertise TEXT,
        createdAt TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 4) {
      await db.execute('''
        CREATE TABLE trainers(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          trainerId TEXT UNIQUE,
          name TEXT,
          email TEXT,
          expertise TEXT,
          createdAt TEXT DEFAULT CURRENT_TIMESTAMP
        )
      ''');
    }
  }

  // CRUD for Trainers
  Future<int> insertTrainer(Map<String, dynamic> trainer) async {
    final db = await database;
    return await db.insert(
      'trainers',
      trainer,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getAllTrainers() async {
    final db = await database;
    return await db.query('trainers', orderBy: 'createdAt DESC');
  }

  Future<Map<String, dynamic>?> getTrainer(String trainerId) async {
    final db = await database;
    final result = await db.query(
      'trainers',
      where: 'trainerId = ?',
      whereArgs: [trainerId],
      limit: 1,
    );
    return result.isNotEmpty ? result.first : null;
  }

  Future<int> updateTrainer(String trainerId, Map<String, dynamic> trainer) async {
    final db = await database;
    return await db.update(
      'trainers',
      trainer,
      where: 'trainerId = ?',
      whereArgs: [trainerId],
    );
  }

  Future<int> deleteTrainer(String trainerId) async {
    final db = await database;
    return await db.delete(
      'trainers',
      where: 'trainerId = ?',
      whereArgs: [trainerId],
    );
  }

  // CRUD for Users
  Future<int> insertUser(Map<String, dynamic> user) async {
    final db = await database;
    return await db.insert(
      'users',
      user,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getAllUsers() async {
    final db = await database;
    return await db.query('users', orderBy: 'createdAt DESC');
  }

  Future<Map<String, dynamic>?> getUser(String userId) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'userId = ?',
      whereArgs: [userId],
      limit: 1,
    );
    return result.isNotEmpty ? result.first : null;
  }

  Future<int> updateUser(String userId, Map<String, dynamic> user) async {
    final db = await database;
    return await db.update(
      'users',
      user,
      where: 'userId = ?',
      whereArgs: [userId],
    );
  }

  Future<int> deleteUser(String userId) async {
    final db = await database;
    return await db.delete(
      'users',
      where: 'userId = ?',
      whereArgs: [userId],
    );
  }
}
