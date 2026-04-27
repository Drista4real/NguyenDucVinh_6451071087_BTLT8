import 'package:get/get.dart';
import '../data/models/note_model.dart';
import '../data/repository/note_repository.dart';

class NoteController extends GetxController {
  var notes = <NoteModel>[].obs;
  final NoteRepository _repository = NoteRepository();

  @override
  void onInit() {
    refreshNotes();
    super.onInit();
  }

  void refreshNotes() async {
    notes.value = await _repository.getAllNotes();
  }

  void addNote(String title, String content) async {
    await _repository.insert(NoteModel(title: title, content: content));
    refreshNotes();
  }

  void updateNote(NoteModel note) async {
    await _repository.update(note);
    refreshNotes();
  }

  void deleteNote(int id) async {
    await _repository.delete(id);
    refreshNotes();
  }
}