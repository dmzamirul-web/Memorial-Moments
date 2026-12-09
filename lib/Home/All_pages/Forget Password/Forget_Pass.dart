import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:memorial_moments/Home/All_pages/Forget%20Password/Get_OTP.dart';
import 'package:memorial_moments/utils/App_Colors/App_Color.dart';

class ForgetPass extends StatelessWidget {
  const ForgetPass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.blue_100,
      appBar: AppBar(
        backgroundColor: AppColor.blue_100,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: .spaceBetween,
            crossAxisAlignment: .start,
            children: [
              Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Forget Password',
                    style: TextStyle(fontSize: 30,fontWeight: .w600, color: Colors.blue),
                  ),
                  SizedBox(height: 30),
                  Text.rich(
                    TextSpan(
                      text:'Please enter your email address to reset your password.',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  SizedBox(height: 40),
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


                ],
              ),
              SizedBox(
                // width: 370,
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(GetOtp());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    minimumSize: const Size(double.infinity, 55),
                  ),
                  child: Text('Get OTP', style: TextStyle(fontSize: 25)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
