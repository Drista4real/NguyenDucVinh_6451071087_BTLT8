import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/models/task_model.dart';
import '../data/repository/task_repository.dart';
import '../data/services/file_service.dart';

class TodoController extends GetxController {
  final _repo = TaskRepository();
  final _fileService = FileService();
  var tasks = <TaskModel>[].obs;
  var isLoading = true.obs;
  
  final taskCtrl = TextEditingController();

  @override
  void onReady() {
    super.onReady();
    // Thêm delay nhẹ để đảm bảo UI đã render xong frame đầu tiên
    Future.delayed(const Duration(milliseconds: 300), () {
      refreshTasks();
    });
  }

  Future<void> refreshTasks() async {
    try {
      isLoading.value = true;
      tasks.value = await _repo.getTasks();
    } catch (e) {
      debugPrint("Error loading tasks: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void addTask() async {
    if (taskCtrl.text.trim().isNotEmpty) {
      await _repo.insertTask(TaskModel(title: taskCtrl.text.trim()));
      taskCtrl.clear();
      refreshTasks();
    }
  }

  void toggleDone(TaskModel task) async {
    task.isDone = !task.isDone;
    await _repo.updateTask(task);
    refreshTasks();
  }

  void removeTask(int id) async {
    await _repo.deleteTask(id);
    refreshTasks();
  }

  void exportData() async {
    await _fileService.exportTasks(tasks);
    Get.snackbar("Thành công", "Đã lưu backup vào JSON", 
        snackPosition: SnackPosition.BOTTOM, 
        backgroundColor: Colors.green.withOpacity(0.7),
        colorText: Colors.white);
  }

  void importData() async {
    List<TaskModel> imported = await _fileService.importTasks();
    if (imported.isNotEmpty) {
      await _repo.clearAll();
      for (var task in imported) {
        await _repo.insertTask(task);
      }
      refreshTasks();
      Get.snackbar("Thành công", "Đã phục hồi dữ liệu từ file JSON", 
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.7),
          colorText: Colors.white);
    } else {
      Get.snackbar("Thông báo", "Không có dữ liệu để nhập", snackPosition: SnackPosition.BOTTOM);
    }
  }

  @override
  void onClose() {
    taskCtrl.dispose();
    super.onClose();
  }
}
