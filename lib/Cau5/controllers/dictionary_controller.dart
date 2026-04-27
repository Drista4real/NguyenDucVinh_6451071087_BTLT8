import 'package:get/get.dart';
import '../data/models/word_model.dart';
import '../data/repository/dictionary_repository.dart';

class DictionaryController extends GetxController {
  final _repo = DictionaryRepository();
  var words = <WordModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    initDictionary();
    super.onInit();
  }

  void initDictionary() async {
    isLoading.value = true;
    await _repo.checkAndLoadData();
    words.value = await _repo.searchWords(""); // Load toàn bộ lúc đầu
    isLoading.value = false;
  }

  void search(String query) async {
    words.value = await _repo.searchWords(query);
  }
}