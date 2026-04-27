import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../views/dictionary_view.dart';

class MyAppV5 extends StatelessWidget {
  const MyAppV5({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.orange),
      home: DictionaryView(),
    );
  }
}