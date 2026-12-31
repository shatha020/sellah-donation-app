import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'core/storage/app_storage.dart';
import 'helpers/notification_helper.dart';
import 'routes.dart';
import 'localization/locale.dart';
import 'localization/locale_controller.dart';
import 'theme/light_theme.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await AppStorage.init();
  FirebaseMessaging.onBackgroundMessage(NotificationServer.firebaseMessagingBackgroundHandler);
  await NotificationServer.instance.setupFlutterNotifications();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    MyLocaleController localeController = Get.put(MyLocaleController());
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تطبيق التبرعات',
      theme: light,
      locale: localeController.initialLang, // Get.deviceLocale,
      translations: MyLocale(),
      initialRoute:   _getInitialRoute(),
      getPages: Routes.pages,
    );
  }

  String _getInitialRoute() {
    if (AppStorage.isLoggedIn()) {
      final userType = AppStorage.getUserType();
      return userType == 'charity'
          ? Routes.dashboardCharitScreen
          : Routes.mainScreen;
    }
    return Routes.loginScreen;
  }
}
