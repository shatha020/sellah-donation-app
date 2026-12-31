import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationServer {
  NotificationServer._();
  static final NotificationServer _instance = NotificationServer._();
  static NotificationServer get instance => _instance;

  final FirebaseMessaging message = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin lNotifications = FlutterLocalNotificationsPlugin();
  bool isFlutterLocalNotificationsInitialized = false;

  // 1. دالة لطلب الصلاحيات من المستخدم
  Future<void> _requestPermission() async {
    final settings = await message.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      // print('User granted permission');
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      // print('User granted provisional permission');
    } else {
      // print('User declined or has not accepted permission');
    }
  }

  // 2. دالة لإعداد الإشعارات المحلية
  Future<void> setupFlutterNotifications() async {
    if (isFlutterLocalNotificationsInitialized) return;

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel', // id
      'High Importance Notifications', // name
      description: 'This channel is used for important notifications.',
      importance: Importance.high,
    );

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(); // لا يوجد onDidReceiveLocalNotification

    const initSettings = InitializationSettings(android: android, iOS: ios);
    await lNotifications.initialize(initSettings);

    await lNotifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    isFlutterLocalNotificationsInitialized = true;

    await _requestPermission();
  


    // 3. التعامل مع الرسائل القادمة في حالة التطبيق في الخلفية أو مفتوح
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      showNotification(message);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      // إذا كان المستخدم ضغط على الإشعار، يمكنك التعامل مع ذلك هنا
  
      // مثلًا: فتح صفحة معينة بناءً على الـ payload
    });
  }

  // 4. دالة لإظهار الإشعار المحلي
  void showNotification(RemoteMessage message) {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    if (notification != null && android != null) {
      lNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            channelDescription: 'This channel is used for important notifications.',
            icon: '@mipmap/ic_launcher',
          ),
        ),
      );
    }
  }

  // 5. دالة لإعداد معالجة الرسائل في الخلفية أو عند الضغط على الإشعار
  Future<void> setupMessageHandler() async {
    FirebaseMessaging.onBackgroundMessage(NotificationServer.firebaseMessagingBackgroundHandler);
  }

  // دالة معالجة الرسائل في الخلفية
  static Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    // هنا يمكنك إضافة منطق إضافي للتعامل مع الرسائل في الخلفية
  }
}
