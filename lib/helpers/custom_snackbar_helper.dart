import 'package:flutter/material.dart';

import '../utill/styles.dart';

void showCustomSnackBar(String? message, BuildContext context, {bool isError = true, Duration? duration}) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    backgroundColor: isError ? Colors.red : Colors.green,
    behavior: SnackBarBehavior.floating ,
    margin: const EdgeInsets.all(10),
    content: Text(message??'', style: rubikRegular.copyWith(color: Colors.white)),
    duration: duration ?? const Duration(seconds: 2),
  ));
}