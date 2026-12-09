import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:memorial_moments/Home/All_pages/Splash_pages/Splash_Scren.dart';
void main(List<String> args) {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home:SplashScren(),
    );
  }
}
