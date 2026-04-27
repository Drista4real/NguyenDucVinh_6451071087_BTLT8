import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dictionary_controller.dart';

class DictionaryView extends StatelessWidget {
  final controller = Get.put(DictionaryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Từ điển Offline"),
            Text(
                "Nguyễn Đức Vinh - 6451071087",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.orangeAccent)
            ),
          ],
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextField(
                onChanged: (val) => controller.search(val),
                decoration: InputDecoration(
                  hintText: "Nhập từ cần tra...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: controller.words.length,
                itemBuilder: (context, index) {
                  final item = controller.words[index];
                  return ListTile(
                    title: Text(item.word, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(item.meaning),
                    leading: const Icon(Icons.book),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}