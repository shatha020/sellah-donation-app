import 'package:donate_app/core/storage/settings_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyLocaleController extends GetxController {
  // متغير لتخزين اللغة الأولية يتم تحميله من SharedPreferences
  Locale initialLang = const Locale('en');  // ستظل هذه القيمة في حالة عدم وجود لغة محفوظة.

  // تغيير اللغة وحفظها في SharedPreferences
  Future<void> changeLocale(String codeLang) async {
    Locale locale = Locale(codeLang);
    Get.updateLocale(locale); // تحديث اللغة في GetX

    // حفظ اللغة في SharedPreferences

    await SettingsStorage.setLanguage(codeLang);
  }

  // تهيئة اللغة عند بدء التطبيق
  Future<void> loadLanguage() async {
    String ? prefs;
    prefs  =  await SettingsStorage.getLanguage();// prefs.getString('language');  // الحصول على اللغة المحفوظة

    // إذا كانت اللغة محفوظة، استخدمها، وإلا استخدم 'en' كافتراضي
    initialLang = Locale(prefs);
  
    // تحديث اللغة باستخدام GetX
    Get.updateLocale(initialLang);
  }

  @override
  void onInit() {
    super.onInit();
    loadLanguage(); // تحميل اللغة المحفوظة عند بدء التطبيق
  }
}
