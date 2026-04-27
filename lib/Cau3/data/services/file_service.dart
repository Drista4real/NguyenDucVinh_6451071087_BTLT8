import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/task_model.dart';

class FileService {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/tasks_backup.json');
  }

  Future<void> exportTasks(List<TaskModel> tasks) async {
    final file = await _localFile;
    List<Map<String, dynamic>> jsonList = tasks.map((t) => t.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonList));
  }

  Future<List<TaskModel>> importTasks() async {
    try {
      final file = await _localFile;
      String contents = await file.readAsString();
      List<dynamic> jsonList = jsonDecode(contents);
      return jsonList.map((j) => TaskModel.fromJson(j)).toList();
    } catch (e) {
      return [];
    }
  }
}