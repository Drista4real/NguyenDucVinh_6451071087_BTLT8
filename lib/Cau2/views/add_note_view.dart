import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/note_v2_controller.dart';

class AddNoteView extends StatelessWidget {
  final controller = Get.find<NoteV2Controller>();
  final titleCtrl = TextEditingController();
  final contentCtrl = TextEditingController();
  final selectedCatId = Rxn<int>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tạo ghi chú mới")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Obx(() => DropdownButton<int>(
              hint: const Text("Chọn danh mục"),
              value: selectedCatId.value,
              items: controller.categories.map((cat) =>
                  DropdownMenuItem(value: cat.id, child: Text(cat.name))).toList(),
              onChanged: (val) => selectedCatId.value = val,
            )),
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: "Tiêu đề")),
            TextField(controller: contentCtrl, decoration: const InputDecoration(labelText: "Nội dung")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (selectedCatId.value != null) {
                  controller.addNote(titleCtrl.text, contentCtrl.text, selectedCatId.value!);
                  Get.back();
                }
              },
              child: const Text("Lưu ghi chú"),
            )
          ],
        ),
      ),
    );
  }
}