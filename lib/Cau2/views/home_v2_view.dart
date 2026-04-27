import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/note_v2_controller.dart';
import 'add_note_view.dart';

class HomeV2View extends StatelessWidget {
  HomeV2View({super.key});

  final controller = Get.put(NoteV2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Ghi chú & danh mục"),
            Text("Nguyễn Đức Vinh - 6451071087", style: TextStyle(fontSize: 12)),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Obx(() => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ActionChip(
                  label: const Text("Tất cả"),
                  onPressed: () => controller.filterByCategory(null),
                ),
                ...controller.categories.map((cat) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ActionChip(
                    label: Text(cat.name),
                    onPressed: () => controller.filterByCategory(cat.id),
                  ),
                )),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => _showAddCategoryDialog(context),
                )
              ],
            ),
          )),
        ),
      ),
      body: Obx(() => ListView.builder(
        itemCount: controller.notes.length,
        itemBuilder: (context, index) {
          final note = controller.notes[index];
          return ListTile(
            title: Text(note.title),
            subtitle: Text("${note.categoryName} | ${note.content}"),
            isThreeLine: true,
          );
        },
      )),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => AddNoteView()),
        child: const Icon(Icons.note_add),
      ),
    );
  }

  void _showAddCategoryDialog(BuildContext context) {
    final textController = TextEditingController();
    Get.defaultDialog(
        title: "Thêm danh mục",
        content: TextField(controller: textController),
        onConfirm: () {
          controller.addCategory(textController.text);
          Get.back();
        }
    );
  }
}