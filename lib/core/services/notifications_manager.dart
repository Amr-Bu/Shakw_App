import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../featuares/notifications/notification_screen.dart';
import '../../main.dart';

class NotificationsManager {
  static final NotificationsManager _instance = NotificationsManager._internal();

  factory NotificationsManager() => _instance;

  NotificationsManager._internal();

  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
  FlutterLocalNotificationsPlugin();

  // ---------------------------------------------------------
  // 🔥 1) تهيئة الإشعارات — يتم استدعاؤها مرة واحدة فقط
  // ---------------------------------------------------------
  Future<void> initNotifications() async {
    await _requestNotificationPermissions();
    await _initLocalNotifications();
    await _listenToForegroundMessages();
    // 6️⃣ استقبال الإشعارات عند ضغط المستخدم عليها والتطبيق بالخلفية
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print('📩 [Background Click] فتح التطبيق من إشعار');
      print('العنوان: ${message.notification?.title}');
      print('البيانات: ${message.data}');

      Future.delayed(const Duration(milliseconds: 600), () {
        MyApp.navigatorKey.currentState?.push(
            MaterialPageRoute(builder: (_) =>  NotificationScreen(isFromNotification: true,))
        );
      });
      // هنا ممكن تستخدم Navigator للوصول لصفحة الرحلة
    });

    // 7️⃣ استقبال الإشعارات عند فتح التطبيق وهو مغلق (Terminated)
    RemoteMessage? initialMessage =
    await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      print('📩 [Terminated] فتح التطبيق من إشعار مغلق');
      print('العنوان: ${initialMessage.notification?.title}');
      print('البيانات: ${initialMessage.data}');
      Future.delayed(const Duration(seconds: 3), () {
        MyApp.navigatorKey.currentState?.push(
            MaterialPageRoute(builder: (_) =>  NotificationScreen(isFromNotification: true,))
        );
      });
    }
  }

  // ---------------------------------------------------------
  // 🟢 طلب الأذونات لأجهزة iOS + Android 13+
  // ---------------------------------------------------------
  Future<void> _requestNotificationPermissions() async {
    await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  // ---------------------------------------------------------
  // 🟡 تهيئة نظام الإشعارات المحلية (لإشعارات Foreground)
  // ---------------------------------------------------------
  Future<void> _initLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

    const initializationSettings =
    InitializationSettings(android: androidSettings);

    await _localNotifications.initialize(initializationSettings);
  }

  // ---------------------------------------------------------
  // 🔵 الاستماع لإشعارات Foreground
  // ---------------------------------------------------------
  Future<void> _listenToForegroundMessages() async {
    FirebaseMessaging.onMessage.listen((message) {
      _showLocalNotification(message);
    });
  }

  // ---------------------------------------------------------
  // 🟣 عرض الإشعار داخل التطبيق (Foreground)
  // ---------------------------------------------------------
  Future<void> _showLocalNotification(RemoteMessage message) async {
    const androidDetails = AndroidNotificationDetails(
      'default_channel',
      'General Notifications',
      importance: Importance.max,
      priority: Priority.high,

    );

    const notifDetails = NotificationDetails(android: androidDetails);

    await _localNotifications.show(
      message.hashCode,
      message.notification?.title ?? "إشعار",
      message.notification?.body ?? "",
      notifDetails,
    );
  }

  // ---------------------------------------------------------
  // 🔥 الحصول على FCM Token
  // ---------------------------------------------------------
  Future<String?> getToken() async {
    return await _fcm.getToken();
  }

  Future<void> deleteToken() async {
    return await _fcm.deleteToken();
  }
}
