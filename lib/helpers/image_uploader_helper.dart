import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerHelper {
  static final ImagePicker _picker = ImagePicker();

  // دالة لاختيار الصورة من المعرض أو الكاميرا
  static Future<XFile?> pickImage() async {
    final source = await _pickImageSource();

    final pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 70,  // يمكن تحديد الجودة حسب الحاجة
    );

    if (pickedFile != null) {
      return XFile(pickedFile.path);
    } else {
      return null;
    }
  }

  // دالة لاختيار مصدر الصورة (الكاميرا أو المعرض)
  static Future<ImageSource> _pickImageSource() async {
    return await Get.defaultDialog<ImageSource>(
      title: 'اختر مصدر الصورة',
      content: Column(
        children: [
          ElevatedButton(
            onPressed: () => Get.back(result: ImageSource.camera),
            child: const Text('الكاميرا'),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: ImageSource.gallery),
            child: const Text('المعرض'),
          ),
        ],
      ),
    ) ?? ImageSource.gallery;
  }
}



class ImageUploadHelper {
  // دالة لرفع الصورة إلى Firebase Storage
  static Future<String?> uploadImageToFirebase(File imageFile) async {
    try {
      // اسم الملف سيكون بناءً على التاريخ (يمكن تعديله حسب الحاجة)
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';

      // تحديد مرجع Firebase Storage
      final storageRef = FirebaseStorage.instance
          .ref()
          .child('uploads/$fileName');//'uploads/$collectionName/$docId/$fileName');

      // رفع الصورة
      await storageRef.putFile(imageFile);
      final downloadUrl = await storageRef.getDownloadURL();

      // إرجاع الرابط المباشر للصورة
      return downloadUrl;
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في رفع الصورة: $e');
      return null;
    }
  }
}