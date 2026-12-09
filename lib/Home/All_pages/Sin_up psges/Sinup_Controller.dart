import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SinupController extends GetxController {
  final fastNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final addressController = TextEditingController();
  final gmailController = TextEditingController();
  final passwordNameController = TextEditingController();
  Future<void> sigUp() async{
    final body = {
      'first_name': fastNameController.text.trim(),
      'last_name': lastNameController.text.trim(),
      'address':addressController.text.trim(),
      'gmail': gmailController.text.trim(),
      'password':passwordNameController.text
    };
  }
  @override
    void onClose() {
      fastNameController.dispose();
      lastNameController.dispose();
      addressController.dispose();
      gmailController.dispose();
      passwordNameController.dispose();
    }

}