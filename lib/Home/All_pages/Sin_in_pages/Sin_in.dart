import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:memorial_moments/Home/All_pages/Forget%20Password/Forget_Pass.dart';
import 'package:memorial_moments/Home/All_pages/Sin_up%20psges/Sin_up.dart';
import 'package:memorial_moments/Home/All_pages/Verify%20Email%20Address/Verify_Email.dart';
import 'package:memorial_moments/utils/App_Colors/App_Color.dart';
import 'package:memorial_moments/utils/App_Images/App_Images.dart';

class SinIn extends StatelessWidget {
  const SinIn({super.key});

  @override
  Widget build(BuildContext context) {
    final RxBool isobcerabe = true.obs;
    return Scaffold(
      backgroundColor: AppColor.blue_100,
      appBar: AppBar(
        backgroundColor: AppColor.blue_100,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                SizedBox(
                  height: 100,
                  width: 70,
                  child: Image.asset(AppImages.bard_images),
                ),
                SizedBox(height: 10),
                //==================memorial moment===============//
                SizedBox(
                  height: 60,
                  width: 300,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Image.asset(AppImages.Text_Memorial),
                  ),
                ),
                SizedBox(height: 30),
                SizedBox(
                  height: 20,
                  child: Text(
                    'Unlock Memories, Sign In to Forever Connect.',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                SizedBox(height: 20),
                //========================================TextFormField email=============================//
                TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    hintText: 'Enter Your email',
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
                //========================================TextFormField password=============================//
                Obx(
                  () => TextFormField(
                    obscureText: isobcerabe.value,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.lock),
                      hintText: 'Enter Your Password',
                      suffixIcon: IconButton(
                        icon: Icon(
                          isobcerabe.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          isobcerabe.value=!isobcerabe.value;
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
                //==================forget password ====================//
                SizedBox(
                  height: 60,
                  child: TextButton(
                    onPressed: () {
                      Get.to(ForgetPass());
                    },
                    child: Text(
                      'Forget Password?',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.blue,
                        fontWeight: .bold,
                      ),
                    ),
                  ),
                ),
                //======================ElevatedButton==========================//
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
                    child: Text('Sin in', style: TextStyle(fontSize: 25)),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Container(
                      height: 30,
                      child: Text('Or', style: TextStyle(fontSize: 20)),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                //===========================Google_image=======================//
                SizedBox(
                  width: 370,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      minimumSize: const Size(double.infinity, 55),
                    ),

                    child: Row(
                      children: [
                        Container(
                          height: 40,
                          width: 50,
                          child: Image.asset(AppImages.Google_image),
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Continue with Google',
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: 50,
                  child: Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text(
                        'Don’t have an account?',
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                      //=====================Sign up==========================//
                      TextButton(
                        onPressed: () {
                          Get.to(SinUp());
                        },
                        child: Text(
                          'Sign up',
                          style: TextStyle(fontSize: 20, fontWeight: .bold),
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
