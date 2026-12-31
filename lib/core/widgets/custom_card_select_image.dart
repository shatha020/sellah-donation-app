import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomCardSelectImage extends StatelessWidget {
 final void Function()? onTap;
 final String? pathImage;
 final bool? isEdit;

  const CustomCardSelectImage({
    super.key,
    this.onTap,
    this.pathImage,
    this.isEdit = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey[100], border: Border.all( color: Colors.grey[300]!, width: 1.5, style: BorderStyle.solid,
          ),
        ),
        child:(pathImage != null && pathImage!.isNotEmpty)?
        (isEdit == true)?
        _bulidImageWidget(pathImage!):
        Image.file(File(pathImage!), fit: BoxFit.cover, width: Get.width, height: 120,):
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_photo_alternate, size: 40, color: Colors.grey.shade400),
              const SizedBox(height: 8),
              Text('إضافة صورة للتبرع',  style: TextStyle(color: Colors.grey.shade600)),
              const SizedBox(height: 4),
              Text('(اختياري)',  style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bulidImageWidget(String pathImg) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(8),
    child: Image.network(
      pathImg, width: Get.width,  height: 130,fit: BoxFit.cover
      ),
    );
  }
}
