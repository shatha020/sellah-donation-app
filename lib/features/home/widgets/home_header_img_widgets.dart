import 'package:flutter/material.dart';

class HomeHeaderImageWidget extends StatelessWidget {
  final String imagePath;


  const HomeHeaderImageWidget({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width; // للحصول على عرض الشاشة

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          imagePath,
          width: screenWidth, 
          height: screenWidth * 0.4,
           fit: BoxFit.cover,
        ),
      ),
    );
  }
}
