import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'kurdistan_tourist.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        place_id INTEGER UNIQUE NOT NULL
      )
    ''');
  }

  Future<void> addFavorite(int placeId) async {
    final db = await database;
    await db.insert(
      'favorites',
      {'place_id': placeId},
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<void> removeFavorite(int placeId) async {
    final db = await database;
    await db.delete(
      'favorites',
      where: 'place_id = ?',
      whereArgs: [placeId],
    );
  }

  Future<List<int>> getFavoriteIds() async {
    final db = await database;
    final result = await db.query('favorites');
    return result.map((e) => e['place_id'] as int).toList();
  }
}