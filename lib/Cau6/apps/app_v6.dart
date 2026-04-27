import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../views/gallery_view.dart';

class MyAppV6 extends StatelessWidget {
  const MyAppV6({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.purple),
      home: GalleryView(),
    );
  }
}