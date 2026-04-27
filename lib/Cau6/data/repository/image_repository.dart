import '../models/image_model.dart';
import '../services/database_service.dart';

class ImageRepository {
  final _dbService = DatabaseService();

  Future<List<ImageModel>> getAllImages() async {
    final db = await _dbService.db;
    final res = await db.query('images');
    return res.map((e) => ImageModel.fromMap(e)).toList();
  }

  Future<void> addImage(String path) async {
    final db = await _dbService.db;
    await db.insert('images', {'path': path});
  }

  Future<void> deleteImage(int id) async {
    final db = await _dbService.db;
    await db.delete('images', where: 'id = ?', whereArgs: [id]);
  }
}