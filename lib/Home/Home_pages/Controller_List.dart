import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:memorial_moments/utils/App_Images/App_Images.dart';

class ControllerList extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final List<String> items = ['All', 'Individual', 'Veteran', 'Pets'];
  final List<Widget> valuse = [
    //Index = 0================//
    Row(
      children: [
        Image.asset(AppImages.Story_1)
      ],
    ),
    //index = 1===========================//
    Row(
      children: [
        Image.asset(AppImages.Story_2)
      ],
    ),
    //index =2 =================================//
    Row(
      children: [
        Image.asset(AppImages.Story_3)

      ],
    ),
    //Index =3=====================================//
    Row(
      children: [
        Image.asset(AppImages.Story_4)

      ],
    ),
  ];
  void selectItem(int index) {
    selectedIndex.value = index;
  }
}
