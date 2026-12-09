import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:memorial_moments/utils/App_Colors/App_Color.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.blue_100,
      appBar: AppBar(
        backgroundColor: AppColor.blue_100,
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon:Icon(Icons.arrow_back_ios_new)),
        title: Center(child: Text('Notification Pages',style: TextStyle(fontSize: 30,fontWeight: .bold,color: AppColor.blue_300),)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Container(height: 60,width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColor.white,
              ),
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Icon(Icons.person),
                  )
                ],
              ),
            )
          ],
        ),
      )
    );
  }
}
