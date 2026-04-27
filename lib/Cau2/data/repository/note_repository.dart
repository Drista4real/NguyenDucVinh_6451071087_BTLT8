import '../models/note_model.dart';
import '../models/category_model.dart';
import '../services/database_service.dart';

class NoteRepository {
  final _dbService = DatabaseService();

  Future<List<CategoryModel>> getCategories() async {
    final db = await _dbService.db;
    final res = await db.query('categories');
    return res.map((e) => CategoryModel.fromMap(e)).toList();
  }

  Future<void> insertCategory(String name) async {
    final db = await _dbService.db;
    await db.insert('categories', {'name': name});
  }

  Future<List<NoteModel>> getNotes({int? categoryId}) async {
    final db = await _dbService.db;
    // Sử dụng JOIN để lấy tên danh mục
    String query = '''
      SELECT notes.*, categories.name as categoryName 
      FROM notes 
      JOIN categories ON notes.categoryId = categories.id
    ''';
    if (categoryId != null) query += ' WHERE notes.categoryId = $categoryId';

    final res = await db.rawQuery(query);
    return res.map((e) => NoteModel.fromMap(e)).toList();
  }

  Future<void> insertNote(NoteModel note) async {
    final db = await _dbService.db;
    await db.insert('notes', note.toMap());
  }
}