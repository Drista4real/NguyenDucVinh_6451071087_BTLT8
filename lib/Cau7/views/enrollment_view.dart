import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/enrollment_controller.dart';

class EnrollmentView extends StatelessWidget {
  final controller = Get.put(EnrollmentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Đăng ký môn học", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(
                "Nguyễn Đức Vinh - 6451071087",
                style: TextStyle(fontSize: 14, color: Colors.white70)
            ),
          ],
        ),
      ),
      body: Row(
        children: [
          // Bên trái: Danh sách sinh viên
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                border: Border(right: BorderSide(color: Colors.grey.shade300)),
              ),
              child: Obx(() => ListView.separated(
                itemCount: controller.students.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final s = controller.students[index];
                  final isSelected = controller.selectedStudent.value?.id == s.id;
                  
                  return ListTile(
                    selected: isSelected,
                    selectedTileColor: Colors.indigo.withOpacity(0.1),
                    title: Text(
                      s.name,
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? Colors.indigo : Colors.black87,
                      ),
                    ),
                    onTap: () => controller.selectStudent(s),
                    trailing: Icon(
                      Icons.arrow_forward_ios, 
                      size: 14,
                      color: isSelected ? Colors.indigo : Colors.grey,
                    ),
                  );
                },
              )),
            ),
          ),
          
          // Bên phải: Danh sách môn học (Checkbox để đăng ký)
          Expanded(
            flex: 3,
            child: Obx(() {
              if (controller.selectedStudent.value == null) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.person_search, size: 48, color: Colors.grey),
                      SizedBox(height: 8),
                      Text("Chọn sinh viên để đăng ký môn", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                );
              }
              
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      "Môn học của: ${controller.selectedStudent.value!.name}",
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
                    ),
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: ListView.builder(
                      itemCount: controller.courses.length,
                      itemBuilder: (context, index) {
                        final c = controller.courses[index];
                        final isEnrolled = controller.registeredCourseIds.contains(c.id);
                        
                        return CheckboxListTile(
                          title: Text(c.name),
                          value: isEnrolled,
                          activeColor: Colors.indigo,
                          onChanged: (val) {
                            if (c.id != null) {
                              controller.toggleEnrollment(c.id!);
                            }
                          },
                          controlAffinity: ListTileControlAffinity.leading,
                        );
                      },
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    final ctrl = TextEditingController();
    Get.defaultDialog(
        title: "Thêm mới",
        content: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: TextField(
            controller: ctrl, 
            decoration: const InputDecoration(
              hintText: "Nhập tên...",
              border: OutlineInputBorder(),
            ),
          ),
        ),
        confirm: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
          onPressed: () {
            if (ctrl.text.isNotEmpty) {
              controller.addStudent(ctrl.text);
              Get.back();
            }
          }, 
          child: const Text("Thêm SV", style: TextStyle(color: Colors.white))
        ),
        cancel: OutlinedButton(
          onPressed: () {
            if (ctrl.text.isNotEmpty) {
              controller.addCourse(ctrl.text);
              Get.back();
            }
          }, 
          child: const Text("Thêm Môn")
        ),
    );
  }
}