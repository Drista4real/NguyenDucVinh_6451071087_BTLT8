import '../models/note_model.dart';
import '../services/database_service.dart';

class NoteRepository {
  final dbService = DatabaseService();

  Future<List<NoteModel>> getAllNotes() async {
    final db = await dbService.db;
    final List<Map<String, dynamic>> maps = await db.query('notes');
    return List.generate(maps.length, (i) => NoteModel.fromMap(maps[i]));
  }

  Future<int> insert(NoteModel note) async {
    final db = await dbService.db;
    return await db.insert('notes', note.toMap());
  }

  Future<int> update(NoteModel note) async {
    final db = await dbService.db;
    return await db.update('notes', note.toMap(), where: 'id = ?', whereArgs: [note.id]);
  }

  Future<int> delete(int id) async {
    final db = await dbService.db;
    return await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }
}