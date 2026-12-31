import 'package:flutter/material.dart';

class CustomButtonWidget extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? height;
  final double? borderRadius;


  const CustomButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height:height ?? 32,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(0),
          backgroundColor:Theme.of(context).primaryColor, // const Color.fromRGBO(1, 121, 96, 1), // لون الخلفية
          foregroundColor: Colors.white, // لون النص
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius?? 4), // حواف دائرية خفيفة
          ),
          elevation: 3, // ظل خفيف
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
