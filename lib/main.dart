import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:manajemen_fe/views/HomePages.dart';
import 'package:manajemen_fe/views/LoginPages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final box = GetStorage();
    final token = box.read('token');
    return GetMaterialApp(
      home: token == null ? const LoginPages() :const Homepages(),
      debugShowCheckedModeBanner: false,
    );
  }
}
