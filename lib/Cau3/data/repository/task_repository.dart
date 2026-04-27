import '../models/task_model.dart';
import '../services/database_service.dart';

class TaskRepository {
  final _dbService = DatabaseService();

  Future<List<TaskModel>> getTasks() async {
    final db = await _dbService.db;
    final res = await db.query('tasks');
    return res.map((e) => TaskModel.fromMap(e)).toList();
  }

  Future<void> insertTask(TaskModel task) async {
    final db = await _dbService.db;
    await db.insert('tasks', task.toMap());
  }

  Future<void> updateTask(TaskModel task) async {
    final db = await _dbService.db;
    await db.update('tasks', task.toMap(), where: 'id = ?', whereArgs: [task.id]);
  }

  Future<void> deleteTask(int id) async {
    final db = await _dbService.db;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearAll() async {
    final db = await _dbService.db;
    await db.delete('tasks');
  }
}