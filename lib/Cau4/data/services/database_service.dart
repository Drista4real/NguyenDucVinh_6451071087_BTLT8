import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _db;
  Future<Database> get db async => _db ??= await initDb();

  initDb() async {
    String path = join(await getDatabasesPath(), 'expense_v4.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('CREATE TABLE categories (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)');
      await db.execute('''
        CREATE TABLE expenses (
          id INTEGER PRIMARY KEY AUTOINCREMENT, 
          amount REAL, 
          note TEXT, 
          categoryId INTEGER,
          FOREIGN KEY (categoryId) REFERENCES categories (id)
        )''');
      // Thêm một số danh mục mặc định
      await db.insert('categories', {'name': 'Ăn uống'});
      await db.insert('categories', {'name': 'Di chuyển'});
      await db.insert('categories', {'name': 'Mua sắm'});
    });
  }
}