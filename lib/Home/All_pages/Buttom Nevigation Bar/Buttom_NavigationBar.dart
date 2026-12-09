import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:memorial_moments/Home/All_pages/Buttom%20Nevigation%20Bar/Controller_NevigationBar.dart';
import 'package:memorial_moments/utils/App_Colors/App_Color.dart';

class ButtomNavigationbar extends StatelessWidget {
  ButtomNavigationbar({super.key});

final ControllerNevigationbar controllerNev = Get.put(ControllerNevigationbar());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx((){
        final index = controllerNev.curantIndex.value;
        return Scaffold(
          appBar: controllerNev.appBarlist[index],
          body: controllerNev.boodyList[index],
          bottomNavigationBar: BottomNavigationBar(items: ),
        );
      }),
    );
  }
}
