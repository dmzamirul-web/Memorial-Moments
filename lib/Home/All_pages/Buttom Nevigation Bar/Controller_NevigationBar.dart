import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:memorial_moments/utils/App_Colors/App_Color.dart';

class ControllerNevigationbar extends GetxController {
  final RxInt curantIndex = 0.obs;
  final List<String> Navlist = [
    'home','Archive','Search','profile'
  ];
  final List<IconData> navIcon=[
    Icons.home,
    Icons.archive,
    Icons.search,
    Icons.person
  ];
  final List<PreferredSizeWidget> appBarlist =[
    AppBar(
      backgroundColor: AppColor.blue_100,
      leading: Icon(Icons.arrow_back_ios_new),
      title: Center(child: Text('Home',style: TextStyle(fontSize: 25,color: AppColor.blue_300),),),
    ), AppBar(
      backgroundColor: AppColor.blue_100,
      leading: Icon(Icons.arrow_back_ios_new),
      title: Center(child: Text('Archive',style: TextStyle(fontSize: 25,color: AppColor.blue_300),),),
    ), AppBar(
      backgroundColor: AppColor.blue_100,
      leading: Icon(Icons.arrow_back_ios_new),
      title: Center(child: Text('Search',style: TextStyle(fontSize: 25,color: AppColor.blue_300),),),
    ), AppBar(
      backgroundColor: AppColor.blue_100,
      leading: Icon(Icons.arrow_back_ios_new),
      title: Center(child: Text('Profile',style: TextStyle(fontSize: 25,color: AppColor.blue_300),),),
    ),
  ];
  final List<Widget>boodyList=[
    Center(child: Text('Hi My Name is Zamirul 1'),),
    Center(child: Text('Hi My Name is Zamirul 2'),),
    Center(child: Text('Hi My Name is Zamirul 3'),),
    Center(child: Text('Hi My Name is Zamirul 4'),)
  ];
  void chanIndex(int index) {
    curantIndex.value = index;
  }
}
