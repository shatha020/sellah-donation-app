import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppHelper {
  static void showErrorSnackbar({ required String  message,String? title='',  bool isError = true,}) {
    Get.snackbar(
      title ?? (isError ? "Error" : "Success"),
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: isError ? Colors.red : Colors.green,
      colorText: Colors.white,
      margin:const EdgeInsets.symmetric(horizontal: 10,vertical: 10)
    );
  }
}
