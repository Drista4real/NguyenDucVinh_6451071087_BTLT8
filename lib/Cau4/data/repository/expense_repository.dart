import '../models/expense_model.dart';
import '../models/category_model.dart';
import '../services/database_service.dart';

class ExpenseRepository {
  final _dbService = DatabaseService();

  Future<List<CategoryModel>> getCategories() async {
    final db = await _dbService.db;
    final res = await db.query('categories');
    return res.map((e) => CategoryModel.fromMap(e)).toList();
  }

  Future<List<ExpenseModel>> getAllExpenses() async {
    final db = await _dbService.db;
    final res = await db.rawQuery('''
      SELECT expenses.*, categories.name as categoryName 
      FROM expenses 
      JOIN categories ON expenses.categoryId = categories.id
    ''');
    return res.map((e) => ExpenseModel.fromMap(e)).toList();
  }

  Future<void> addExpense(ExpenseModel expense) async {
    final db = await _dbService.db;
    await db.insert('expenses', expense.toMap());
  }

  Future<void> updateExpense(ExpenseModel expense) async {
    final db = await _dbService.db;
    await db.update('expenses', expense.toMap(), where: 'id = ?', whereArgs: [expense.id]);
  }

  Future<void> deleteExpense(int id) async {
    final db = await _dbService.db;
    await db.delete('expenses', where: 'id = ?', whereArgs: [id]);
  }
}
