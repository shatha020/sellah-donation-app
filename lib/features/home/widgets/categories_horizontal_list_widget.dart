import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../donation/screen/donations_screen.dart';

class CategoriesHorizontalListWidget extends StatelessWidget {
  const CategoriesHorizontalListWidget({super.key});


  @override
  Widget build(BuildContext context) {
      final List<IconData> categoryIcons = [
        Icons.attach_money,        // مال
        Icons.checkroom,           // ملابس
        Icons.restaurant,          // طعام (تعديل)
        Icons.chair,               // أثاث (تعديل)
        Icons.computer,            // أجهزة (تعديل)
        Icons.volunteer_activism,  // تطوع (إضافة جديدة)
      ];

      final List<String> filters = [
        'مال',
        'ملابس',
        'طعام',
        'أثاث',
        'أجهزة',
        'تطوع'
      ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children:List.generate(categoryIcons.length,
              (index) {
                return GestureDetector(
                  onTap: () {
                    Get.to(()=>DonationScreens(select: filters[index]));
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 9),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: const Color.fromARGB(132, 227, 221, 216), borderRadius: BorderRadius.circular(8) ),
                    child:  Icon(
                      categoryIcons[index],
                      color:Theme.of(context).primaryColor,
                      size: 28,
                    ),
                  ),
                );
              },
            ),
        ),
      ),
    );
  }
}