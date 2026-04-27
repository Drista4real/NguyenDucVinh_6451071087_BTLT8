import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import '../models/word_model.dart';
import '../services/database_service.dart';

class DictionaryRepository {
  final _dbService = DatabaseService();

  // Kiểm tra và Load dữ liệu từ JSON vào SQLite
  Future<void> checkAndLoadData() async {
    final db = await _dbService.db;
    // Kiểm tra xem bảng có dữ liệu chưa
    final count = Sqflite.firstIntValue(await db.rawQuery('SELECT COUNT(*) FROM dictionary'));

    if (count == 0) {
      // Đọc file JSON từ assets
      final String response = await rootBundle.loadString('assets/dictionary.json');
      final List<dynamic> data = json.decode(response);

      for (var item in data) {
        await db.insert('dictionary', {'word': item['word'], 'meaning': item['meaning']});
      }
    }
  }

  Future<List<WordModel>> searchWords(String query) async {
    final db = await _dbService.db;
    final res = await db.query(
        'dictionary',
        where: 'word LIKE ?',
        whereArgs: ['%$query%']
    );
    return res.map((e) => WordModel.fromMap(e)).toList();
  }
}