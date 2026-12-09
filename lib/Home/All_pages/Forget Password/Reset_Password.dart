import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:memorial_moments/utils/App_Colors/App_Color.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final RxBool isobcerabe = true.obs;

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
                    'Reset Password',
                    style: TextStyle(fontSize: 30,fontWeight: .w600, color: Colors.blue),
                  ),
                  SizedBox(height: 30),
                  Text.rich(
                    TextSpan(
                      text:'Password must have 8-10 characters.',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  SizedBox(height: 40),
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
                  SizedBox(height: 20,),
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



                ],
              ),
              SizedBox(
                // width: 370,
                child: ElevatedButton(
                  onPressed: () {
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    minimumSize: const Size(double.infinity, 55),
                  ),
                  child: Text('Reset Password', style: TextStyle(fontSize: 25)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
