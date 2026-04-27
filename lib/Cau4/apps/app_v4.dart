import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../views/expense_view.dart';

class MyAppV4 extends StatelessWidget {
  const MyAppV4({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: ExpenseView(),
    );
  }
}