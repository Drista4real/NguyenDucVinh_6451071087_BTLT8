import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _db;
  Future<Database> get db async => _db ??= await initDb();

  initDb() async {
    String path = join(await getDatabasesPath(), 'gallery_v6.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('CREATE TABLE images (id INTEGER PRIMARY KEY AUTOINCREMENT, path TEXT)');
    });
  }
}