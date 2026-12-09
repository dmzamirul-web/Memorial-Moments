import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:memorial_moments/Home/All_pages/Sin_in_pages/Sin_in.dart';
class SplashController extends GetxController{
  @override
  void onInit(){
    super.onInit();
    Future.delayed(const Duration(seconds:3),(){
      Get.off(() =>const SinIn());
    });
  }
}
