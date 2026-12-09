import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:memorial_moments/Home/All_pages/Splash_pages/Splash_controller.dart';
import 'package:memorial_moments/utils/App_Colors/App_Color.dart';
import 'package:memorial_moments/utils/App_Images/App_Images.dart';
class SplashScren extends StatelessWidget {
  SplashScren({super.key});
  final SplashController controller =Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColor.blue_100,
      body: SafeArea(child:
      Center(
        child: Image.asset(AppImages.Logo_Image),
      ),
      ),
    );

  }
}


