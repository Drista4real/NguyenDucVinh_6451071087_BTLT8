import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/expense_controller.dart';
import '../data/models/expense_model.dart';

class ExpenseView extends StatelessWidget {
  final controller = Get.put(ExpenseController());
  final amountCtrl = TextEditingController();
  final noteCtrl = TextEditingController();
  final selectedCatId = Rxn<int>();

  ExpenseView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Quản lý chi tiêu"),
            Text(
              "Nguyễn Đức Vinh - 6451071087",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: Colors.white70),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Phần 1: Tổng chi tiêu theo danh mục
          Obx(() {
            if (controller.categories.isEmpty) return const SizedBox();
            return Container(
              height: 100,
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.categories.length,
                itemBuilder: (context, index) {
                  final cat = controller.categories[index];
                  final total = controller.getTotalByCategory(cat.id!);
                  if (total == 0) return const SizedBox();
                  return Container(
                    width: 140,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(cat.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text("${total.toInt()}đ", style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  );
                },
              ),
            );
          }),

          const Divider(thickness: 1),

          // Hiển thị tổng tất cả
          Obx(() => Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Tổng cộng:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("${controller.getTotalAll().toInt()} VNĐ",
                        style: const TextStyle(fontSize: 20, color: Colors.red, fontWeight: FontWeight.bold)),
                  ],
                ),
              )),

          // Phần 2: Danh sách chi tiêu
          Expanded(
            child: Obx(() {
              if (controller.expenses.isEmpty) {
                return const Center(child: Text("Chưa có giao dịch nào."));
              }
              return ListView.builder(
                itemCount: controller.expenses.length,
                itemBuilder: (context, index) {
                  final item = controller.expenses[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    elevation: 2,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.green.withOpacity(0.1),
                        child: const Icon(Icons.money, color: Colors.green),
                      ),
                      title: Text("${item.amount.toInt()} VNĐ - ${item.categoryName}",
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(item.note),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.orange),
                            onPressed: () => _showEditDialog(context, item),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _confirmDelete(context, item.id!),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    selectedCatId.value = null;
    amountCtrl.clear();
    noteCtrl.clear();
    _showFormDialog(context, "Thêm chi tiêu", () {
      if (selectedCatId.value != null && amountCtrl.text.isNotEmpty) {
        controller.addExpense(double.parse(amountCtrl.text), noteCtrl.text, selectedCatId.value!);
        Get.back();
      } else {
        Get.snackbar("Lỗi", "Vui lòng nhập đầy đủ thông tin", snackPosition: SnackPosition.BOTTOM);
      }
    });
  }

  void _showEditDialog(BuildContext context, ExpenseModel item) {
    selectedCatId.value = item.categoryId;
    amountCtrl.text = item.amount.toString();
    noteCtrl.text = item.note;
    _showFormDialog(context, "Sửa chi tiêu", () {
      if (selectedCatId.value != null && amountCtrl.text.isNotEmpty) {
        controller.updateExpense(item.id!, double.parse(amountCtrl.text), noteCtrl.text, selectedCatId.value!);
        Get.back();
      }
    });
  }

  void _showFormDialog(BuildContext context, String title, VoidCallback onConfirm) {
    Get.defaultDialog(
      title: title,
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Obx(() => DropdownButtonFormField<int>(
                  decoration: const InputDecoration(labelText: "Danh mục"),
                  value: selectedCatId.value,
                  items: controller.categories
                      .map((cat) => DropdownMenuItem(value: cat.id, child: Text(cat.name)))
                      .toList(),
                  onChanged: (val) => selectedCatId.value = val,
                )),
            TextField(
              controller: amountCtrl,
              decoration: const InputDecoration(labelText: "Số tiền"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: noteCtrl,
              decoration: const InputDecoration(labelText: "Ghi chú"),
            ),
          ],
        ),
      ),
      textConfirm: "Lưu",
      textCancel: "Hủy",
      confirmTextColor: Colors.white,
      onConfirm: onConfirm,
    );
  }

  void _confirmDelete(BuildContext context, int id) {
    Get.defaultDialog(
      title: "Xác nhận",
      middleText: "Bạn có chắc chắn muốn xóa chi tiêu này không?",
      textConfirm: "Xóa",
      textCancel: "Hủy",
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () {
        controller.deleteExpense(id);
        Get.back();
      },
    );
  }
}
