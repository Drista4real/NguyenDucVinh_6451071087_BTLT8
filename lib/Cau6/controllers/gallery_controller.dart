import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../data/models/image_model.dart';
import '../data/repository/image_repository.dart';

class GalleryController extends GetxController {
  final _repo = ImageRepository();
  var images = <ImageModel>[].obs;
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    refreshImages();
    super.onInit();
  }

  void refreshImages() async {
    images.value = await _repo.getAllImages();
  }

  Future<void> pickAndSaveImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      // 1. Lấy thư mục nội bộ của App
      final directory = await getApplicationDocumentsDirectory();
      final String fileName = p.basename(pickedFile.path);
      final String savedPath = p.join(directory.path, fileName);

      // 2. Lưu file vật lý vào bộ nhớ App
      await File(pickedFile.path).copy(savedPath);

      // 3. Lưu đường dẫn vào SQLite
      await _repo.addImage(savedPath);
      refreshImages();
    }
  }

  void removeImage(ImageModel image) async {
    // Xóa file vật lý
    final file = File(image.path);
    if (await file.exists()) await file.delete();

    // Xóa trong DB
    await _repo.deleteImage(image.id!);
    refreshImages();
  }
}