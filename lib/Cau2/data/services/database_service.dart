import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _db;
  Future<Database> get db async => _db ??= await initDb();

  initDb() async {
    String path = join(await getDatabasesPath(), 'notes_v2.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('CREATE TABLE categories (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)');
      await db.execute('''
        CREATE TABLE notes (
          id INTEGER PRIMARY KEY AUTOINCREMENT, 
          title TEXT, 
          content TEXT, 
          categoryId INTEGER,
          FOREIGN KEY (categoryId) REFERENCES categories (id) ON DELETE CASCADE
        )''');
      // Thêm dữ liệu mẫu
      await db.insert('categories', {'name': 'Học tập'});
      await db.insert('categories', {'name': 'Việc nhà'});
    });
  }
}