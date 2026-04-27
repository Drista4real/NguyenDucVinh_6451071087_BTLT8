import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/gallery_controller.dart';

class GalleryView extends StatelessWidget {
  final controller = Get.put(GalleryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Bộ sưu tập ảnh Offline"),
            Text(
                "Nguyễn Đức Vinh - 6451071087",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.purpleAccent)
            ),
          ],
        ),
      ),
      body: Obx(() => controller.images.isEmpty
          ? const Center(child: Text("Chưa có ảnh nào trong bộ sưu tập"))
          : GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: controller.images.length,
        itemBuilder: (context, index) {
          final img = controller.images[index];
          return Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(File(img.path), fit: BoxFit.cover),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: IconButton(
                  icon: const Icon(Icons.remove_circle, color: Colors.red),
                  onPressed: () => controller.removeImage(img),
                ),
              ),
            ],
          );
        },
      )),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.pickAndSaveImage,
        child: const Icon(Icons.add_a_photo),
      ),
    );
  }
}