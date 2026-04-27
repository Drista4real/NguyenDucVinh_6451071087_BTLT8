import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/note_controller.dart';
import 'note_detail_view.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final controller = Get.put(NoteController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Quản lý Ghi chú"),
            Text("Nguyễn Đức Vinh - 6451071087", style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
      body: Obx(() => ListView.builder(
        itemCount: controller.notes.length,
        itemBuilder: (context, index) {
          final note = controller.notes[index];
          return ListTile(
            title: Text(note.title),
            subtitle: Text(note.content, maxLines: 1, overflow: TextOverflow.ellipsis),
            onTap: () => Get.to(() => NoteDetailView(note: note)),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => controller.deleteNote(note.id!),
            ),
          );
        },
      )),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Get.to(() => NoteDetailView()),
      ),
    );
  }
}