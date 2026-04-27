import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../views/todo_view.dart';

class MyAppV3 extends StatelessWidget {
  const MyAppV3({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: TodoView(),
    );
  }
}