import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../views/enrollment_view.dart';

class MyAppV7 extends StatelessWidget {
  const MyAppV7({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: EnrollmentView(),
    );
  }
}