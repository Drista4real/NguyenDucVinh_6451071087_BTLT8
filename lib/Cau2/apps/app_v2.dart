import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../views/home_v2_view.dart';

class MyAppV2 extends StatelessWidget {
  const MyAppV2({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeV2View(),
    );
  }
}