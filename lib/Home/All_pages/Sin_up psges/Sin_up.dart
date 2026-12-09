import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:memorial_moments/Home/All_pages/Verify%20Email%20Address/Verify_Email.dart';
import 'package:memorial_moments/utils/App_Colors/App_Color.dart';
import 'package:memorial_moments/utils/App_Images/App_Images.dart';

class SinUp extends StatelessWidget {
  const SinUp({super.key});

  @override
  Widget build(BuildContext context) {
    final RxBool isobscured = true.obs;
    final RxBool isagteed = true.obs;
    return Scaffold(
      backgroundColor: AppColor.blue_100,
      appBar: AppBar(
        backgroundColor: AppColor.blue_100,
        leading: IconButton(onPressed: (){}, icon: IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back_ios_new))),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                //================images===============//
                SizedBox(
                  height: 100,
                  width: 70,
                  child: Image.asset(AppImages.bard_images),
                ),
                SizedBox(height: 10),
                Text(
                  'Sign Up and Honor Forever.',
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 30),
                //=================full name==================//
                TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    hintText: 'Enter Your full name',
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.orange, width: 2),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                //=========================email=========================//
                TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    hintText: 'Enter Your full email',
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.orange, width: 2),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                //====================password=======================//
                Obx(
                  () => TextFormField(
                    obscureText: isobscured.value,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.lock),
                      hintText: 'Enter Your password',
                      suffixIcon: IconButton(
                        icon: Icon(
                          isobscured.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          isobscured.value = !isobscured.value;
                        },
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.orange, width: 2),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Obx(
                  () => TextFormField(
                    obscureText: isobscured.value,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.lock),
                      hintText: 'Enter Your password',
                      suffixIcon: IconButton(
                        icon: Icon(
                          isobscured.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          isobscured.value = !isobscured.value;
                        },
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.orange, width: 2),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                //===================button=======================//
                SizedBox(
                  width: 370,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.to(VerifyEmail());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      minimumSize: const Size(double.infinity, 55),
                    ),
                    child: Text('Sin up', style: TextStyle(fontSize: 25)),
                  ),
                ),
                SizedBox(height: 20),
                //====================Text cak box=============================//

                SizedBox(
                  height: 40,
                  width: 360,
                  child: Row(
                    children: [
                      Obx(
                        () => InkWell(
                          onTap: () {
                            isagteed.value = !isagteed.value;
                          },
                          child: Container(
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                              color: isagteed.value ? Colors.blue : Colors.grey,
                              border: Border.all(
                                color: isagteed.value ? Colors.blue : Colors.grey,
                                width: 2,
                              ),
                            ),
                            child: Icon(Icons.check,size: 15,color: Colors.white,),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            text: 'By creating an account, I accept the ',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                            children: [
                              TextSpan(
                                text: 'Terms of Services',
                                style: TextStyle(color: Colors.blue, fontSize: 15),
                              ),
                              TextSpan(
                                text: ',and',
                                style: TextStyle(color: Colors.black),
                              ),
                              TextSpan(
                                text: 'Privacy Policy',
                                style: TextStyle(fontSize: 15, color: Colors.blue),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
