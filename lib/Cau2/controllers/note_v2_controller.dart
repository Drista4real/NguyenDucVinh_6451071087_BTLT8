import 'package:get/get.dart';
import '../data/models/note_model.dart';
import '../data/models/category_model.dart';
import '../data/repository/note_repository.dart';

class NoteV2Controller extends GetxController {
  final _repo = NoteRepository();

  var notes = <NoteModel>[].obs;
  var categories = <CategoryModel>[].obs;
  var selectedCategoryId = Rxn<int>(); // Dùng để lọc

  @override
  void onInit() {
    refreshData();
    super.onInit();
  }

  void refreshData() async {
    categories.value = await _repo.getCategories();
    notes.value = await _repo.getNotes(categoryId: selectedCategoryId.value);
  }

  void addCategory(String name) async {
    await _repo.insertCategory(name);
    refreshData();
  }

  void addNote(String title, String content, int catId) async {
    await _repo.insertNote(NoteModel(title: title, content: content, categoryId: catId));
    refreshData();
  }

  void filterByCategory(int? id) {
    selectedCategoryId.value = id;
    refreshData();
  }
}