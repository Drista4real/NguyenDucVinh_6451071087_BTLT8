import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _db;
  Future<Database> get db async => _db ??= await initDb();

  initDb() async {
    String path = join(await getDatabasesPath(), 'enrollment_v7.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('CREATE TABLE students (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)');
      await db.execute('CREATE TABLE courses (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)');
      await db.execute('''
        CREATE TABLE enrollments (
          id INTEGER PRIMARY KEY AUTOINCREMENT, 
          studentId INTEGER, 
          courseId INTEGER,
          FOREIGN KEY (studentId) REFERENCES students (id) ON DELETE CASCADE,
          FOREIGN KEY (courseId) REFERENCES courses (id) ON DELETE CASCADE
        )''');
    });
  }
}