import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _db;
  Future<Database> get db async => _db ??= await initDb();

  initDb() async {
    String path = join(await getDatabasesPath(), 'dictionary_v5.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('CREATE TABLE dictionary (id INTEGER PRIMARY KEY AUTOINCREMENT, word TEXT, meaning TEXT)');
    });
  }
}