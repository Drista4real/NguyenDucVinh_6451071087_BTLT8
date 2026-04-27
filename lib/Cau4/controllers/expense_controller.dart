import 'package:get/get.dart';
import '../data/models/expense_model.dart';
import '../data/models/category_model.dart';
import '../data/repository/expense_repository.dart';

class ExpenseController extends GetxController {
  final _repo = ExpenseRepository();
  var expenses = <ExpenseModel>[].obs;
  var categories = <CategoryModel>[].obs;

  @override
  void onInit() {
    refreshData();
    super.onInit();
  }

  void refreshData() async {
    categories.value = await _repo.getCategories();
    expenses.value = await _repo.getAllExpenses();
  }

  void addExpense(double amount, String note, int catId) async {
    await _repo.addExpense(ExpenseModel(amount: amount, note: note, categoryId: catId));
    refreshData();
  }

  void updateExpense(int id, double amount, String note, int catId) async {
    await _repo.updateExpense(ExpenseModel(id: id, amount: amount, note: note, categoryId: catId));
    refreshData();
  }

  void deleteExpense(int id) async {
    await _repo.deleteExpense(id);
    refreshData();
  }

  // Hàm tính tổng theo Category
  double getTotalByCategory(int categoryId) {
    return expenses
        .where((e) => e.categoryId == categoryId)
        .fold(0, (sum, item) => sum + item.amount);
  }

  double getTotalAll() {
    return expenses.fold(0, (sum, item) => sum + item.amount);
  }
}
