import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/diecast_model.dart';

class DiecastLocalDataSource {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'diecast.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE diecast_items (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            category TEXT,
            color TEXT,
            imagePath TEXT,
            notes TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertItem(DiecastModel model) async {
    final db = await database;
    return await db.insert('diecast_items', model.toMap());
  }

  Future<List<DiecastModel>> getAllItems() async {
    final db = await database;
    final maps = await db.query('diecast_items', orderBy: 'id DESC');
    return maps.map((e) => DiecastModel.fromMap(e)).toList();
  }

  Future<int> deleteItem(int id) async {
    final db = await database;
    return await db.delete('diecast_items', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> updateItem(DiecastModel model) async {
    final db = await database;
    return await db.update(
      'diecast_items',
      model.toMap(),
      where: 'id = ?',
      whereArgs: [model.id],
    );
  }
}
