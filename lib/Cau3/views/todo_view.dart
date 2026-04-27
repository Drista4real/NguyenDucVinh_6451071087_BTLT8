import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/todo_controller.dart';

class TodoView extends StatelessWidget {
  final controller = Get.put(TodoController());

  TodoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        toolbarHeight: 90,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("To-do List & JSON Backup", style: TextStyle(fontSize: 18)),
            SizedBox(height: 4),
            Text(
                "Nguyễn Đức Vinh - 6451071087",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Colors.white70)
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.upload_file), onPressed: controller.exportData, tooltip: "Export JSON"),
          IconButton(icon: const Icon(Icons.download), onPressed: controller.importData, tooltip: "Import JSON"),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller.taskCtrl,
                    decoration: InputDecoration(
                      hintText: "Nhập công việc cần làm...",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    onSubmitted: (_) => controller.addTask(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  icon: const Icon(Icons.add),
                  onPressed: controller.addTask,
                )
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.tasks.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.assignment_turned_in_outlined, size: 64, color: Colors.grey),
                      SizedBox(height: 16),
                      Text("Danh sách trống. Hãy thêm việc mới!", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: controller.tasks.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final task = controller.tasks[index];
                  return ListTile(
                    leading: Checkbox(
                      value: task.isDone,
                      onChanged: (val) => controller.toggleDone(task),
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        fontSize: 16,
                        decoration: task.isDone ? TextDecoration.lineThrough : null,
                        color: task.isDone ? Colors.grey : Colors.black87,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () => controller.removeTask(task.id!),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
